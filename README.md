# Hotel Booking Analytics

### Hotel Booking Demand and Pricing Analysis using Python and SQL

## 1. Project Overview

This project analyses hotel booking data to understand the factors associated with hotel room pricing. The analysis uses Python for data analysis and regression modelling and SQL for database creation and business queries.

## 2. Business Problem

Hotels need to understand which factors influence the average daily room rate charged to customers.

## 3. Key Business Question

How do booking conditions, hotel characteristics and customer segments influence the Average Daily Rate (ADR)?

## 4. Dataset

**Dataset:** Hotel Booking Demand

**Source:** Kaggle – Hotel Booking Demand  
**Dataset link:** [Insert original dataset link]  
**Licence:** [Enter the dataset licence]

**Dependent variable:** ADR (Average Daily Rate)

## 5. Tools and Technologies

- Python
- Pandas and NumPy
- Matplotlib and Seaborn
- Statsmodels
- SQLite
- SQL
- Jupyter Notebook / Google Colab

## 6. Analysis Performed

### Python Analysis
- Descriptive Statistics
- Exploratory Data Analysis (EDA)
- Missing Value Analysis
- Duplicate Detection
- Outlier Detection using IQR
- Data Visualisation
- Multiple Linear Regression without Interaction
- Multiple Linear Regression with Interaction
- Model Comparison
## 7. Regression Model Comparison

Two multiple linear regression models were developed.

| Metric | Without Interaction | With Interaction |
|---|---:|---:|
| R-squared | 0.3316 | 0.3347 |
| Adjusted R-squared | 0.3313 | 0.3345 |
| AIC | 913363.86 | 912949.33 |
| RMSE | 44.9771 | 44.8701 |
| MAE | 30.2810 | 30.1143 |

The interaction model performed slightly better across the reported evaluation metrics.

## 8. Analysis Outputs

The outputs folder contains:
- ADR distribution histogram
- ADR by hotel type
- ADR by market segment
- Lead time versus ADR scatter plot
- Correlation heatmap
- Regression residual plot
- Regression model comparison results
- SQL query register

### SQL Analysis
- Database and Table Creation
- Primary Keys and Foreign Keys
- Data Filtering and Sorting
- Aggregate Functions
- GROUP BY and HAVING
- INNER JOIN and LEFT JOIN
- Business-related SQL Queries

## 9. Main Findings

[Add your findings after reviewing your actual Python regression and SQL outputs. Write these in your own words.]

## 10. Business Recommendations

[Add your three or more recommendations based on your analysis.]

## 11. Repository Structure

```text
Hotel-Booking-Analytics/
│
├── data/
├── notebooks/
├── sql/
├── outputs/
└── README.md
```

## 12. How to Run

1. Download or clone this repository.
2. Open the Python notebooks using Google Colab or Jupyter Notebook.
3. Upload the cleaned dataset.
4. Run the notebook cells sequentially.
5. Use SQLite to execute the SQL queries.

## 13. Project Links
**GitHub Repository:** 
https://github.com/Saatvik1905/Hotel-Booking-Analytics

**Kaggle Notebook:** 
https://www.kaggle.com/code/satviktickoo19/hotel-booking-demand-and-pricing-analysis?scriptVersionId=377739052