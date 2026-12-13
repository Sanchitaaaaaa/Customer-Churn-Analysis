# Customer Churn Analysis

## Project Overview

An end-to-end Customer Churn Analysis project designed to identify customer churn patterns, understand the factors associated with customer attrition, and generate actionable business recommendations.

The project uses Python, MySQL, Power BI, and Apache PySpark to perform data cleaning, exploratory data analysis, SQL-based analysis, visualization, and distributed data processing.

## Technology Stack

- **Python:** Data cleaning and exploratory data analysis
- **MySQL:** Data storage and business analysis using SQL
- **Power BI:** Interactive dashboard and data visualization
- **Apache PySpark:** Large-scale data processing and churn analysis
- **Git & GitHub:** Version control and project management

## Project Structure

```text
Customer Churn Analysis/
│
├── data/
├── notebooks/
├── powerbi/
├── pyspark/
│   └── churn_pipeline.py
├── reports/
│   ├── pyspark_results/
│   │   ├── churn_by_contract.csv
│   │   ├── churn_by_internet.csv
│   │   ├── churn_by_payment.csv
│   │   └── churn_by_tenure.csv
│   └── Customer_Churn_Analysis.pbix
├── sql/
│   └── all_churn_scripts.sql
├── .gitignore
└── README.md
```

## Key Business Metrics

| Metric | Value |
|---|---:|
| Total Customers | 7,043 |
| Churned Customers | 1,869 |
| Retained Customers | 5,174 |
| Overall Churn Rate | 26.54% |

## Key Findings

### 1. Contract Analysis
- Month-to-month customers have a churn rate of 42.71%.
- One-year contract customers have a churn rate of 11.27%.
- Two-year contract customers have a churn rate of 2.83%.

### 2. Internet Service Analysis
- Fiber optic customers have a churn rate of 41.89%.
- DSL customers have a churn rate of 18.96%.
- Customers without internet service have a churn rate of 7.40%.

### 3. Payment Method Analysis
- Electronic check customers have the highest churn rate at 45.29%.
- Automatic payment methods show lower churn rates.

### 4. Tenure Analysis
- Customers with 0–12 months of tenure have the highest churn rate at 47.44%.
- Customers with 49–72 months of tenure have the lowest churn rate at 9.51%.

## Business Recommendations

1. Introduce targeted retention campaigns for new customers.
2. Encourage customers to consider long-term contracts.
3. Investigate customer experience and pricing concerns among fiber optic customers.
4. Promote automatic payment options.
5. Monitor early customer engagement to identify potential churn risks.

## PySpark Analysis

Apache PySpark is used to process customer data and generate aggregated churn reports.

The pipeline generates four CSV reports:

- Churn by contract
- Churn by internet service
- Churn by payment method
- Churn by tenure group

These reports are stored in `reports/pyspark_results/`.

## How to Run

1. Clone the repository:

```bash
git clone https://github.com/Sanchitaaaaaa/Customer-Churn-Analysis.git
```

2. Navigate to the project directory.

3. Set up the Python virtual environment and install the required dependencies.

4. Run the PySpark pipeline:

```bash
python pyspark/churn_pipeline.py
```

5. Open the Power BI report:

`reports/Customer_Churn_Analysis.pbix`

## Project Objective

The objective is to transform customer data into meaningful business insights, identify high-risk customer segments, and support data-driven customer retention strategies.

---

**Project:** Customer Churn Analysis  
**Author:** Sanchita  
**Tools:** Python | MySQL | Power BI | Apache PySpark