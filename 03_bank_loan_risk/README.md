# FinSight | Loan Portfolio & Credit Risk Exploration

**Portfolio project · Python · SQL · Power BI**

## Business question
A fictional lender wants a descriptive view of its loan portfolio, repayment outcomes and exposure across customer segments.

## Files
- `data/raw/loan_portfolio.csv` — synthetic loan-level practice data.
- `python/analyze.py` — validation, portfolio summaries and exports.
- `sql/analysis.sql` — SQL for portfolio exposure and default rates.
- `powerbi/measures.dax` — starter DAX measures.
- `reports/findings_template.md` — reporting template.

## Run
```bash
python -m pip install -r requirements.txt
python python/analyze.py
```

## Dashboard pages
1. Portfolio Overview — total loans, principal issued, defaulted principal, default rate.
2. Risk Segments — default rate by credit-score band, employment and purpose.
3. Exposure Analysis — loan amount distribution and outstanding/defaulted exposure.
4. Customer Profile — income-to-loan ratio and term mix.

## Responsible-use note
The data and outcomes are synthetic. This is an educational descriptive-analysis project, not a credit-scoring model or lending recommendation. Do not use it to make real credit decisions.
