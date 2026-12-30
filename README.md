# Machine Failure Predictive Maintenance

**An end-to-end predictive maintenance analytics project using Python, SQL, Machine Learning, DAX and Power BI.**

## 1. Project Overview

Unexpected machine failures can lead to production downtime, increased maintenance costs and operational inefficiencies.

This project analyses the AI4I 2020 Predictive Maintenance Dataset to understand machine failure patterns, investigate the relationship between operational parameters and failures, identify potential data quality issues and evaluate machine learning models for failure prediction.

The project combines Python-based data analysis and machine learning, SQL-based investigation, and interactive Power BI dashboards to derive meaningful insights from industrial machine data.

## 2. Project Objectives

- Explore and understand industrial machine operational data.
- Identify patterns and factors associated with machine failures.
- Analyse failure modes and machine performance using SQL.
- Investigate potential data quality inconsistencies.
- Perform feature engineering and develop machine learning classification models.
- Compare model performance using appropriate evaluation metrics.
- Develop an interactive Power BI dashboard to communicate insights effectively.

## 3. Dataset Description

**Dataset:** AI4I 2020 Predictive Maintenance Dataset

**Source:** [UCI Machine Learning Repository](https://archive.ics.uci.edu/dataset/601/ai4i+2020+predictive+maintenance+dataset)

**Dataset Overview:**

- Total records: 10,000
- Total features: 14
- Machine failures: 339
- Non-failure records: 9,661
- Overall failure rate: 3.39%

The dataset contains operational measurements and machine failure indicators, including:

- Air temperature
- Process temperature
- Rotational speed
- Torque
- Tool wear
- Machine type
- Machine failure
- Failure mode indicators (TWF, HDF, PWF, OSF and RNF)

## 4. Tools and Technologies

| Tool | Purpose |
|---|---|
| Python | Data cleaning, exploration and feature engineering |
| Pandas & NumPy | Data manipulation and analysis |
| Matplotlib & Seaborn | Data visualisation |
| Scikit-learn | Machine learning and model evaluation |
| SQL (MySQL) | Data exploration and analytical queries |
| Power BI | Interactive dashboard development and visualisation |
| DAX | Calculated columns, measures, calculated tables and analytical calculations |

## 5. Project Workflow

### 5.1 Python – Data Analysis and Machine Learning

- Performed initial data exploration and statistical analysis.
- Examined missing values, duplicate records and outliers.
- Analysed operational parameters and their relationship with machine failures.
- Performed feature engineering to create additional analytical features.
- Addressed class imbalance using class weighting and SMOTE.
- Built and evaluated Logistic Regression, Decision Tree and Random Forest models.
- Compared model performance using accuracy, precision, recall and F1-score.

### 5.2 SQL – Data Exploration and Analysis

Used MySQL to perform structured analysis and investigate machine failure patterns.

**Key areas investigated:**

- Machine failure distribution across machine types.
- Failure mode counts and combinations.
- Relationship between tool wear and machine failure.
- Operational characteristics of failed machines.
- Records with machine failure but no corresponding failure-mode indicator.
- Inconsistencies in the Random Failure (RNF) indicator.

**Data Quality Findings:**

- 18 records had RNF = 1 while Machine failure = 0.
- 9 records had Machine failure = 1 while all five failure-mode indicators were 0.
- A total of 27 potential data quality inconsistencies were identified.

### 5.3 Power BI – Interactive Dashboard Development

Developed a three-page interactive dashboard to analyse machine failure patterns, operational performance, data quality and machine learning model results.

**Data Modelling and DAX Implementation**

- Created calculated columns to categorise machine failure status.
- Developed DAX measures to calculate key performance indicators, failure counts, failure rates and data quality inconsistencies.
- Created calculated tables to support analytical comparisons and dashboard visualisations.
- Used DAX expressions to derive insights and support dynamic reporting.

**Page 1 – Machine Failure Overview**

- Overall machine failure distribution.
- Machine type distribution.
- Failure rate by machine type.
- Failure rate by tool wear quartile.
- Failure mode contribution.

**Page 2 – Operational & Maintenance Analysis**

- Average tool wear by failure status.
- Average torque by failure status.
- Average rotational speed by failure status.
- Operating temperature comparisons.
- Torque versus tool wear analysis.

**Page 3 – Failure Patterns & Model Performance**

- Failure mode counts by machine type.
- Data quality inconsistencies.
- F1-score comparison across model experiments.
- Model accuracy comparison.

## 6. Power BI Dashboard Preview

The following screenshots provide an overview of the three dashboard pages developed for this project.

### Page 1 – Machine Failure Overview

![Machine Failure Overview](PowerBI/Page%201%28Machine%20Failure%29.png)

### Page 2 – Operational & Maintenance Analysis

![Operational and Maintenance Analysis](PowerBI/Page%202%28Machine%20Failure%29.png)

### Page 3 – Failure Patterns & Model Performance

![Failure Patterns and Model Performance](PowerBI/Page%203%28Machine%20Failure%29.png)

## 7. Machine Learning Model Performance

Seven model configurations were evaluated to compare their predictive performance.

| Model | Experiment | Accuracy | Precision | Recall | F1-score |
|---|---|---:|---:|---:|---:|
| Logistic Regression | Original | 96.85% | 59.26% | 23.53% | 33.68% |
| Logistic Regression | Weighted | 87.60% | 20.20% | 89.71% | 32.97% |
| Logistic Regression | SMOTE | 88.30% | 21.18% | 89.71% | 34.27% |
| Decision Tree | Original | 98.25% | 92.31% | 52.94% | 67.29% |
| Decision Tree | SMOTE | 92.10% | 29.17% | 92.65% | 44.37% |
| Random Forest | Original | 99.00% | 91.38% | 77.94% | 84.13% |
| Random Forest | SMOTE | 97.05% | 54.37% | 82.35% | 65.50% |

**Key Observation:**

Random Forest (Original) achieved the highest F1-score of 84.13% and accuracy of 99.00% among the evaluated experiments.

Random Forest with SMOTE achieved a higher recall of 82.35%, highlighting the trade-off between identifying machine failures and reducing false positives.

Since machine failures represent only 3.39% of the dataset, accuracy alone is not sufficient to evaluate model performance. Precision, recall and F1-score provide additional insight into the models' ability to identify failure cases.

## 8. Key Analytical Findings

- The overall machine failure rate was 3.39%.
- Machine type L recorded the highest failure rate among the three machine types.
- The highest tool wear quartile showed the highest failure rate across all machine types.
- Torque and tool wear were important operational parameters to investigate when analysing machine failures.
- SQL analysis identified 27 potential data quality inconsistencies.
- Random Forest (Original) achieved the highest F1-score among the evaluated model configurations.

## 9. Repository Structure

```text
Machine-Failure-Predictive-Maintenance/
│
├── data/
│   └── DATASET.csv
│
├── notebook/
│   └── Python_Machine_Failure_Analysis.ipynb
│
├── sql/
│   └── SQL_MACHINE_FAILURE_ANALYSIS.sql
│
├── PowerBI/
│   ├── POWER BI MACHINE FAILURE DASHBOARD.pbix
│   ├── Page 1(Machine Failure).png
│   ├── Page 2(Machine Failure).png
│   └── Page 3(Machine Failure).png
│
└── README.md
```

## 10. Conclusion

This project demonstrates an end-to-end analytical approach to predictive maintenance by combining data exploration, SQL-based investigation, machine learning and business intelligence.

It highlights how operational data can be used to understand equipment failure patterns, investigate data quality issues, compare predictive models and communicate actionable insights through interactive dashboards.

Through this project, practical experience was gained in data analysis, feature engineering, SQL querying, machine learning, DAX calculations, data modelling and dashboard development.

---

**Technologies:** Python | SQL | MySQL | Machine Learning | DAX | Power BI | Data Analytics
