<div align="center">
  <h1>🚀 Quick-Commerce Inventory Intelligence & Brand Insights Platform</h1>
  <p><i>A dual-sided data analytics project tackling internal inventory optimization and external B2B data monetization.</i></p>
  
  ![Python](https://img.shields.io/badge/Python-3.9+-3776AB?style=for-the-badge&logo=python&logoColor=white)
  ![PostgreSQL](https://img.shields.io/badge/SQL-DuckDB-336791?style=for-the-badge&logo=postgresql&logoColor=white)
  ![Power BI](https://img.shields.io/badge/Power%20BI-Dashboard-F2C811?style=for-the-badge&logo=powerbi&logoColor=black)
  ![Pandas](https://img.shields.io/badge/Pandas-Data%20Analysis-150458?style=for-the-badge&logo=pandas&logoColor=white)
  ![Dataset](https://img.shields.io/badge/Dataset-Instacart%20(3.4M%20Orders)-orange?style=for-the-badge)
</div>

<br/>

## 🎯 Executive Summary
**Objective:** Built a two-sided analytics platform optimizing internal inventory risk while designing a monetizable, privacy-safe demand insights product for FMCG brands.
- **Engineered data pipelines** in Python and PostgreSQL (DuckDB), processing 32M+ order records to compute demand volatility, simple/exponential moving averages, and reorder velocities.
- **Designed a composite Stockout Risk Score** and ABC classification matrix via SQL window functions, isolating erratic SKUs (e.g., Ice Bags, Chardonnay) to optimize safety stock allocation.
- **Developed a B2B product spec** demonstrating basket affinity (e.g., 62K+ Banana & Avocado co-purchases) and hourly demand heatmaps for brand monetization.

---

## 🏗️ Problem Statement

Quick-commerce platforms manage thousands of SKUs with unpredictable demand across multiple dark stores. Poor inventory decisions — both overstocking and stockouts — directly erode margins. Simultaneously, FMCG brand partners (Amul, ITC, HUL) have no visibility into how their category performs on quick-commerce. 

This project solves both problems:
1. **Side A (Internal):** An inventory intelligence system to flag stockout risks and prioritize capital.
2. **Side B (External):** A monetizable brand insights data product to generate B2B revenue.

---

## 📊 The Dataset

**Source**: [Instacart Market Basket Analysis — Kaggle](https://www.kaggle.com/datasets/psparks/instacart-market-basket-analysis)

| File | Rows | Description |
|---|---|---|
| `orders.csv` | 3.4M | Order-level metadata: user, timing, day-of-week, reorder gap |
| `order_products__prior.csv` | 32.4M | Historical product-order mappings with reorder flag |
| `products.csv` | 49,689 | Product → aisle → department hierarchy |
| `aisles.csv` & `departments.csv` | ~150 | Categorical lookup tables |

> **Note on synthetic data**: No price or stock data exists in this dataset. `synthetic_stock.csv` and revenue proxies used in the ABC classification are clearly labeled `[SYNTHETIC]` and are based on logical formulas documented in the Python notebook. These are illustrative only.

---

## 🛠️ Methodology & Tech Stack

The architecture flows from raw CSVs to actionable business insights:

```mermaid
graph TD
    A[Instacart Raw CSVs 32M+ rows] --> B[Python / Pandas Preprocessing]
    B --> C[Data Aggregation & SMA/EWM Forecasting]
    C --> D[DuckDB SQL Analytics]
    D --> E[Reorder, Basket Affinity, Stockout & ABC SQL Queries]
    E --> F[Power BI Dashboard]
    E --> G[FMCG Brand Insights Product Spec]
```

---

## 💡 Key Business Findings

After running the full 32M+ row dataset through our SQL pipelines, we discovered:

- 👑 **Pareto Principle Validated**: The **Top 20%** of products account for **80%** of all orders (ABC-A tier), with top movers like *Bananas* and *Organic Strawberries* driving the bulk of platform velocity.
- 🔁 **Highest Habit Formation**: The **Produce / Fresh Fruits** department has an industry-leading reorder rate of **71.8%**, indicating the strongest customer retention.
- 🛒 **Basket Affinity**: The most frequently co-purchased pair is **Bag of Organic Bananas + Organic Hass Avocado** (co-purchased in **62,341** distinct orders).
- ⚠️ **Inventory Risk**: Products like **Chardonnay** and **Ice Bag** exhibit extreme demand volatility (CV > 0.90) and classify as **High Stockout Risk** (score ≥ 96).
- 🕒 **Demand Timing**: Peak order volume occurs between **10:00 AM to 3:00 PM** on **Sundays** and **Mondays** — critical windows for micro-fulfillment restocking.

---

## 📂 Project Structure

```text
quickcommerce-inventory-intelligence/
├── preprocessing/
│   ├── demand_forecasting.ipynb    # Phase 1: Python data cleaning & forecasting
│   └── run_preprocessing.py        # Automated Python pipeline script
├── sql/
│   ├── run_sql_duckdb.py           # Executes SQL directly on CSVs via DuckDB
│   ├── 01_reorder_frequency.sql    # Category reorder velocity analysis
│   ├── 02_demand_variance.sql      # Demand volatility (STDDEV / CV)
│   ├── 03_basket_affinity.sql      # Frequently bought together (Self-Joins)
│   ├── 04_stockout_risk_score.sql  # Composite NTILE risk scoring
│   └── 05_abc_classification.sql   # Inventory ABC tiering framework
├── product_spec/
│   └── fmcg_insights_product.md    # B2B brand insights product specification
├── csv_exports/                    # Cleaned data ready for Power BI
└── dashboard/                      # Power BI dashboard files
```

---

## 🚀 FMCG Brand Insights Product (B2B)

See the full product specification here: [FMCG Insights Product Spec](product_spec/fmcg_insights_product.md)

The B2B product layer proposes a new revenue stream for the quick-commerce platform:
- Monetizable insight categories (category velocity, basket affinity, demand timing)
- Tiered subscription pricing (₹1.5L–10L/month per brand)
- Privacy-first architecture (aggregated only, 1,000-order minimum cohort)
- Mock Amul category report using real project findings

---

## 🔮 Future Roadmap

1. **Real-time Scoring Pipeline**: Productionize the stockout risk score as a daily batch job using Apache Airflow, triggering automated restocking alerts.
2. **Geographic Segmentation**: Segment all analysis by city/dark-store cluster to provide regional demand shifts.
3. **Collaborative Filtering**: Add a product recommendation engine (item-item CF based on the basket affinity graph) to power a "frequently bought with" feature in-app.

<br/>
<div align="center">
  <b>Author:</b> Yash | 2nd Year Civil Engineering, IIT Kharagpur<br/>
  <i>Targeting Product Manager & Data Analyst Roles</i>
</div>
