# Music-Streaming-Catalog-Valuation-Revenue-Decay-Analysis

A catalog valuation and revenue concentration study covering 84,979 tracks and 18.22 billion streams across 12 genres (2015–2025). Using Python, I deduplicated track records, modeled gross royalty cash flows at $0.0035 per stream rate, and grouped releases into lifecycle cohorts. Using SQL CTEs and cumulative window functions, I calculated 80/20 Pareto concentration risk and post release decay curves, visualizing the results in a Tableau dashboard. 

**[View Live Interactive Tableau Dashboard](https://public.tableau.com/app/profile/willis.le6997/viz/StreamingCatalogRevenueDecay/Dashboard1)**

## Tools & Methodology
* **Python:** Deduplicated 84,979 track records, standardized release dates, calculated track age in months, and modeled estimated gross royalty revenue (**$63.77M** total) using a blended **$0.0035 per-stream** payout rate.
* **SQL:** Wrote Common Table Expressions and cumulative window functions to quantify revenue concentration across artists and tracks and compare monthly revenue durability across *Frontline (0–18 mo)*, *Mid-Catalog (19–36 mo)*, and *Deep Catalog (37+ mo)* cohorts.
* **Tableau:** Designed a 4 view catalog valuation dashboard featuring a KPI summary, a dual-axis 80/20 Pareto concentration chart, multi genre post-release decay curves, and a lifecycle cohort breakdown.

## Key Financial Findings
* **Hit Driven Concentration:** Just **1.33% of tracks** (1,131 out of 84,979) and **1.76% of artists** (1,099 out of 62,378) generated **80%** of the catalog's **$63,769,527.50** estimated gross revenue, demonstrating steeper concentration than a traditional 80/20 split.
* **Steep Post Release Revenue Decay:** Average monthly revenue peaked immediately at release (**$1,030.16/month** at Month 0 and **$864.55/month** at Month 1), fell by over **95%** to **$44.11/month** by Month 12, and stabilized around **$10.09/month** in the deep-catalog phase (37+ months).
* **Financial Backbone:** Despite lower per track monthly averages, tracks aged 37+ months accounted for **72.3%** of the catalog and generated **71.15% ($45.37M)** of cumulative revenue, led by **Hip-Hop ($6.67M)**, **R&B ($5.69M)**, and **Metal ($5.62M)**.
