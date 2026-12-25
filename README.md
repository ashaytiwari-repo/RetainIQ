# 📊 RetainIQ
### Customer Churn & Retention Analytics

**Turning Customer Data into Actionable Retention Strategies**

<p align="center">
  <img src="https://img.shields.io/badge/SQL-MySQL-blue?style=for-the-badge&logo=mysql&logoColor=white" />
  <img src="https://img.shields.io/badge/Python-EDA-yellow?style=for-the-badge&logo=python&logoColor=white" />
  <img src="https://img.shields.io/badge/Power%20BI-Dashboard-F2C811?style=for-the-badge&logo=powerbi&logoColor=black" />
  <img src="https://img.shields.io/badge/Status-Completed-success?style=for-the-badge" />
</p>

---

## 🚀 Project Overview

**RetainIQ** is an end-to-end customer churn analytics project designed to help a telecommunications business understand customer attrition, identify high-risk customer segments, and evaluate the monthly charge exposure associated with churn.

Using **MySQL, Python, and Power BI**, this project transforms raw customer data into meaningful business insights through data cleaning, SQL analysis, exploratory data analysis, interactive dashboards, and strategic recommendations.

The goal is not just to understand *how many customers are leaving*, but also to investigate **who is leaving, what patterns are associated with churn, and where retention efforts should be prioritized.**

---

## 🎯 Business Problem

Customer churn is a major challenge for subscription-based businesses. Losing customers affects recurring revenue, customer lifetime value, and long-term business growth.

The business needs answers to the following questions:

- What is the overall customer churn rate?
- Which contract types have the highest customer attrition?
- Are newer customers more likely to churn?
- How do payment methods and internet services relate to churn?
- Which customer segments have higher churn rates?
- How much monthly charge value is associated with churned customers?
- Where should the business focus its retention efforts?

**RetainIQ addresses these questions through structured data analysis and interactive business intelligence reporting.**

---

## 📌 Project at a Glance

| Project Attribute | Details |
|---|---|
| Project Name | RetainIQ |
| Domain | Telecom / Customer Analytics |
| Project Type | End-to-End Data Analytics |
| Dataset | IBM Telco Customer Churn |
| Records Analysed | 7,043 |
| Original Features | 21 |
| Database | MySQL |
| Programming | Python |
| Visualization | Power BI |
| Analysis | SQL, EDA, DAX |
| Objective | Customer Churn & Retention Analysis |

---

## 🛠️ Tech Stack

| Technology | Application |
|---|---|
| MySQL | Data querying, aggregations, segmentation and business analysis |
| Python | Data cleaning and exploratory data analysis |
| Pandas & NumPy | Data manipulation and preprocessing |
| Matplotlib & Seaborn | Exploratory data visualization |
| Power BI | Interactive business dashboards |
| DAX | KPI calculations and analytical measures |
| Git & GitHub | Version control and documentation |

---

## 📂 Dataset Description

**Source:** IBM Telco Customer Churn Dataset

The dataset contains customer-level information for a telecommunications company, including demographics, subscribed services, account details, tenure, and billing information.

| Feature Category | Important Attributes |
|---|---|
| Demographics | Gender, SeniorCitizen, Partner, Dependents |
| Account Details | Tenure, Contract, PaymentMethod |
| Internet Services | InternetService, OnlineSecurity, TechSupport |
| Financial Information | MonthlyCharges, TotalCharges |
| Target Variable | Churn |

**Dataset Statistics**

- Total Records: 7,043
- Unique Customers: 7,043
- Duplicate Customer IDs: 0
- Missing/blank TotalCharges values: 11 (handled during cleaning)
- Target Variable: Churn (Yes/No)

---

## 🔄 End-to-End Project Workflow

```text
          RAW CUSTOMER DATA
                  |
                  ▼
        DATA UNDERSTANDING
                  |
                  ▼
          DATA CLEANING
        Python / Pandas
                  |
                  ▼
          MYSQL DATABASE
                  |
                  ▼
           SQL ANALYSIS
      ┌───────────┼───────────┐
      ▼           ▼           ▼
     KPIs     Segmentation  Advanced SQL
      └───────────┼───────────┘
                  |
                  ▼
          PYTHON EDA
       Patterns & Visuals
                  |
                  ▼
         POWER BI REPORT
       Interactive Dashboard
                  |
                  ▼
       BUSINESS INSIGHTS
                  |
                  ▼
       RETENTION STRATEGIES
```

### Project Phases

| Phase | Work Completed |
|---|---|
| 01 | Business Understanding & KPI Definition |
| 02 | Data Profiling, Cleaning & Validation |
| 03 | MySQL Database Setup |
| 04 | SQL Business Analysis |
| 05 | Advanced SQL Analysis |
| 06 | Python Exploratory Data Analysis |
| 07 | Power BI Dashboard Development |
| 08 | Business Insights & Recommendations |

---

## 📈 Key Business KPIs

The following KPIs were calculated using the cleaned customer dataset.

| KPI | Result |
|---|---:|
| 👥 Total Customers | 7,043 |
| 🔴 Churned Customers | 1,869 |
| 🟢 Retained Customers | 5,174 |
| 📉 Churn Rate | 26.54% |
| 📈 Retention Rate | 73.46% |
| ⏳ Average Tenure | 32.37 Months |
| 💳 Average Monthly Charges | 64.76 |
| ⚠️ Revenue at Risk | 139,130.85 |

> **Revenue at Risk:** The sum of monthly charges associated with customers marked as churned. It represents monthly charge exposure, not confirmed future revenue loss.

---

## 🔍 Key Analytical Findings

### 1. Contract Type Analysis

| Contract | Churn Rate |
|---|---:|
| Month-to-month | 42.71% |
| One year | 11.27% |
| Two year | 2.83% |

**Insight:** Month-to-month customers demonstrate substantially higher churn than customers on longer-term contracts.

### 2. Tenure Analysis

| Customer Tenure | Churn Rate |
|---|---:|
| 0–12 Months | 47.44% |
| 13–24 Months | 28.71% |
| 25–48 Months | 20.39% |
| 49–72 Months | 9.51% |

**Insight:** Early-tenure customers represent a significant retention opportunity, with churn rates declining across longer tenure groups.

### 3. Payment Method Analysis

| Payment Method | Churn Rate |
|---|---:|
| Electronic Check | 45.29% |
| Mailed Check | 19.11% |
| Bank Transfer (Automatic) | 16.71% |
| Credit Card (Automatic) | 15.24% |

**Insight:** Electronic check customers show the highest observed churn rate.

### 4. Internet Service Analysis

| Internet Service | Churn Rate |
|---|---:|
| Fiber Optic | 41.89% |
| DSL | 18.96% |
| No Internet Service | 7.40% |

**Insight:** Fiber optic customers exhibit higher churn, making this segment worth investigating for pricing, service quality, and customer experience issues.

### 5. Customer Support Analysis

| Tech Support | Churn Rate |
|---|---:|
| No | 41.64% |
| Yes | 15.17% |
| No Internet Service | 7.40% |

**Insight:** Customers without technical support have a considerably higher observed churn rate.

---

## 📊 Power BI Dashboard

The interactive Power BI report is organized into three analytical pages.

### 01. Executive Overview

A high-level view of customer health and overall churn performance.

**Key Components**
- Total Customers
- Churn Rate
- Retained Customers
- Revenue at Risk
- Customer Churn Distribution
- Churn Rate by Contract
- Churn Rate by Payment Method
- Churn Rate by Internet Service
- Tenure-based Churn Analysis

**Dashboard Preview**

_Add your Page 1 screenshot here._

```md
<img width="1377" height="762" alt="page1" src="https://github.com/user-attachments/assets/28c177b3-f465-48ea-bb4d-78ffc41a3e76" />

```

### 02. Customer Churn Analysis

A deeper investigation into customer characteristics associated with churn.

**Key Components**
- Churn Rate by Tenure Group
- Churn Rate by Senior Citizen
- Churn Rate by Partner
- Churn Rate by Dependents
- Churn Rate by Tech Support
- Churn Rate by Online Security

**Dashboard Preview**

_Add your Page 2 screenshot here._

```md
<img width="1372" height="770" alt="page2" src="https://github.com/user-attachments/assets/4474c56c-9436-43a5-ba89-034ad7a84531" />

```

### 03. Revenue at Risk & Financial Analysis

Evaluates the monthly charge exposure associated with churned customers.

**Key Components**
- Total Monthly Charges
- Revenue at Risk
- Average Monthly Charges
- Average Monthly Charges of Churned Customers
- Revenue at Risk by Tenure Group
- Revenue at Risk by Contract
- Revenue at Risk by Internet Service
- Revenue at Risk by Payment Method
- Monthly Charge Distribution

**Dashboard Preview**

_Add your Page 3 screenshot here._

```md
<img width="1362" height="767" alt="page3" src="https://github.com/user-attachments/assets/bdd86906-c5d0-4597-b0b4-4ccdb3bd71e6" />

```

---

## 💡 Business Recommendations

Based on the observed customer churn patterns, the following retention strategies are worth exploring:

| Observation | Recommended Action |
|---|---|
| High churn among month-to-month customers | Introduce targeted long-term contract incentives |
| High churn during the first 12 months | Strengthen onboarding and early customer engagement |
| High churn among electronic check users | Investigate payment experience and billing friction |
| High churn among fiber optic users | Review service quality, pricing, and customer complaints |
| High churn among customers without Tech Support | Evaluate proactive technical assistance programs |

**Business Priority:** Focus on early-tenure and month-to-month customers while investigating high-churn service and payment segments.

---

## 🧠 SQL Concepts Applied

The project includes both foundational and advanced SQL analysis.

- Database and table creation
- Data validation and quality checks
- SELECT, WHERE, ORDER BY
- Aggregate functions
- GROUP BY and HAVING
- CASE WHEN statements
- Subqueries
- Common Table Expressions (CTEs)
- Window Functions
- RANK()
- ROW_NUMBER()
- LAG()
- Conditional aggregation
- Customer segmentation
- KPI calculations

---

## 🐍 Python EDA

Python was used for data preparation, statistical exploration, and visualization.

**Analysis Performed**

- Data profiling and descriptive statistics
- Missing value investigation
- Duplicate validation
- Churn distribution analysis
- Contract-wise churn analysis
- Tenure-based segmentation
- Payment method analysis
- Internet service analysis
- Monthly charge distribution
- Correlation heatmap
- Exporting analysis-ready datasets for Power BI

---


## ⚙️ How to Run the Project

### 1. Clone the Repository

```bash
git clone https://github.com/ashaytiwari-repo/RetainIQ.git
cd RetainIQ
```

### 2. Install Dependencies

```bash
pip install pandas numpy matplotlib seaborn jupyter
```

### 3. Run Data Cleaning

```bash
python Python/04_data_cleaning.py
```

### 4. Execute SQL Scripts

- Create the MySQL database.
- Import the cleaned dataset into the `telco_customers` table.
- Execute the SQL scripts in numerical order.

### 5. Run Python EDA

```bash
jupyter notebook Python/05_retention_eda.ipynb
```

### 6. Open Power BI

Open `PowerBI/powerbi.pbix` in Power BI Desktop.

---

## ⚠️ Limitations & Assumptions

- The dataset is a historical customer-level snapshot, not monthly event-level data.
- Actual churn dates and monthly churn trends cannot be calculated.
- Revenue at Risk represents the monthly charges associated with churned customers, not verified future revenue loss.
- The dataset does not specify a currency; therefore, financial values are presented without a currency symbol.
- Observed relationships do not establish causation.
- Customer segments across different dimensions may overlap.

---

## 🔮 Future Enhancements

- Customer churn prediction using Machine Learning.
- Customer-level churn probability scoring.
- Model explainability using SHAP.
- Customer Lifetime Value (CLV) analysis.
- Retention campaign prioritization.
- Time-based churn analysis using longitudinal customer data.

---

## 👨‍💻 Author

**Ashay Tiwari**

B.Tech — Computer Science & Engineering  
Indian Institute of Information Technology, Nagpur

**Interests:** Data Analytics | Business Intelligence | Product Analytics | AI/ML

---

<p align="center">
  <b>RetainIQ — From Customer Data to Retention Decisions.</b>
</p>
