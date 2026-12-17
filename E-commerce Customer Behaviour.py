# E-commerce Customer Behaviour & Purchase Analysis
# Tools: Python, Pandas, PostgreSQL

import pandas as pd
from pathlib import Path

# Project folders
project_folder = Path(__file__).resolve().parent.parent
dataset_folder = project_folder / "Dataset"
output_folder = project_folder / "Python" / "outputs"

output_folder.mkdir(parents=True, exist_ok=True)

# Load all nine exported PostgreSQL summary tables
files = {
    "monthly_sales": "monthly_sales.csv",
    "category_analysis": "category_analysis.csv",
    "regional_analysis": "regional_analysis.csv",
    "payment_method_analysis": "payment_method_analysis.csv",
    "customer_revenue": "customer_revenue.csv",
    "customer_rfm": "customer_rfm.csv",
    "cohort_retention": "cohort_retention.csv",
    "delay_satisfaction_analysis": "delay_satisfaction_analysis.csv",
    "complaint_analysis": "complaint_analysis.csv"
}

data = {}

for table, filename in files.items():
    file_path = dataset_folder / filename
    data[table] = pd.read_csv(file_path)
    print(f"{table}: {data[table].shape[0]} rows loaded")


# 1. Monthly and annual sales analysis

monthly = data["monthly_sales"]

total_revenue = monthly["total_sales"].sum()
total_orders = monthly["total_orders"].sum()

average_order_value = total_revenue / total_orders

print("\nOVERALL BUSINESS PERFORMANCE")
print("Total Revenue:", round(total_revenue, 2))
print("Total Orders:", total_orders)
print("Average Order Value:", round(average_order_value, 2))

annual_sales = monthly.groupby("year").agg(
    total_orders=("total_orders", "sum"),
    total_revenue=("total_sales", "sum")
).reset_index()

annual_sales["average_order_value"] = (
    annual_sales["total_revenue"] / annual_sales["total_orders"]
)

print("\nANNUAL SALES PERFORMANCE")
print(annual_sales)


# 2. Product category analysis

categories = data["category_analysis"]

top_categories = categories.sort_values(
    by="total_revenue",
    ascending=False
).head(10)

print("\nTOP 10 PRODUCT CATEGORIES")
print(top_categories[
    ["category_display", "total_revenue"]
])


# 3. Regional revenue analysis

regional = data["regional_analysis"].copy()

regional["revenue_including_freight"] = (
    regional["total_revenue"] + regional["total_freight"]
)

top_states = regional.sort_values(
    by="revenue_including_freight",
    ascending=False
).head(10)

print("\nTOP 10 STATES BY REVENUE")
print(top_states[
    ["customer_state", "total_orders",
     "revenue_including_freight"]
])


# 4. Customer purchasing behaviour

customers = data["customer_revenue"]

customer_summary = customers.groupby("customer_type").agg(
    total_customers=("customer_type", "count"),
    total_revenue=("total_spent", "sum"),
    average_spending=("total_spent", "mean")
).reset_index()

print("\nCUSTOMER BEHAVIOUR")
print(customer_summary)

total_customers = len(customers)

repeat_customers = (
    customers["customer_type"] == "Repeat Customer"
).sum()

repeat_rate = (repeat_customers / total_customers) * 100

print("Total Customers:", total_customers)
print("Repeat Customers:", repeat_customers)
print("Repeat Customer Rate:", round(repeat_rate, 2), "%")


# 5. RFM customer segmentation

rfm = data["customer_rfm"]

rfm_analysis = rfm.groupby("customer_segment").agg(
    customers=("customer_segment", "count"),
    average_recency=("recency_days", "mean"),
    average_frequency=("frequency", "mean"),
    average_monetary=("monetary", "mean")
).reset_index()

print("\nRFM CUSTOMER SEGMENTS")
print(rfm_analysis)


# 6. Cohort retention analysis

cohort = data["cohort_retention"].sort_values(
    by="cohort_month"
)

print("\nCOHORT RETENTION ANALYSIS")
print(cohort[["cohort_month", "month_1"]])

# month_1 values are stored as percentage points.
# Example: 0.7163 means 0.7163%, not 71.63%.


# 7. Payment method analysis

print("\nPAYMENT METHOD ANALYSIS")
print(data["payment_method_analysis"])


# 8. Delivery delay and satisfaction analysis

print("\nDELIVERY AND CUSTOMER SATISFACTION")
print(data["delay_satisfaction_analysis"])


# 9. Customer complaint analysis

print("\nCUSTOMER COMPLAINT ANALYSIS")
print(data["complaint_analysis"])


# 10. Export selected analysis results

annual_sales.to_csv(
    output_folder / "annual_sales_summary.csv",
    index=False
)

top_categories.to_csv(
    output_folder / "top_10_categories.csv",
    index=False
)

top_states.to_csv(
    output_folder / "top_10_states.csv",
    index=False
)

customer_summary.to_csv(
    output_folder / "customer_summary.csv",
    index=False
)

rfm_analysis.to_csv(
    output_folder / "rfm_analysis.csv",
    index=False
)

print("\nAnalysis completed successfully!")
print("Output files saved in the Python/outputs folder.")