
import pandas as pd

df = pd.read_csv("Dataset\Raw\WA_Fn-UseC_-Telco-Customer-Churn.csv")

print("========== DATA QUALITY ASSESSMENT ==========")

# 1. Missing values
print("\n1. MISSING VALUES")
print(df.isnull().sum())

# 2. Blank strings
print("\n2. BLANK VALUES")
print(
    df.select_dtypes(include="object")
      .apply(lambda col: col.astype(str).str.strip().eq("").sum())
)

# 3. Duplicate records
print("\n3. DUPLICATE ROWS")
print(df.duplicated().sum())

# 4. Duplicate customer IDs
print("\n4. DUPLICATE CUSTOMER IDs")
print(df["customerID"].duplicated().sum())

# 5. Unique categorical values
print("\n5. CATEGORICAL VALUE CHECK")

categorical_cols = df.select_dtypes(include="object").columns

for col in categorical_cols:
    print(f"\n{col}:")
    print(df[col].value_counts(dropna=False))

# 6. Numerical ranges
print("\n6. NUMERICAL COLUMN SUMMARY")
print(df.describe())

# 7. TotalCharges conversion check
total_charges = pd.to_numeric(
    df["TotalCharges"].astype(str).str.strip(),
    errors="coerce"
)

print("\n7. TOTAL CHARGES VALIDATION")
print("Invalid or blank values:", total_charges.isna().sum())
print("Negative values:", (total_charges.dropna() < 0).sum())

# 8. Tenure validation
print("\n8. TENURE VALIDATION")
print("Negative tenure:", (df["tenure"] < 0).sum())
print("Tenure above 100 months:", (df["tenure"] > 100).sum())

# 9. Churn validation
print("\n9. CHURN VALIDATION")
print(df["Churn"].value_counts(dropna=False))

print("\n========== ASSESSMENT COMPLETED ==========")
