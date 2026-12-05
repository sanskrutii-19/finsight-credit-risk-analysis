-- Assume table name: loan_portfolio
-- Portfolio overview
SELECT COUNT(*) AS loans,
       ROUND(SUM(loan_amount),2) AS principal_issued,
       SUM(CASE WHEN loan_status='Default' THEN 1 ELSE 0 END) AS defaults,
       ROUND(100.0*AVG(CASE WHEN loan_status='Default' THEN 1.0 ELSE 0.0 END),2) AS default_rate_pct
FROM loan_portfolio;

-- Default rate by employment type
SELECT employment_type, COUNT(*) AS loans,
       ROUND(100.0*AVG(CASE WHEN loan_status='Default' THEN 1.0 ELSE 0.0 END),2) AS default_rate_pct,
       ROUND(SUM(loan_amount),2) AS principal
FROM loan_portfolio GROUP BY employment_type ORDER BY default_rate_pct DESC;

-- Loan purpose mix
SELECT loan_purpose, COUNT(*) AS loans,
       ROUND(SUM(loan_amount),2) AS principal,
       ROUND(100.0*AVG(CASE WHEN loan_status='Default' THEN 1.0 ELSE 0.0 END),2) AS default_rate_pct
FROM loan_portfolio GROUP BY loan_purpose ORDER BY principal DESC;

-- Credit score band analysis
SELECT CASE WHEN credit_score < 580 THEN 'Poor'
            WHEN credit_score < 670 THEN 'Fair'
            WHEN credit_score < 740 THEN 'Good'
            WHEN credit_score < 800 THEN 'Very Good'
            ELSE 'Excellent' END AS credit_band,
       COUNT(*) AS loans,
       ROUND(100.0*AVG(CASE WHEN loan_status='Default' THEN 1.0 ELSE 0.0 END),2) AS default_rate_pct
FROM loan_portfolio GROUP BY credit_band ORDER BY MIN(credit_score);
