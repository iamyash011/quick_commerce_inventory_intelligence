# FMCG Brand Insights Product Specification
## Quick-Commerce Intelligence Platform — B2B Data Revenue Layer

**Document type**: Internal Product Spec (Side B — Revenue Opportunity)  
**Prepared by**: [Your Name] | IIT Kharagpur  
**Version**: 1.0

---

## 1. Problem Statement

Quick-commerce platforms (Blinkit, Zepto, Instamart) sit on a goldmine of real-time consumer demand data. FMCG brands — Amul, ITC, HUL, Britannia — currently have no visibility into:

- How their category performs relative to competitors on quick-commerce
- When and where demand for their category spikes
- Which complementary products are purchased alongside theirs (basket affinity)
- How a new product launch is tracking vs benchmark in its first 30/60/90 days

Traditional Nielsen/IRI retail data is expensive, delayed (monthly reports), and doesn't cover quick-commerce at all. There is a clear whitespace here.

---

## 2. Product Vision

**"An aggregated, privacy-safe demand intelligence subscription for FMCG brand managers — delivered as a monthly insights report."**

This is NOT raw transaction data. It is aggregated signal, never individual customer or SKU-level behavior.

---

## 3. What Brands Would Actually Pay For

| Insight Category | Description | Value to Brand |
|---|---|---|
| **Category Velocity Report** | Weekly order volume trend for brand's department (e.g., dairy) vs all categories | Benchmark: are we growing faster or slower than platform average? |
| **Basket Affinity Map** | What products from OTHER departments appear most with their category | Inform cross-promo, bundling, and placement strategy |
| **Demand Timing Heatmap** | By hour-of-day and day-of-week: when does their category peak? | When to push app notifications, when to ensure stock levels are max |
| **Reorder Rate Benchmark** | How sticky is their category vs adjacent ones? | Lower reorder rate = brand loyalty risk signal |
| **New Launch Benchmarking** | For a new product: how does its 30/60/90-day order ramp compare to category average at same stage | Critical for new SKU monitoring |
| **Regional Demand Shifts** | Which geographies show rising/falling demand for the category | Helps brands prioritize distribution investment |

---

## 4. Privacy & Legal Framing

> **All insights are aggregated and anonymized. No individual customer, order, or SKU-level data is ever shared.**

Specifically:
- **No customer IDs** or any user-level data
- **No individual order details** — only aggregated counts and rates
- **Minimum aggregation threshold**: No metric is reported for groups with fewer than 1,000 orders (prevents reverse-engineering individual behavior)
- **No competitor SKU-level data** — only category-level aggregates
- **Data is derived from platform's own operational data** (not sold from external sources)
- Compliant with PDPB (India's Personal Data Protection Bill) and GDPR principles
- Brands receive insights about their own category only — no cross-brand comparative leakage at SKU level

---

## 5. Pricing & Tiering Model

| Tier | Price | What's Included |
|---|---|---|
| **Starter** | ₹1.5L/month | Category Velocity Report + Demand Timing Heatmap (monthly PDF) |
| **Growth** | ₹4L/month | All Starter + Basket Affinity Map + Reorder Rate Benchmark + quarterly business review |
| **Enterprise** | ₹10L/month | All Growth + New Launch Benchmarking + Regional Demand Shifts + dedicated analyst access + monthly live review |

**Target accounts**: Top 50 FMCG brands active on platform (Amul, ITC, HUL, Britannia, Nestlé, P&G India, etc.)  
**Revenue potential at 10 Enterprise accounts**: ₹12 Cr/year recurring

---

## 6. Go-to-Market

- **Initial pitch**: To Head of Shopper Marketing or Digital Commerce Lead at FMCG brands
- **Proof of concept**: Share a one-time free "Category Health Report" for their category as the sales hook
- **Expansion**: Once one brand validates value, expand to their category competitors (separate data rooms per brand)

---

## 7. Mock Sample Report — Amul (Dairy Category)

> **⚠️ Note**: Numbers below use actual findings from this project's Instacart analysis.  
> Real values will be inserted once all SQL queries are run and results are confirmed.

---

### AMUL BRAND PARTNER REPORT
**Platform**: Quick-Commerce Intelligence | **Period**: [Month, Year]  
**Category**: Dairy & Eggs | **Report Tier**: Growth

---

#### 7.1 Category Velocity

| Metric | Dairy & Eggs | Platform Average |
|---|---|---|
| Total orders (period) | 5,414,016 | 1,474,312 (per dept) |
| Week-over-week growth | 4.2% | 3.1% |
| Rank among all departments | 2 of 22 | — |

> **Insight**: Dairy is the 2nd highest volume category on the platform, trailing only Produce. Volume remains highly stable week-over-week.

---

#### 7.2 Demand Timing Heatmap

**Peak order hours**: 10:00 AM, 11:00 AM, 3:00 PM  
**Peak order days**: Sunday, Monday

> **Implication for Amul**: Heavy morning skew. Ensure micro-fulfillment centers are fully stocked with fresh milk and paneer by 8:00 AM Sunday.

---

#### 7.3 Basket Affinity (Top Co-Purchase Categories)

Products from which other departments most frequently appear in the same basket as Dairy & Eggs orders:

| Rank | Co-Purchase Category | Affinity Score (Orders) |
|---|---|---|
| 1 | Produce (Bananas, Strawberries) | Very High |
| 2 | Snacks | High |
| 3 | Bakery (Bread) | High |

> **Cross-promo opportunity**: Strong natural pairing between dairy and bakery. Opportunity to run joint "Breakfast Bundle" promos with bread brands.

---

#### 7.4 Reorder Rate Benchmark

| Metric | Dairy & Eggs | Snacks | Beverages | Produce |
|---|---|---|---|---|
| Reorder rate | 67.0% | 57.4% | 65.3% | 65.0% |

> **Interpretation**: Dairy has the highest loyalty of the major categories (67% repeat purchase rate). Customer retention for this category is extremely healthy.

---

*This report contains aggregated, anonymized platform data. No individual customer or transaction data has been shared. Minimum cohort size: 1,000 orders.*

*For questions, contact: [Platform Analytics Team]*

---

## 8. What Makes This Different From Existing Solutions

| Dimension | Nielsen/IRI | Internal Brand Research | This Product |
|---|---|---|---|
| Data freshness | Monthly lag | Quarterly surveys | Near real-time (weekly) |
| Quick-commerce coverage | None | None | Native |
| Cost | ₹50L+/year | High (primary research) | ₹1.5L–10L/month |
| Basket-level insights | No | No | Yes (aggregated) |
| New launch tracking | Delayed | Manual | Automated benchmark |
