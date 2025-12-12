
import sys
import os

print("[INFO] Verifying setup...")

# 1. Check imports
try:
    import pandas as pd
    import numpy as np
    import matplotlib.pyplot as plt
    import seaborn as sns
    import kagglehub
    print("[OK] All libraries imported successfully!")
except ImportError as e:
    print(f"[ERROR] Import failed: {e}")
    sys.exit(1)

# 2. Check Kagglehub Download
print("\n[INFO] Testing kagglehub download...")
try:
    path = kagglehub.dataset_download("tranhuunhan/vietnam-bank-churn-dataset-2025")
    print(f"[OK] Dataset downloaded to: {path}")
    
    # Check if file exists
    files = os.listdir(path)
    print(f"[INFO] Files found: {files}")
    
    if len(files) > 0:
        file_path = os.path.join(path, files[0])
        df = pd.read_csv(file_path)
        print(f"[OK] Successfully loaded dataset with shape: {df.shape}")
    else:
        print("[WARN] No files found in download directory")
        
except Exception as e:
    print(f"[ERROR] Kagglehub download failed: {e}")
    print("[INFO] Please ensure you have configured your Kaggle API credentials (kaggle.json).")
    sys.exit(1)

print("\n[SUCCESS] Setup verification completed successfully!")
