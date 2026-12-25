
import pandas as pd
from pathlib import Path

# Automatically locate project folders
project_dir = Path(__file__).resolve().parent.parent

raw_path = project_dir / "Dataset" / "Raw" / "WA_Fn-UseC_-Telco-Customer-Churn.csv"
output_dir = project_dir / "Dataset" / "Processed"
output_path = output_dir / "Telco-Customer-Churn-Cleaned.csv"

output_dir.mkdir(parents=True, exist_ok=True)

# Load raw dataset
df = pd.read_csv(raw_path)

print("Original dataset shape:", df.shape)

# 1. Remove leading/trailing whitespace from text columns
for col in df.select_dtypes(include=["str", "object"]).columns:
    df[col] = df[col].str.strip()

# 2. Handle blank TotalCharges
blank_count = df["TotalCharges"].eq("").sum()

print("Blank TotalCharges before cleaning:", blank_count)

# These 11 records were verified to have tenure = 0
if not (df.loc[df["TotalCharges"].eq(""), "tenure"] == 0).all():
    raise ValueError("Unexpected blank TotalCharges records found.")

df["TotalCharges"] = df["TotalCharges"].replace("", "0")

# 3. Convert TotalCharges into numeric
df["TotalCharges"] = pd.to_numeric(
    df["TotalCharges"], errors="coerce"
)

# 4. Validate numeric conversion
if df["TotalCharges"].isna().any():
    raise ValueError("Unexpected invalid TotalCharges values found.")

# 5. Validate dataset integrity
assert df.shape == (7043, 21)
assert df["customerID"].nunique() == 7043
assert df.duplicated().sum() == 0

# 6. Save cleaned dataset
df.to_csv(output_path, index=False)

print("\n========== CLEANING SUMMARY ==========")
print("Final shape:", df.shape)
print("Total missing values:", df.isnull().sum().sum())
print("Blank TotalCharges:", df["TotalCharges"].eq("").sum())
print("TotalCharges data type:", df["TotalCharges"].dtype)
print("Duplicate rows:", df.duplicated().sum())
print("Unique customers:", df["customerID"].nunique())
print("Zero TotalCharges:", (df["TotalCharges"] == 0).sum())
print("Cleaned file saved at:", output_path)
print("\nDATA CLEANING COMPLETED SUCCESSFULLY!")
