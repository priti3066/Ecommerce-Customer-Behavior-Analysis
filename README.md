# E-commerce Customer Behaviour & Purchase Analysis

## Project Overview

This project analyses e-commerce sales performance, customer purchasing behaviour, product categories, regional revenue, customer retention and delivery satisfaction using the Brazilian E-Commerce Public Dataset by Olist.

The objective is to transform raw business data into meaningful insights that can help businesses understand customer behaviour, monitor sales performance and identify opportunities for improving customer retention.

**Project Period:** 2016–2018  
**Dataset:** Brazilian E-Commerce Public Dataset (Olist)

## Tools & Technologies

- **Python:** Data analysis and data processing using Pandas.
- **PostgreSQL:** Data querying, aggregation and business analysis.
- **Power BI:** Interactive dashboards and data visualization.
- **Excel:** Initial data inspection.

## Project Objectives

- Analyse overall sales and revenue performance.
- Identify top-performing product categories.
- Compare revenue across Brazilian states.
- Understand one-time and repeat customer behaviour.
- Perform RFM customer segmentation.
- Analyse customer cohort retention.
- Evaluate payment methods and customer complaints.
- Understand the relationship between delivery delays and customer satisfaction.

## Key Performance Indicators (KPIs)

| KPI | Result |
|---|---:|
| Total Revenue | R$15,419,773.75 |
| Total Orders | 96,478 |
| Average Order Value | R$159.83 |
| Total Customers | 93,358 |
| Repeat Customers | 2,801 |
| Repeat Customer Rate | 3.00% |
| Total Product Categories | 74 |
| Total Brazilian States | 27 |
| Average Customer Spending | R$165.17 |

## Power BI Dashboards

### 1. E-Commerce Business Performance

Analyses overall business performance through:
- Total revenue, total orders and average order value.
- Monthly revenue trends.
- Annual revenue performance.
- Revenue distribution by Brazilian state.
- Monthly order volume.

### 2. Product & Sales Performance

Focuses on product and regional performance:
- Top 10 product categories by revenue.
- Category contribution to total product revenue.
- Revenue by state.
- Average order value by state.
- Product and freight performance.

### 3. Customer Behaviour & Retention

Explores customer purchasing patterns and retention:
- One-time vs repeat customer distribution.
- Revenue by customer type.
- RFM customer segmentation.
- Cohort retention analysis.
- Customer spending behaviour.

## Key Business Insights

1. **Customer Retention:** Repeat customers represent approximately 3% of the total customer base, indicating an opportunity to improve customer retention.

2. **Customer Spending:** Repeat customers generate higher average spending per customer than one-time customers.

3. **Product Performance:** Health & Beauty is the highest-revenue product category in the category analysis.

4. **Revenue Performance:** The project generated approximately R$15.42 million in total revenue, including freight.

5. **Customer Segmentation:** RFM analysis identifies six customer segments, including Champions, Loyal Customers, Recent Customers, Potential Customers, At Risk and Hibernating / Lost.

6. **Delivery Satisfaction:** Reviews associated with delayed deliveries generally have lower average scores than reviews for on-time or early deliveries.

## SQL Analysis

PostgreSQL was used to perform:
- Monthly and annual sales analysis.
- Product category analysis.
- Regional revenue analysis.
- Customer purchasing behaviour analysis.
- Repeat customer analysis.
- RFM segmentation.
- Cohort retention analysis.
- Payment method analysis.
- Delivery satisfaction analysis.
- Customer complaint analysis.

SQL queries are available in the `SQL` folder.

## Python Analysis

Python and Pandas were used to:
- Load and inspect exported analysis datasets.
- Calculate business KPIs.
- Analyse annual sales performance.
- Identify top product categories and states.
- Compare customer types.
- Summarize RFM customer segments.
- Review cohort retention.
- Export selected analytical summaries.

Python scripts are available in the `Python` folder.

## Project Structure

```text
Ecommerce-Customer-Behaviour-Analysis/
│
├── Dashboard/
│   ├── Dashboard screenshots
│   └── Power BI project file (.pbix)
│
├── SQL/
│   └── ecommerce_analysis.sql
│
├── Python/
│   ├── ecommerce_customer_analysis.py
│   └── outputs/
│
├── Dataset/
│   └── Exported analysis CSV files
│
├── Documentation/
│   └── Project documentation
│
└── README.md
```

## Important Methodology Notes

- Total revenue includes product value and freight.
- Freight is not profit.
- Regional product revenue and freight are analysed separately before calculating combined revenue.
- Repeat customer rate is calculated using the total customer base.
- Cohort retention values are stored as percentage points in the source table. For example, 0.7163 represents 0.7163%, not 71.63%.
- The unusually high 100.00 value for the December 2016 cohort's Month 1 retention is retained as observed in the source data and should be treated as a data-quality observation.
- Delivery delay and review score show an association; this analysis does not establish causation.

## Conclusion

This project demonstrates an end-to-end data analytics workflow using Python, PostgreSQL and Power BI.

It transforms e-commerce data into business insights through SQL analysis, Python-based processing and interactive dashboards, with a focus on sales performance, customer behaviour, product performance and retention opportunities.

---

**Project Category:** Data Analytics  
**Author:** Priti Pandey  
**GitHub:** [priti3066](https://github.com/priti3066)

<img width="1425" height="848" alt="Screenshot 2026-12-17 155226" src="https://github.com/user-attachments/assets/cc445770-63ce-4100-bff9-6836174fe3f6" />
<img width="1428" height="852" alt="Screenshot 2026-12-17 155306" src="https://github.com/user-attachments/assets/cc85341e-357d-48f4-ac50-a2ed4a9e97bb" />
<img width="1428" height="847" alt="Screenshot 2026-12-17 155328" src="https://github.com/user-attachments/assets/d8807c53-8414-43c4-be26-2c4ddc11d575" />


