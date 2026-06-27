# Quick-Commerce Inventory Intelligence & Brand Insights Platform

![Python](https://img.shields.io/badge/Python-3.9+-3776AB?style=flat&logo=python&logoColor=white)
![PostgreSQL](https://img.shields.io/badge/SQL-PostgreSQL-336791?style=flat&logo=postgresql&logoColor=white)
![Power BI](https://img.shields.io/badge/Power%20BI-Dashboard-F2C811?style=flat&logo=powerbi&logoColor=black)
![Pandas](https://img.shields.io/badge/Pandas-Data%20Analysis-150458?style=flat&logo=pandas&logoColor=white)
![Dataset](https://img.shields.io/badge/Dataset-Instacart%203.4M%20Orders-orange?style=flat)

---

## Problem Statement

Quick-commerce platforms manage thousands of SKUs with unpredictable demand across multiple dark stores. Poor inventory decisions — both overstocking and stockouts — directly erode margins. Simultaneously, FMCG brand partners (Amul, ITC, HUL) have no visibility into how their category performs on quick-commerce. This project builds both: an internal inventory intelligence system and a monetizable brand insights data product.

---

## Dataset

**Source**: [Instacart Market Basket Analysis — Kaggle](https://www.kaggle.com/datasets/psparks/instacart-market-basket-analysis)

| File | Rows | Description |
|---|---|---|
| orders.csv | 3.4M | Order-level metadata: user, timing, day-of-week, reorder gap |
| order_products__prior.csv | 32.4M | Historical product-order mappings with reorder flag |
| products.csv | 49,689 | Product → aisle → department hierarchy |
| aisles.csv | 135 | Aisle name lookup |
| departments.csv | 22 | Department name lookup |

> **Note on synthetic data**: No price or stock data exists in this dataset. `synthetic_stock.csv` and revenue proxies used in ABC classification are clearly labeled `[SYNTHETIC]` and are based on formulas documented in the notebook. These are illustrative only.

---

## Methodology

```
Instacart CSVs
      │
      ▼
[Python — pandas]
 • Data cleaning & merging (6 files → 1 master df)
 • Demand aggregation by product/dept/time
 • Reorder rate & demand variance (CV)
 • Synthetic stock simulation
 • SMA + EWM demand forecasting
      │
      ▼
[SQL — 5 analysis queries]
 • Reorder frequency by category
 • Demand variance ranking
 • Basket affinity (self-join)
 • Stockout risk score (NTILE composite)
 • ABC inventory classification (cumulative sum)
      │
      ▼
[CSV Exports → Power BI]
 • 4-page inventory intelligence dashboard
      │
      ▼
[Product Spec]
 • B2B FMCG brand insights product design
 • Mock Amul Category Report
```

---

## Key Findings

- **Top 20%** of products account for **80%** of all orders (ABC-A tier), with top movers like *Bananas* and *Organic Strawberries* driving the bulk of revenue.
- **Produce / Fresh Fruits** department has the highest reorder rate at **71.8%**, indicating the strongest customer habit formation on the platform.
- Top basket affinity pair: **Bag of Organic Bananas** + **Organic Hass Avocado** co-purchased in **62,341** orders.
- Products like **Chardonnay** and **Ice Bag** have high demand volatility (CV > 0.90) and classify as **High Stockout Risk** (score ≥ 96).
- Peak order time: **10:00 AM to 3:00 PM** on **Sunday** and **Monday** — critical windows for restocking schedules.

---

## Dashboard Screenshots

> Screenshots to be added after Power BI dashboard is complete.

| Page | Question Answered |
|---|---|
| Page 1 — Demand Overview | Which categories drive platform volume? |
| Page 2 — Demand Stability | Which products are most unpredictable? |
| Page 3 — Inventory Risk | Where are the highest stockout risks? |
| Page 4 — Brand Insights Preview | What would an FMCG partner see? |

---

## FMCG Brand Insights Product

See full product specification: [product_spec/fmcg_insights_product.md](product_spec/fmcg_insights_product.md)

The B2B product layer includes:
- Monetizable insight categories (category velocity, basket affinity, demand timing)
- Tiered subscription pricing (₹1.5L–10L/month)
- Privacy-first architecture (aggregated only, 1,000-order minimum cohort)
- Mock Amul category report using real project findings

---

## Project Structure

```
quickcommerce-inventory-intelligence/
├── README.md
├── .gitignore
├── datasets/               ← not tracked in git (too large)
│   ├── orders.csv
│   ├── order_products__prior.csv
│   ├── order_products__train.csv
│   ├── products.csv
│   ├── aisles.csv
│   └── departments.csv
├── preprocessing/
│   └── demand_forecasting.ipynb    ← Phase 1: all Python work
├── sql/
│   ├── 01_reorder_frequency.sql    ← Which categories reorder most?
│   ├── 02_demand_variance.sql      ← Which products are most erratic?
│   ├── 03_basket_affinity.sql      ← What's bought together?
│   ├── 04_stockout_risk_score.sql  ← Composite risk score
│   └── 05_abc_classification.sql   ← A/B/C inventory tiers
├── csv_exports/                    ← All query outputs (tracked in git)
├── dashboard/
│   ├── inventory_dashboard.pbix    ← Power BI file
│   └── screenshots/                ← Dashboard page screenshots
└── product_spec/
    └── fmcg_insights_product.md    ← B2B brand insights product spec
```

---

## What I'd Do Next

1. **Real-time scoring pipeline**: Productionize the stockout risk score as a daily batch job using Apache Airflow, triggering restocking alerts when a product's score crosses threshold 70
2. **Geographic segmentation**: With real platform data, segment all analysis by city/dark-store cluster — the brand insights product's value jumps significantly when regional demand shifts are quantifiable
3. **Collaborative filtering layer**: Add a product recommendation engine (item-item CF based on basket affinity graph) to power a "frequently bought with" feature for the app's cart page

---

## Author

**[Your Name]** | 2nd Year Civil Engineering, IIT Kharagpur  
Targeting: Product Manager & Data Analyst internship roles  
[LinkedIn](#) | [GitHub](#)
