
import pandas as pd
import os

# Load raw dataset
file_path = "Dataset\Raw\WA_Fn-UseC_-Telco-Customer-Churn.csv"

df = pd.read_csv(file_path)

print("\n========== DATASET OVERVIEW ==========")

# 1. Dataset dimensions
print("Rows and Columns:", df.shape)

# 2. Column names
print("\nColumn Names:")
print(df.columns.tolist())

# 3. Data types
print("\nData Types:")
print(df.dtypes)

# 4. First five records
print("\nFirst 5 Records:")
print(df.head())

# 5. Missing values
print("\nMissing Values:")
print(df.isnull().sum())

# 6. Duplicate records
print("\nDuplicate Rows:", df.duplicated().sum())

# 7. Unique customer IDs
print("\nUnique Customers:", df["customerID"].nunique())

# 8. Churn distribution
print("\nChurn Distribution:")
print(df["Churn"].value_counts(dropna=False))

# 9. Numerical summary
print("\nNumerical Summary:")
print(df.describe())

# 10. Check blank TotalCharges
print(
    "\nBlank TotalCharges:",
    df["TotalCharges"].astype(str).str.strip().eq("").sum()
)

print("\n========== PROFILING COMPLETED ==========")
