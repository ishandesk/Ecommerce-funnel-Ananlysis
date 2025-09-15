# E-commerce Funnel Analysis (SQL • Power BI • Excel)

Showcase project for a Business Analyst role. It models a realistic e-commerce journey
(**view → add_to_cart → checkout → purchase**) and demonstrates funnel analytics, category trends,
and first-time vs repeat behavior.

## 🔧 Tech
- **SQL** (PostgreSQL queries; MySQL notes included)
- **Power BI** (Funnel + trends + conversion visuals)
- **Excel** (Cohort analysis workbook)
- **Python** (data generation + quick analysis)

## 📁 Repository Structure
```
ecom-funnel-analysis/
├─ data/
│  ├─ users.csv
│  ├─ products.csv
│  ├─ events.csv
│  └─ orders.csv
├─ sql/
│  ├─ 01_create_tables.sql
│  ├─ 02_load_csv_notes.sql
│  ├─ 03_funnel_queries.sql
│  └─ 99_mysql_compatibility_notes.sql
├─ excel/
│  └─ cohort_analysis.xlsx
├─ powerbi/
│  └─ README_powerbi.md
├─ scripts/
│  └─ analysis.py
└─ screenshots/
   ├─ funnel_sessions.png
   ├─ category_revenue_trend.png
   └─ first_vs_repeat_revenue.png
   └─ conversion_by_source.png
```

## 🚀 What this shows
- **Funnel conversion** at each stage
- **Monthly revenue trend by category**
- **Channel performance** (view → purchase conversion)
- **Cohort retention and repeat purchase**

## 🗄️ Load to SQL
Use `sql/01_create_tables.sql` then `sql/02_load_csv_notes.sql` for import commands. Run analyses in `sql/03_funnel_queries.sql`.

## 📊 Power BI
See `powerbi/README_powerbi.md` for measures and visuals to recreate. You can export fresh screenshots after importing the CSVs.

## 🧮 Excel
Open `excel/cohort_analysis.xlsx` → sheets: `cohort_pivot`, `first_vs_repeat`.
Focus on **retention_rate** and **repeat revenue share**.

## 📷 Screenshots (preview)
See `/screenshots/*` for ready to use images in your README or portfolio.

## 🧠 Talking points for interviews
- How drop-offs differ by **acquisition channel** and **device**, and which levers to test.
- Which categories drive revenue, seasonality impacts (Nov/Dec).
- Effect of improving ATC→Checkout by +5 pts on revenue.
- Cohort-based retention and lifetime value directionally.

---

**Author:** You 😉  
**Note:** Data is synthetic but calibrated to feel realistic.