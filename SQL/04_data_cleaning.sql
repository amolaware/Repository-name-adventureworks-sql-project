-- 1. Handle missing prefix 
UPDATE customers
SET prefix='Unknown' WHERE prefix IS NULL;

-- 2. Handle unavailable gender
UPDATE customers
SET gender='Unknown' WHERE gender='NA';

-- 3. Annual Income → INR

ALTER TABLE customers
ADD COLUMN annual_income_inr NUMERIC(12,2);

UPDATE customers
SET annual_income_inr =
    REPLACE(REPLACE(annual_income, '$', ''), ',', '')::NUMERIC * 83;