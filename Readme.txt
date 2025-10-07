# 🏪 Walmart Revenue Analysis Dashboard

### 📊 Data-Driven Insights into Factors Affecting Weekly Sales

---

## 🧾 Project Overview

This project analyzes **Walmart’s weekly sales performance** across multiple stores to uncover **key factors influencing revenue** — including **holidays, temperature, fuel prices, consumer price index (CPI)**, and **unemployment rate**.  

The analysis combines **data wrangling (MySQL, Python)** and **visual storytelling (Power BI)** to transform raw sales data into actionable business insights.  
The final dashboard helps both executives and marketing teams make **data-informed decisions** that improve sales strategies and campaign planning.  

---

## 🎯 Objectives

- Clean and prepare Walmart sales data for accurate analysis.  
- Identify how economic and environmental factors impact revenue.  
- Visualize patterns in sales over time and across stores.  
- Provide **marketing-driven recommendations** based on insights.  

---

## 🧰 Tools & Technologies

| Category | Tools Used |
|-----------|-------------|
| **Data Cleaning & Wrangling** | Python (Pandas), MySQL |
| **Data Visualization** | Power BI |
| **Documentation & Reporting** | Excel, Markdown |
| **Version Control** | GitHub |

---

## ⚙️ Data Preparation

The original dataset included columns such as:
- `Store`  
- `Date`  
- `Weekly_Sales`  
- `Holiday_Flag`  
- `Temperature`  
- `Fuel_Price`  
- `CPI`  
- `Unemployment`

**Data Wrangling Steps (SQL & Python):**
1. Removed duplicates and cleaned column names.  
2. Converted date format and extracted `Year`, `Month`, and `Week`.  
3. Filled missing values with median where applicable.  
4. Created categorical fields such as:
   - `Temperature Range` (Cold / Moderate / Hot)
   - `Holiday_Flag` (Binary)
5. Aggregated weekly sales by store, date, and category.

---

## 📈 Key Visuals in Dashboard

| Visual | Purpose |
|---------|----------|
| **KPI Cards** | Total Revenue, Avg Sales per Store, Holiday Growth %, Store Count |
| **Line Chart** | Weekly Sales Trend over Time |
| **Bar Chart** | Top 10 Stores by Average Weekly Sales |
| **Scatter Plot** | Fuel Price vs Weekly Sales |
| **Column Chart** | Average Sales by Temperature Range |
| **Table** | Key Findings and Marketing Recommendations |
| **Slicers** | Year, Store, Holiday_Flag, Temperature Range |

---

## 💡 Key Findings

1. **Holiday weeks drive the highest revenue** (+20% average growth).  
2. **Fuel prices** have an inverse relationship with sales — higher fuel costs reduce store visits.  
3. **Moderate temperatures** correlate with higher shopping activity.  
4. **Higher CPI** (strong purchasing power) leads to better sales.  
5. **Higher unemployment** negatively impacts sales volume.  

---

## 💬 Business & Marketing Recommendations

| Insight | Action | Impact |
|----------|---------|--------|
| Holiday weeks boost revenue | Increase promotional budgets and stock before holidays | 🔼 High |
| High fuel prices reduce visits | Emphasize e-commerce and delivery offers | 🟡 Medium |
| CPI rise = higher spending | Push premium products during high CPI periods | 🔼 High |
| Tier 3 stores underperform | Offer bundled discounts and loyalty programs | 🟡 Medium |

---

## 🎨 Dashboard Design (Power BI)

**Color Theme:** Walmart Blue (#0071CE), Yellow (#FFC220), White, and Light Gray  
**Font:** Segoe UI  
**Layout:**  
- Top → KPI Cards  
- Middle → Trends & Economic Impact  
- Bottom → Insights & Recommendations  

Interactive slicers include **Year**, **Store**, **Holiday_Flag**, and **Temperature Range**, allowing users to drill into specific periods or conditions.

---

## 📂 Dataset
Public dataset: *Walmart Sales Data* (CSV format)  
📊 Cleaned version available in this repo: [`Walmart_Sales_Wrangled.xlsx`](./Walmart_Sales_Wrangled.xlsx)

---

## 🧠 Learnings

- Applied **data wrangling and feature engineering** techniques to prepare data for BI use.  
- Practiced **SQL aggregation queries** to derive economic correlations.  
- Built a **one-page business dashboard** that translates analytics into decisions.  
- Strengthened **data storytelling** and presentation skills for marketing audiences.  

---

## 👨‍💻 Author
**Evins Budy Prakoso**  
📍 Data Analyst | SQL | Power BI | Python | Excel  
🔗 [LinkedIn](https://www.linkedin.com/in/evinsbudyprakoso) | [GitHub](https://github.com/snive182)  

---

⭐ *If you found this project helpful, feel free to star the repo and share feedback!*
