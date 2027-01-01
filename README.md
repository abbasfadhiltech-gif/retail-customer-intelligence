# 🛒 Retail Customer Intelligence
### An AI-powered analytics pipeline that turns 40M+ raw retail records into daily decisions

> **New data lands. The pipeline cleans it, models it and reports it. The manager gets the dashboard every morning.**
> No exports. No copy-paste. No manual steps in a routine load.

`SQL` · `Star Schema` · `Power BI (DirectQuery)` · `n8n` · `AI Assistant`

---

## 💡 The problem

Retail teams rarely lack data. They lack **time between the data and the decision**. Files arrive, someone cleans them by hand, someone rebuilds the report, and by the time it reaches a manager, the moment has passed.

**I built a system that closes that gap.**

## ⚡ What it does

| | |
|---|---|
| 📥 **Ingests** | 8 retail datasets, 40M+ records |
| 🧹 **Cleans** | A dedicated SQL layer, tested before modelling |
| ⭐ **Models** | A star schema built for analytics |
| ❓ **Answers** | 20 business questions, each as a reusable SQL view |
| 📊 **Visualizes** | A 5-page interactive Power BI dashboard |
| 🤖 **Converses** | An AI assistant that answers business questions from the data model |
| 📧 **Delivers** | The dashboard in the manager's inbox every morning |
| 🛡️ **Protects** | An email alert and human approval for any new table or column |

## 🏗️ Architecture

**Data flow:** New data → Raw → Clean (8 views) → Star schema (8 tables) → Analytics (20 views) → Power BI → Manager's inbox

**AI assistant:** connected to the star schema.

**Schema changes:** a new table or column triggers an email and waits for approval.

**n8n orchestrates the workflow from ingestion to delivery.**

## 🧱 The four layers

**1. Raw: keep the source intact.**
The eight files are loaded as they arrive, then checked with 8 test scripts.

`transaction_data` · `product` · `hh_demographic` · `campaign_desc` · `campaign_table` · `coupon` · `coupon_redempt` · `causal_data`

**2. Clean: fix without overwriting.**
Eight views sit on top of the raw tables, so every transformation is traceable and the original data is never altered.

**3. Star: model for questions.**

| Type | Tables |
|---|---|
| Facts | `fct_transaction_data`, `fct_causal_data`, `fct_coupon_redempt` |
| Dimensions | `dim_product`, `dim_household_demographic`, `dim_campaign_desc` |
| Bridges | `bridge_coupon`, `bridge_campaign_table` |

**4. Analytics: one view per business question.**
Business logic lives in SQL, so the dashboard reads prepared answers.

## 📊 The dashboard

A custom dark theme, animated page intros and button navigation.

| Page | Questions it answers |
|---|---|
| **Overview** | How is the business doing? Weekly sales, basket value, top manufacturers, income segments, brand mix |
| **Customers** | Who is buying? Age, income, homeownership, coupon redemption by family size |
| **Products** | What is selling? Top products, brands and manufacturers by department |
| **Promotions** | Are offers working? Campaign sales, discounts by week and department, coupon redemptions |
| **Stores** | Where is it selling? Store and department performance, sales by day |

The report uses **DirectQuery**, and the Overview page auto-refreshes on a **15-minute** interval.

## 🛡️ Automation with a human in control

Full automation is risky when the data changes shape. So the pipeline handles the two cases differently:

- ✅ **New rows:** processed automatically.
- ✋ **New table or column:** I receive an email and decide whether it goes in.

## 🎯 Business value

- **Faster decisions:** reporting is ready at the start of the day.
- **Less repetitive work:** routine loads need no manual handling.
- **Wider access:** managers can ask questions without writing SQL.
- **More trust:** layered data, tests and approval gates.

## 🧠 Skills demonstrated

**Data engineering** (layered architecture, data cleaning and testing) · **Data modelling** (star schema, bridge tables) · **SQL analytics** · **BI and dashboard design** · **Workflow automation** · **Applied AI**


## Next Version
Databricks Applications For Large Data.

## 📚 Data Source (Real World Data):
=======
## 🗺️ What's next

- [ ] Customer segmentation (RFM)
- [ ] Campaign uplift analysis
- [ ] Sales forecasting
- [ ] Automated alerts on unusual sales changes
=======
## Next Version
Databricks Applications for a large data.
>>>>>>> b9f7a50 (Revise 'Next Version' section in README)

## 📚 Data Source
>>>>>>> cfe7543 (Create README.md for Retail Customer Intelligence project)
https://www.dunnhumby.com/source-files/
---
