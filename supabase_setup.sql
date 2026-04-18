-- Run this in your Supabase SQL editor to set up HomeVault
-- Go to: https://app.supabase.com → your project → SQL Editor → New query

-- 1. Create the table
CREATE TABLE IF NOT EXISTS homevault_data (
  id       INT PRIMARY KEY DEFAULT 1,
  payload  JSONB,
  updated_at TIMESTAMPTZ DEFAULT NOW()
);

-- 2. Make sure only 1 row ever exists
ALTER TABLE homevault_data ADD CONSTRAINT single_row CHECK (id = 1);

-- 3. Enable Row Level Security (so only your anon key can access it)
ALTER TABLE homevault_data ENABLE ROW LEVEL SECURITY;

-- 4. Allow read and write with the anon key (your app uses this)
CREATE POLICY "Allow all with anon key"
  ON homevault_data
  FOR ALL
  USING (true)
  WITH CHECK (true);

-- 5. Insert the initial empty row
INSERT INTO homevault_data (id, payload)
VALUES (1, '{}')
ON CONFLICT (id) DO NOTHING;
