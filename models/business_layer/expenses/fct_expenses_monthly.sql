select 
       10 as investment_code,
       md.month_start_date,
       CASE WHEN md.month_start_date >= '2022-10-01'
            THEN 500 
            ELSE 0
        End as
            expense_amt,
       'Pournami Poojai' as expense_type
from {{ source("MONTHLY_EXPENSES_SOURCE", "dates_mnthly") }} md
UNION ALL
select 
       10 as investment_code,
       md.month_start_date,
       CASE WHEN md.month_start_date >= '2022-10-01'
            THEN 500 
            ELSE 0
        End as
            expense_amt,
       'Pournami Poojai Karuchikumara swamy temple' as expense_type
from {{ source("MONTHLY_EXPENSES_SOURCE", "dates_mnthly") }} md
UNION ALL
select 
       11 as investment_code,
       md.month_start_date,
       CASE WHEN md.month_start_date >= '2022-04-01'
            THEN 1000 
            ELSE 0
        End as
            expense_amt,
       'Mother Kind Trust' as expense_type
from {{ source("MONTHLY_EXPENSES_SOURCE", "dates_mnthly") }} md
UNION ALL

SELECT
       100 AS investment_code,
       md.month_start_date,
       34000 AS expense_amt,
       'IDBI Loan (Polavakkalipalayam Plot)' AS expense_type
FROM {{ source("MONTHLY_EXPENSES_SOURCE", "dates_mnthly") }} md
UNION ALL
SELECT
       100 AS investment_code,
       md.month_start_date,
       CASE WHEN md.month_start_date BETWEEN '2026-04-01' AND '2030-03-01' THEN 38805 ELSE 0 END AS expense_amt,
       'N26 Loan (€381/mo)' AS expense_type
FROM {{ source("MONTHLY_EXPENSES_SOURCE", "dates_mnthly") }} md
UNION ALL
SELECT
       100 AS investment_code,
       md.month_start_date,
       CASE WHEN md.month_start_date >= '2026-01-01' THEN 193515 ELSE 0 END AS expense_amt,
       'Berlin House Loan & Hausgeld (€1,900/mo)' AS expense_type
FROM {{ source("MONTHLY_EXPENSES_SOURCE", "dates_mnthly") }} md
UNION ALL
SELECT
       100 AS investment_code,
       md.month_start_date,
       CASE WHEN sc.loan_date IS NOT NULL THEN 1500000 ELSE 0 END AS expense_amt,
       'IDBI Gold Loan (15 Lakhs - 11M Renewal)' AS expense_type
FROM {{ source("MONTHLY_EXPENSES_SOURCE", "dates_mnthly") }} md
LEFT JOIN (
  SELECT dates AS loan_date
  FROM UNNEST(GENERATE_DATE_ARRAY('2026-04-01', '2031-08-01', INTERVAL 11 MONTH)) AS dates
) sc ON md.month_start_date = sc.loan_date
UNION ALL
select 
       11 as investment_code,
       md.month_start_date,
       CASE WHEN md.month_start_date >= '2019-02-01' and md.month_start_date < '2019-06-01'
                THEN 2000 
            WHEN md.month_start_date >= '2019-06-01' and md.month_start_date < '2026-01-01'
                THEN 4000
            WHEN md.month_start_date >= '2026-01-01'
                THEN 15000
            ELSE 0
        End as
            expense_amt,
       'Mutual Funds SIP' as expense_type
from {{ source("MONTHLY_EXPENSES_SOURCE", "dates_mnthly") }} md
UNION ALL
select
   5 as investment_code,
   month_start_date,
   amount as expense_amt,
   'kasthuri ka arruchamy chit' as expense_type
FROM {{ ref("stg_investments_kasthuri_ka_arruchamy_chit") }}
UNION ALL
select
   5 as investment_code,
   month_start_date,
   amount as expense_amt,
   'manjula chit' as expense_type
FROM {{ ref("stg_investments_manjula_chit") }}
UNION ALL
select
   5 as investment_code,
   month_start_date,
   amount as expense_amt,
   'kasthuri ka colleage staff chit' as expense_type
FROM {{ ref("stg_investments_kasthuri_ka_colleage_staff_chit") }}
UNION ALL
select
   5 as investment_code,
   month_start_date,
   amount as expense_amt,
   'kasthuri ka komala mam chit' as expense_type
FROM {{ ref("stg_investments_kasthuri_ka_komala_mam_chit") }}
UNION ALL
select
   5 as investment_code,
   month_start_date,
   amount as expense_amt,
   'shanker chit' as expense_type
FROM {{ ref("stg_investments_shanker_chit") }}
UNION ALL
select
   5 as investment_code,
   month_start_date,
   amount as expense_amt,
   'sharath chit' as expense_type
FROM {{ ref("stg_investments_sharath_chit") }}
UNION ALL
select
   6 as investment_code,
   month_start_date,
   amount as expense_amt,
   'Bike Insurance KA51HC3151' as expense_type
FROM {{ ref("stg_insurance_KA51HC3151") }}
UNION ALL
select
   6 as investment_code,
   month_start_date,
   amount as expense_amt,
   'edelweisstokio' as expense_type
FROM {{ ref("stg_investments_edelweisstokio") }}
UNION ALL
select
   6 as investment_code,
   month_start_date,
   amount as expense_amt,
   'lic' as expense_type
FROM {{ ref("stg_investments_lic") }}
UNION ALL
select
   6 as investment_code,
   month_start_date,
   amount as expense_amt,
   'maxlife_term_insurance' as expense_type
FROM {{ ref("stg_maxlife_term_insurance") }}
UNION ALL
select 
       12 as investment_code,
       md.month_start_date,
       CASE WHEN md.month_start_date >= '2023-07-01'
            THEN 12000
            ELSE 0
        End as
            expense_amt,
       'Appa & Amma (Gobi Home Expenses)' as expense_type
from {{ source("MONTHLY_EXPENSES_SOURCE", "dates_mnthly") }} md
UNION ALL
SELECT
       101 AS investment_code,
       md.month_start_date,
       CASE WHEN md.month_start_date >= '2026-01-01' THEN 152775 ELSE 0 END AS expense_amt,
       'Forckenbeckstraße 64 Rent (€1,500/mo)' AS expense_type
FROM {{ source("MONTHLY_EXPENSES_SOURCE", "dates_mnthly") }} md
UNION ALL
SELECT
       101 AS investment_code,
       md.month_start_date,
       CASE WHEN md.month_start_date >= '2026-01-01' THEN 6111 ELSE 0 END AS expense_amt,
       'Forckenbeckstraße 64 Power / Electricity (€60/mo)' AS expense_type
FROM {{ source("MONTHLY_EXPENSES_SOURCE", "dates_mnthly") }} md
UNION ALL
SELECT
       101 AS investment_code,
       md.month_start_date,
       CASE WHEN md.month_start_date >= '2026-01-01' THEN 5093 ELSE 0 END AS expense_amt,
       'Forckenbeckstraße 64 Internet Fees (€50/mo)' AS expense_type
FROM {{ source("MONTHLY_EXPENSES_SOURCE", "dates_mnthly") }} md
UNION ALL
SELECT
       102 AS investment_code,
       md.month_start_date,
       CASE WHEN md.month_start_date >= '2026-01-01' THEN 9167 ELSE 0 END AS expense_amt,
       'Lichtenrader Damm 80 Power — Vattenfall (€90/mo)' AS expense_type
FROM {{ source("MONTHLY_EXPENSES_SOURCE", "dates_mnthly") }} md
UNION ALL
SELECT
       102 AS investment_code,
       md.month_start_date,
       CASE WHEN md.month_start_date >= '2026-01-01' THEN 5093 ELSE 0 END AS expense_amt,
       'Lichtenrader Damm 80 Internet — Vodafone (€50/mo)' AS expense_type
FROM {{ source("MONTHLY_EXPENSES_SOURCE", "dates_mnthly") }} md
UNION ALL
SELECT
       102 AS investment_code,
       md.month_start_date,
       CASE WHEN md.month_start_date >= '2026-01-01' THEN 4074 ELSE 0 END AS expense_amt,
       'Lichtenrader Damm 80 Building Insurance — Allianz (€40/mo)' AS expense_type
FROM {{ source("MONTHLY_EXPENSES_SOURCE", "dates_mnthly") }} md
UNION ALL
SELECT
       102 AS investment_code,
       md.month_start_date,
       CASE WHEN md.month_start_date >= '2026-01-01' THEN 3344 ELSE 0 END AS expense_amt,
       'Lichtenrader Damm 80 Grundsteuer Property Tax (€32.83/mo)' AS expense_type
FROM {{ source("MONTHLY_EXPENSES_SOURCE", "dates_mnthly") }} md
UNION ALL
SELECT
       102 AS investment_code,
       md.month_start_date,
       CASE WHEN md.month_start_date >= '2026-01-01' THEN 1870 ELSE 0 END AS expense_amt,
       'Lichtenrader Damm 80 GEZ Rundfunkbeitrag (€18.36/mo)' AS expense_type
FROM {{ source("MONTHLY_EXPENSES_SOURCE", "dates_mnthly") }} md
UNION ALL
select
   6 as investment_code,
   month_start_date,
   amount as expense_amt,
   'aviva' as expense_type
FROM {{ ref("stg_investments_aviva") }}
UNION ALL
select
   5 as investment_code,
   month_start_date,
   amount as expense_amt,
   'Velusamy Shakti chit' as expense_type
FROM {{ ref("stg_investments_velusamy_shakti_chit") }}
UNION ALL
select
   6 as investment_code,
   month_start_date,
   amount as expense_amt,
   'pnbmetlife' as expense_type
FROM {{ ref("stg_investments_pnbmetlife") }}
UNION ALL
select
   5 as investment_code,
   month_start_date,
   amount as expense_amt,
   'Maruthu Anna chit' as expense_type
FROM {{ ref("stg_investments_maruthu_anna_chit") }}
UNION ALL
select
   5 as investment_code,
   month_start_date,
   amount as expense_amt,
   'Manju Akka chit' as expense_type
FROM {{ ref("stg_investments_manju_akka_chit") }}