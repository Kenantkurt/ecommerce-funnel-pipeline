# E-commerce Funnel and Retention Analysis

**Where do we lose our customers: before they buy, or after their first order?**

An end-to-end analysis of **233 million real e-commerce events** from **10 million users** (REES46 multi-category store, October 2019 – January 2020). Built in Databricks (PySpark, Delta Lake, SQL) with a bronze → silver → gold pipeline, and shown in a Tableau Public dashboard.

**[Live dashboard on Tableau Public](https://public.tableau.com/app/profile/kenan.kurt/viz/ecommerce_dashboard_17959011017170/Dashboard1)**

[![Dashboard preview](images/dashboard_preview.png)](https://public.tableau.com/app/profile/kenan.kurt/viz/ecommerce_dashboard_17959011017170/Dashboard1)

---

## The answer in 30 seconds

**Mostly before the cart.** In January, buyers fell **28%** compared with December, while visitors fell only **4%**. People still came to the store, but fewer of them added products to the cart.

| Funnel step | December | January | Change |
|---|---:|---:|---:|
| Product viewers | 4.58M | 4.38M | −4% |
| Added to cart | 924K | 741K | −20% |
| Buyers | 501K | 359K | −28% |

## Key insights

1. **4 in 5 viewers never add a product to the cart.** Of 100 viewers, 20 added to cart in December and 17 in January. This is the biggest loss in the funnel.
2. **The more expensive the product, the fewer viewers add it to cart.** About 14% under 165 compared with 7% over 1000. In January the cheaper price bands fell the most.
3. **Fewer new customers came back.** Next-month return fell from 26% (October cohort) to 22% (November) and 15% (December). Returning customers fell only 7% in January, new customers 38%.

## Recommendation

1. **A/B test the product page for expensive products**, where the cart rate is lowest. Primary metric: viewers who add to cart. Guardrails: revenue per visitor and return rate.
2. **Test a free-shipping threshold for cheap products**, where more carts are lost after the cart.

## How it is built

| Layer | Notebook | What it does |
|---|---|---|
| Data check | `00_data_check` | Profiles the raw data before any cleaning: grain, duplicates, nulls, date gaps, tracking problems |
| Bronze | (Databricks Volume → Delta) | Raw monthly CSV files loaded as they are |
| Silver | `01_silver` | Removes exact duplicates, fixes types, writes a decision for every kind of missing value |
| Gold | `02_gold` | 8 tables in SQL: orders, funnel, funnel by category, brand and price band, cart abandonment, monthly overview, retention cohorts |
| Analysis | `03_analysis` | 7 findings in story order, each with its query and the numbers behind it |
| Dashboard | Tableau Public | 3 KPI cards and 5 charts, each title is a finding |

## Data quality checks

- **380,454** exact duplicate rows removed
- **495,759** zero prices set to NULL (not deleted)
- **10,002,385** different users, **52,321,177** sessions
- Cart tracking was incomplete until 8 November, so the funnel compares **December and January** only
- About **40–46%** of the top brands' events had a wrong category label (for example iPhones under "construction tools"), so I used **brand and price** instead of category

## Limitations

- One month comparison (December vs January), so part of the drop is the normal end of the holiday season
- No device, checkout step, shipping cost or order ID in the data. An order is defined as a session with purchases
- The currency and the store's country are not stated

## Tools

Databricks (Free Edition) · PySpark · Delta Lake · Spark SQL · Tableau Public · Git and GitHub (one pull request per step)

## Next steps

- Move the gold tables to **dbt** models with tests
- Orchestrate the pipeline with **Airflow**
- Add **GitHub Actions CI** (linting, tests)
