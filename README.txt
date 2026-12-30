# B2B SaaS Adoption, Retention & Churn Dashboard (SQL + Power BI)

> **Synthetic Data Disclaimer:** All account records, INR ARR figures, user activity logs, and churn reasons in this project are synthetic data created solely for Business Analyst portfolio demonstration.

## Business Problem & Objective
Analyze customer retention, product adoption, and revenue churn across **Starter**, **Growth**, and **Enterprise** B2B SaaS accounts to identify high-risk revenue and give Customer Success teams actionable intervention triggers.

## Data Model & Tech Stack
- **SQL (MySQL):** Data validation, aggregation, and cohort/tier summaries (`queries.sql`).
- **Power BI & DAX:** Star schema (`accounts` dimension linked 1:Many to `users` and `usage_events`) with custom DAX measures (`Total Accounts`, `Total ARR`, `Lost ARR`, `Churn Rate %`).

## Dashboard Structure
1. **Executive Overview:** Top-line KPI cards, `plan_tier` and `industry` slicers, Lost ARR vs. Churn Rate % combo chart, and top churn drivers.
2. **Onboarding & Engagement:** User activation breakdown by role (`Admin`, `Manager`, `Analyst`) and feature adoption across `usage_events`.
3. **Action Plan:** High-ARR account priority table with `churn_flag` comparison slicer and Customer Success intervention triggers.

## Key Recommendations
- **Accelerate Week-1 Onboarding:** Trigger Day-3 and Day-7 in-app nudges in Starter and Growth tiers to address *Low adoption* and *Missing workflow* churn.
- **Eliminate Single-Champion Risk:** Require at least 2 active users (1 Admin + 1 Analyst/Manager) within 14 days for Growth and Enterprise accounts to counter *Champion left* churn.
- **Automate QBR Triggers:** Flag high-ARR accounts with >30% monthly usage drops for proactive ROI reviews 45 days before renewal.
