-- ============================================================
-- The Bread Corner — Supabase Database Setup
-- Run this entire file in: Supabase → SQL Editor → New Query
-- ============================================================

-- 1. Customers table
CREATE TABLE IF NOT EXISTS public.customers (
    id             UUID  DEFAULT gen_random_uuid() PRIMARY KEY,
    user_id        UUID  REFERENCES auth.users(id) ON DELETE CASCADE UNIQUE NOT NULL,
    name           TEXT,
    email          TEXT,
    phone          TEXT,
    stamps         INTEGER DEFAULT 0 NOT NULL,
    total_stamps   INTEGER DEFAULT 0 NOT NULL,
    rewards_earned INTEGER DEFAULT 0 NOT NULL,
    created_at     TIMESTAMPTZ DEFAULT NOW(),
    last_visit     TIMESTAMPTZ DEFAULT NOW()
);

-- 1b. Add phone column if table already exists (safe to run even if column exists)
ALTER TABLE public.customers ADD COLUMN IF NOT EXISTS phone TEXT;

-- 2. Stamp logs table (prevents cheating — one stamp per QR code per customer)
CREATE TABLE IF NOT EXISTS public.stamp_logs (
    id          UUID DEFAULT gen_random_uuid() PRIMARY KEY,
    user_id     UUID REFERENCES auth.users(id)       ON DELETE CASCADE NOT NULL,
    customer_id UUID REFERENCES public.customers(id) ON DELETE CASCADE NOT NULL,
    day_code    TEXT NOT NULL,
    created_at  TIMESTAMPTZ DEFAULT NOW(),
    UNIQUE(user_id, day_code)
);

-- 3. Enable Row Level Security
ALTER TABLE public.customers   ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.stamp_logs  ENABLE ROW LEVEL SECURITY;

-- 4. Drop existing policies (safe to re-run this file)
DROP POLICY IF EXISTS "customers_select" ON public.customers;
DROP POLICY IF EXISTS "customers_insert" ON public.customers;
DROP POLICY IF EXISTS "customers_update" ON public.customers;
DROP POLICY IF EXISTS "logs_select"      ON public.stamp_logs;
DROP POLICY IF EXISTS "logs_insert"      ON public.stamp_logs;

-- 5. CUSTOMERS policies
-- Users can see their own profile; both admins can see all
CREATE POLICY "customers_select" ON public.customers
    FOR SELECT USING (
        auth.uid() = user_id
        OR auth.jwt() ->> 'email' = 'sageshadhikari@gmail.com'
        OR auth.jwt() ->> 'email' = 'rajthapasubodh@gmail.com'
    );

-- Users can create their own profile
CREATE POLICY "customers_insert" ON public.customers
    FOR INSERT WITH CHECK (auth.uid() = user_id);

-- Users can update their own profile; both admins can update any (for redeeming rewards)
CREATE POLICY "customers_update" ON public.customers
    FOR UPDATE USING (
        auth.uid() = user_id
        OR auth.jwt() ->> 'email' = 'sageshadhikari@gmail.com'
        OR auth.jwt() ->> 'email' = 'rajthapasubodh@gmail.com'
    );

-- 6. STAMP LOGS policies
-- Users can see their own logs; both admins can see all
CREATE POLICY "logs_select" ON public.stamp_logs
    FOR SELECT USING (
        auth.uid() = user_id
        OR auth.jwt() ->> 'email' = 'sageshadhikari@gmail.com'
        OR auth.jwt() ->> 'email' = 'rajthapasubodh@gmail.com'
    );

-- Users can insert their own logs
CREATE POLICY "logs_insert" ON public.stamp_logs
    FOR INSERT WITH CHECK (auth.uid() = user_id);
