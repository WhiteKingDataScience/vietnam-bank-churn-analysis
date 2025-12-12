
import kagglehub
import pandas as pd
import os

# Download latest version
path = kagglehub.dataset_download("tranhuunhan/vietnam-bank-churn-dataset-2025")
arr = os.listdir(path)
csv_file = [x for x in arr if x.endswith('.csv')][0]
df = pd.read_csv(os.path.join(path, csv_file))

print(f"SHAPE: {df.shape}")
print(f"COLUMNS: {list(df.columns)}")
print(f"MISSING: {df.isnull().sum().sum()}")
print(f"DUPLICATES: {df.duplicated().sum()}")
if 'Exited' in df.columns:
    print(f"TARGET: Exited")
    print(df['Exited'].value_counts(normalize=True))
elif 'Churn' in df.columns:
    print(f"TARGET: Churn")
    print(df['Churn'].value_counts(normalize=True))
