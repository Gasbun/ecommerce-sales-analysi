# 🛒 Brazilian E-Commerce Analytics Project

An end-to-end data analytics project based on the **Olist Brazilian E-Commerce dataset (2016–2018)**, covering SQL data modeling, Python EDA & statistical analysis, and Power BI dashboard visualization.

---

## 📊 Project Overview

This project analyzes over **96,000 orders** from a Brazilian e-commerce platform to uncover insights around revenue trends, delivery performance, customer behavior, and seller rankings.

**Key metrics from the dataset:**
- 💰 Total Revenue: **19 670 276**
- 📦 Total Orders: **95 831**
- 🛍️ AVG Order Value: **205.26**
- 🚚 AVG Delivery Time: **11.98 days**
- ⚠️ Late Delivery Rate: **7.71%**
- ⭐ AVG Review Score: **4.08 / 5**

---

## 🗂️ Project Structure

```
E-commerce/
│
├── data/
│   ├── raw/                        # Original Olist CSV datasets
│   └── processed/                  # SQL query outputs (CSV exports)
│
├── exports/                        # Final Python exports
│   ├── final_dataset.csv
│   └── customer_segments.csv
│
├── notebooks/
│   └── ecommerce_eda.ipynb         # Python EDA & statistical analysis
│
├── power bi/
│   └── dashboard.pbix              # Power BI dashboard file
│   └── dashboard_screenshot.jpg   # Power BI dashboard screenshot
│
├── sql/
│   ├── schema.sql                  # Database schema (CREATE TABLE statements)
│   └── analysis_queries.sql        # Business analysis queries
│
└── README.md
```

---

## 🗄️ Database Schema

The relational schema consists of **9 tables** built in PostgreSQL:

| Table | Description |
|---|---|
| `orders` | Order lifecycle and timestamps |
| `order_items` | Products per order, price, freight |
| `order_payments` | Payment method and value |
| `order_reviews` | Customer review scores and comments |
| `products` | Product metadata and dimensions |
| `customers` | Customer location data |
| `sellers` | Seller location data |
| `geolocation` | ZIP code coordinates |
| `product_category_translation` | Portuguese → English category names |

---

## 🔍 SQL Business Questions Answered

| # | Business Question | Output File |
|---|---|---|
| 1 | Which product categories generate the highest revenue? | `top_10_categories.csv` |
| 2 | Which states have the longest delivery times and highest late delivery rates? | `delivery_performance.csv` |
| 3 | Who are the top sellers by total revenue? | `top_sellers.csv` |
| 4 | What percentage of customers are one-time buyers? | `one_time_buyers.csv` |
| 5 | How does monthly revenue change over time? | `monthly_sales.csv` |
| 6 | Which payment methods are most popular? | `payment_analysis.csv` |
| 7 | Which customers generate the highest lifetime value? | `customer_ltv.csv` |
| 8 | How does customer retention change over time? | `cohort_analysis.csv` |

---

## 🐍 Python EDA & Analysis

**Notebook:** `notebooks/ecommerce_eda.ipynb`

### Libraries Used
```python
pandas, numpy, matplotlib, seaborn,
scipy, sklearn, statsmodels
```

### Analysis Steps

1. **Data Loading** — 8 CSV datasets loaded and inspected (shape, dtypes, nulls, duplicates)
2. **Datetime Conversion** — All timestamp columns converted for time-series analysis
3. **Dataset Merging** — All tables joined into a single master DataFrame
4. **Exploratory Data Analysis**
   - Revenue distribution by category
   - Order volume trends over time
   - Review score distribution
   - Payment method breakdown
5. **Delivery Performance Analysis** — Late delivery rates and average delivery days by state
6. **Statistical Testing** — T-tests and Pearson correlation (scipy)
7. **RFM Analysis** — Recency, Frequency, Monetary scoring per customer
8. **Customer Segmentation** — KMeans clustering (k=4) on StandardScaler-normalized RFM data
9. **Revenue Forecasting** — Exponential Smoothing (Holt-Winters) for monthly revenue prediction
10. **Export** — Final dataset and customer segments exported to CSV

---

## 📈 Power BI Dashboard

**File:** `power bi/dashboard.pbix`

The interactive dashboard covers the full period **September 2016 – August 2018** and includes:

- **KPI Cards** — Total Revenue, Orders, AVG Order Value, AVG Delivery Days, Late Delivery Rate, AVG Review Score
- **Top 10 Categories by Revenue** — Health & Beauty leads, followed by Watches & Gifts
- **Review Score Distribution** — 76.74% of reviews score 4–5 stars
- **Monthly Sales Trend** — Dual-axis chart showing orders and revenue over time
- **Late Delivery Rate by State** — AL, MA, PI among highest late delivery states
- **AVG Delivery Time by State** — RR, AP, AM have the longest average delivery times
- **Top 10 Sellers Table** — Ranked by total orders, majority based in São Paulo (SP)

**Filters available:** Date range slicer, Seller State, Product Category

---

## 🛠️ Tools & Technologies

| Tool | Purpose |
|---|---|
| PostgreSQL | Database creation, data storage, SQL analysis |
| Python 3.12 | EDA, statistical analysis, ML clustering, forecasting |
| Jupyter Notebook | Interactive Python environment |
| Power BI | Interactive dashboard and visualization |
| pandas / numpy | Data manipulation |
| matplotlib / seaborn | Data visualization |
| scikit-learn | KMeans clustering, StandardScaler |
| statsmodels | Exponential Smoothing (Holt-Winters) |
| scipy | T-test, Pearson correlation |

---

## 📁 Dataset

**Source:** [Olist Brazilian E-Commerce Public Dataset](https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce) — available on Kaggle.

The dataset contains real anonymized commercial data from Olist, a Brazilian e-commerce marketplace, covering orders from 2016 to 2018.

---

## 💡 Key Business Insights

- **Bed and bath_table** is the highest revenue-generating category
- **~97% of customers are one-time buyers**, indicating low retention
- **Credit card** is the dominant payment method
- Northern states (RR, AP, AM) experience significantly **longer delivery times**
- Revenue showed **strong growth through mid-2018**, with signs of slowing toward year-end
- Customer segmentation via **RFM + KMeans** identified 4 distinct customer groups for targeted marketing
