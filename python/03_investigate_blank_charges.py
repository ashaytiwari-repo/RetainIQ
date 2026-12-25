
import pandas as pd

df = pd.read_csv("Dataset\Raw\WA_Fn-UseC_-Telco-Customer-Churn.csv")

# Identify blank TotalCharges
blank_mask = df["TotalCharges"].astype(str).str.strip().eq("")

blank_records = df[blank_mask]

print("Number of blank TotalCharges:", len(blank_records))

print("\nRecords with blank TotalCharges:")
print(
    blank_records[
        ["customerID", "tenure", "MonthlyCharges", "TotalCharges", "Churn"]
    ].to_string(index=False)
)

print("\nTenure distribution of these customers:")
print(blank_records["tenure"].value_counts(dropna=False))

print("\nMonthlyCharges summary:")
print(blank_records["MonthlyCharges"].describe())
