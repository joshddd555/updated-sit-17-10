/*
  # Add Phone Number Fields to Growth Plan Submissions

  1. Changes
    - Add `phone_country_code` column (e.g., "+1", "+44", "+33")
    - Add `phone_number` column for the phone number
    
  2. Notes
    - Both columns are optional to maintain backward compatibility
    - Phone number is stored as text to accommodate various international formats
*/

DO $$
BEGIN
  IF NOT EXISTS (
    SELECT 1 FROM information_schema.columns
    WHERE table_name = 'growth_plan_submissions' AND column_name = 'phone_country_code'
  ) THEN
    ALTER TABLE growth_plan_submissions ADD COLUMN phone_country_code text;
  END IF;

  IF NOT EXISTS (
    SELECT 1 FROM information_schema.columns
    WHERE table_name = 'growth_plan_submissions' AND column_name = 'phone_number'
  ) THEN
    ALTER TABLE growth_plan_submissions ADD COLUMN phone_number text;
  END IF;
END $$;
