WITH base AS (
  SELECT
    month_start_date AS expenses_month,
    expense_amt,
    expense_type,
    CASE
      WHEN expense_type LIKE '%€%'
        OR LOWER(expense_type) LIKE '%berlin%'
        OR LOWER(expense_type) LIKE '%forckenbeck%'
        OR LOWER(expense_type) LIKE '%lichtenrader%'
        OR LOWER(expense_type) LIKE '%n26%'
        OR LOWER(expense_type) LIKE '%vattenfall%'
        OR LOWER(expense_type) LIKE '%vodafone%'
        OR LOWER(expense_type) LIKE '%rundfunk%'
        OR LOWER(expense_type) LIKE '%grundsteuer%'
      THEN 'EUR'
      ELSE 'INR'
    END AS currency,
    CASE
      WHEN expense_type LIKE '%€%'
        OR LOWER(expense_type) LIKE '%berlin%'
        OR LOWER(expense_type) LIKE '%forckenbeck%'
        OR LOWER(expense_type) LIKE '%lichtenrader%'
        OR LOWER(expense_type) LIKE '%n26%'
        OR LOWER(expense_type) LIKE '%vattenfall%'
        OR LOWER(expense_type) LIKE '%vodafone%'
        OR LOWER(expense_type) LIKE '%rundfunk%'
        OR LOWER(expense_type) LIKE '%grundsteuer%'
      THEN 'Europe / Germany (€ EUR)'
      ELSE 'India (₹ INR)'
    END AS expense_region
  FROM {{ ref("fct_expenses_monthly") }}
  WHERE expense_amt > 0
)
SELECT
  expenses_month,
  expense_amt,
  expense_type,
  currency,
  expense_region,
  ROUND(expense_amt / 101.85, 2) AS expense_amt_eur,
  CASE WHEN currency = 'INR' THEN expense_amt ELSE NULL END AS indian_expense_amt_inr,
  CASE WHEN currency = 'EUR' THEN ROUND(expense_amt / 101.85, 2) ELSE NULL END AS euro_expense_amt_eur,
  CASE WHEN currency = 'EUR' THEN expense_amt ELSE NULL END AS euro_expense_amt_inr
FROM base
