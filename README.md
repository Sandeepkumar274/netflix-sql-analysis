# Netflix User Base & Subscription Revenue Analysis (MySQL)

## 📌 Project Overview
Relational SQL analysis of a normalized Netflix subscriber database (`netflix`) designed to uncover country-level revenue performance, device adoption trends, demographic cohorts, and subscription tier profitability.

## 🗄️ Database Schema
The analysis joins five normalized tables:
- `netflixuser_base` (Fact table: `User_ID`, `Monthly_Revenue`, `Join_Date`, `LMP`, `Age`, `Country_Id`, `Device_Id`, `Gender_Id`, `Subscription_ID`)
- `country_table` (`Country_ID`, `Country`)
- `device_table` (`Device_ID`, `Device`)
- `gender_table` (`gender_id`, `Gender`)
- `subscription_table` (`Subscription_code`, `Subscription_Type`)

---

## 🔍 Business Questions Answered
1. **Regional Monetization:** Calculated rounded average monthly revenue (`AVG(Monthly_Revenue)`) by country to identify top revenue-generating markets.
2. **Device Usage & Revenue:** Evaluated total active users, age ranges (`MIN`, `AVG`, `MAX`), and cumulative revenue across devices (including focused analysis on **Tablet** and **Laptop** segments).
3. **Cohort Filtering via Subqueries:** Isolated subscriber profiles and subscription plans for users older than the overall average user age using nested subqueries.
4. **Demographic Segmentation:** Analyzed user distribution across the **30–40 age bracket** by country and minimum age across gender segments.
5. **Subscription Tier Performance:** Computed total and maximum monthly revenue across non-Basic subscription plans (`Subscription_Type <> 'Basic'`) segmented by country and tier.

---

## 🛠️ SQL Skills Demonstrated
- Multi-table `INNER JOIN` operations across 5 normalized tables
- Aggregate functions (`COUNT`, `SUM`, `AVG`, `MIN`, `MAX`, `ROUND`)
- Grouping & multi-column segmentation (`GROUP BY`)
- Filtering with `WHERE`, `IN`, `BETWEEN`, and inequality operators (`<>`)
- Scalar subqueries for dynamic average-age benchmarking

---

## 📂 Repository Files
- `Netflix_analysis.sql` — Complete SQL script containing all analytical queries
