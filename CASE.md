# E‑commerce — Prime vs Non‑Prime Revenue (SQL • Python • Excel)
**Date:** 2025-08-19

## Business case
Leadership wants a clear view of how **Prime** vs **Non‑Prime** customers drive revenue. 
Answer:
- What is total revenue by segment and how is it trending daily/monthly?
- What is **AOV** (avg order value) and **order frequency** difference between segments?
- How much revenue share does Prime contribute over time?

## Dataset
- `data/customers.csv` — id, name, is_prime (0/1), signup_date
- `data/orders.csv` — id, customer_id, order_date, status, total_amount

Synthetic but realistic for the last ~45 days.

## KPIs
- Revenue by segment (overall, daily, monthly)
- **Prime share** of revenue (%)
- **AOV** by segment
- **Orders per customer** by segment

## Deliverables
- **SQL** → `sql/schema.sql`, `sql/load.sql`, `sql/analysis.sql`
- **Python** → `python/analysis.py` (saves charts in `python/outputs/`)
- **Excel** → `excel/workbook.xlsx` (Raw sample, Clean daily revenue table, Dashboard chart)

## Expected outputs
- Daily revenue lines (Prime vs Non‑Prime)
- Prime revenue share by month
- AOV comparison bar chart
