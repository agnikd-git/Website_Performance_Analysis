# Website Review & Performance Dashboard | PCN8

## 1. Project Overview

Tech news and blogging platforms perform best when they understand their consumers. Knowing who visits the website, what their browsing behaviour looks like, how engaged they are, and what encourages them to become registered users is essential for improving website performance and growing a sustainable consumer base.

This project explores these aspects through a fictional technology news and blogging company called **PCN8**.

The objective is to analyse six months of website activity, evaluate audience engagement, understand user demographics, and measure how effectively the website converts visitors into registered users and app downloads.

Using Pandas, SQL and Power BI, I developed an interactive dashboard to transform raw website activity into meaningful insights that can support better business and marketing decisions.

### Dashboard Preview

![PCN8 Website Performance Dashboard](Power%20Bi/Website_analytics_dashboard.png)

## 2. Business Problem

PCN8 wants to understand how its website performed over the past six months and identify opportunities to improve audience engagement and user acquisition.

The business is particularly interested in:

- How many unique users visited the website?
- Which countries contribute the most website traffic?
- How long do visitors spend browsing the website?
- How does website engagement vary across different days of the week?
- How many visitors sign up for an account?
- How many registered users download the mobile application?
- Which age groups contribute the most website traffic?
- How does website traffic and conversion activity change over time?

## 3. Tools & Technologies

| Tool | Purpose |
|---|---|
| Python (Pandas) | Data cleaning and validation |
| PostgreSQL | Data analysis and business queries |
| Power BI | Dashboard development and visualisation |
| DAX | Calculated measures and KPIs |
| Power Query | Data transformation |

## 4. Project Workflow

### 1. Python (Pandas) – Data Cleaning & Validation

[View Pandas Project Files](https://github.com/agnikd-git/Website_Performance_Analysis/tree/main/Pandas)

- Imported and explored the raw website activity dataset.
- Checked for missing values, duplicate records, and data inconsistencies.
- Standardised data types and column formats.
- Validated key fields and checked data quality.
- Prepared the cleaned dataset for SQL analysis.

### 2. PostgreSQL – Data Analysis

[View SQL Project Files](https://github.com/agnikd-git/Website_Performance_Analysis/tree/main/SQL)

- Imported the cleaned dataset into PostgreSQL.
- Created additional columns using SQL to support more detailed analysis.
- Used SQL queries, aggregations, filtering, and grouping to answer key business questions.
- Analysed website traffic, user engagement, geographical distribution, and demographics.
- Calculated important business metrics, including signup and app download conversion rates.
- Examined monthly trends and user conversion patterns.

### 3. Power BI – Data Visualisation & Dashboard Development

[View Power BI Project Files](https://github.com/agnikd-git/Website_Performance_Analysis/tree/main/Power%20Bi)

- Connected the analysed data to Power BI.
- Created DAX measures for key performance indicators.
- Designed an interactive dashboard with KPI cards and multiple visualisations.
- Developed geographical, demographic, engagement, and conversion analyses.
- Added interactive month and country filters to explore website performance across different segments.

## 5. Key Insights

Based on the dashboard analysis:

- The website attracted approximately **25,000 unique users** during the reporting period.
- Brazil represents the largest geographical contributor to website traffic.
- Visitors viewed an average of approximately **5.72 pages per visit**.
- Average visit duration was approximately **343 seconds**, indicating around 5.7 minutes of browsing time.
- Website traffic declined between January and April, followed by a noticeable recovery in May.
- Weekend engagement appears stronger than weekday engagement.
- The 26–35 and 36–50 age groups represent the largest audience segments.
- Approximately 3K users signed up, while around 1K users downloaded the application.

## 6. Conclusion

This project demonstrates how website activity data can be transformed into an interactive performance dashboard that provides a clearer understanding of website traffic, audience behaviour, and user conversion.

For PCN8, these insights can help identify its strongest audience segments, understand engagement patterns, and highlight opportunities to improve visitor-to-user conversion and overall website performance.

Through this project, I applied an end-to-end data analytics workflow, combining Python for data preparation, SQL for business analysis, and Power BI for data visualisation.
