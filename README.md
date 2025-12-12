# 🏦 Vietnam Bank Churn Analysis

[![Python](https://img.shields.io/badge/Python-3.9+-blue.svg)](https://www.python.org/downloads/)
[![License](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)
[![Jupyter](https://img.shields.io/badge/Jupyter-Notebook-orange.svg)](https://jupyter.org/)

> Phân tích và dự đoán khách hàng rời bỏ ngân hàng (Customer Churn) sử dụng Machine Learning

## 📋 Mục lục

- [Tổng quan](#-tổng-quan)
- [Dataset](#-dataset)
- [Cấu trúc Project](#-cấu-trúc-project)
- [Cài đặt](#-cài-đặt)
- [Notebooks](#-notebooks)
- [Kết quả](#-kết-quả)
- [Key Insights](#-key-insights)
- [Công nghệ sử dụng](#-công-nghệ-sử-dụng)
- [Tác giả](#-tác-giả)

---

## 🎯 Tổng quan

Project này phân tích dữ liệu khách hàng ngân hàng Việt Nam để:

1. **Khám phá dữ liệu** - Phân tích các yếu tố ảnh hưởng đến churn
2. **Feature Engineering** - Tạo các đặc trưng mới từ dữ liệu gốc
3. **Xây dựng mô hình ML** - So sánh nhiều thuật toán machine learning
4. **Phân tích SHAP** - Giải thích mô hình và tầm quan trọng của features
5. **Dashboard** - Visualizations tương tác

### Vấn đề kinh doanh

Customer churn (khách hàng rời bỏ) là một trong những thách thức lớn nhất của ngành ngân hàng. Chi phí để thu hút khách hàng mới cao gấp **5-7 lần** so với giữ chân khách hàng hiện tại. Dự đoán churn giúp ngân hàng:

- ✅ Xác định khách hàng có nguy cơ rời bỏ cao
- ✅ Triển khai các chương trình giữ chân khách hàng
- ✅ Tối ưu hóa chi phí marketing

---

## 📊 Dataset

**Nguồn:** [Vietnam Bank Churn Dataset 2025](https://www.kaggle.com/datasets/tranhuunhan/vietnam-bank-churn-dataset-2025) trên Kaggle

| Thông tin | Chi tiết |
|-----------|----------|
| Số lượng records | [Cập nhật sau khi chạy notebook] |
| Số features | [Cập nhật sau khi chạy notebook] |
| Target variable | Churn (0/1) |

### Các features chính

| Feature | Mô tả | Loại |
|---------|-------|------|
| CreditScore | Điểm tín dụng | Số |
| Geography | Khu vực địa lý | Phân loại |
| Gender | Giới tính | Phân loại |
| Age | Tuổi | Số |
| Tenure | Số năm là khách hàng | Số |
| Balance | Số dư tài khoản | Số |
| NumOfProducts | Số sản phẩm sử dụng | Số |
| HasCrCard | Có thẻ tín dụng | Binary |
| IsActiveMember | Là thành viên active | Binary |
| EstimatedSalary | Mức lương ước tính | Số |

---

## 📁 Cấu trúc Project

```
vietnam-bank-churn-analysis/
│
├── 📂 data/
│   ├── raw/                    # Dữ liệu gốc
│   └── processed/              # Dữ liệu đã xử lý
│
├── 📂 notebooks/
│   ├── 01_data_loading.ipynb           # Load & khám phá dữ liệu
│   ├── 02_eda.ipynb                    # Exploratory Data Analysis
│   ├── 03_feature_engineering.ipynb    # Xử lý & tạo features
│   ├── 04_modeling.ipynb               # Training models
│   ├── 05_model_comparison.ipynb       # So sánh & phân tích SHAP
│   └── 06_dashboard.ipynb              # Interactive Dashboard
│
├── 📂 src/                     # Source code modules
├── 📂 models/                  # Trained models
├── 📂 images/                  # Visualizations
│
├── requirements.txt            # Dependencies
├── .gitignore
└── README.md
```

---

## 🚀 Cài đặt

### 1. Clone repository

```bash
git clone https://github.com/YOUR_USERNAME/vietnam-bank-churn-analysis.git
cd vietnam-bank-churn-analysis
```

### 2. Tạo virtual environment

```bash
python -m venv venv

# Windows
.\venv\Scripts\activate

# Linux/Mac
source venv/bin/activate
```

### 3. Cài đặt dependencies

```bash
pip install -r requirements.txt
```

### 4. Chạy Notebooks

```bash
jupyter notebook
```

Mở và chạy tuần tự các notebook từ `01` đến `06`.

---

## 📓 Notebooks

| # | Notebook | Mô tả |
|---|----------|-------|
| 01 | Data Loading | Load dữ liệu từ Kaggle, kiểm tra cấu trúc |
| 02 | EDA | Phân tích khám phá, thống kê, visualizations |
| 03 | Feature Engineering | Xử lý missing values, encoding, scaling, SMOTE |
| 04 | Modeling | Train 7 models: LR, DT, RF, XGBoost, LightGBM, CatBoost, SVM |
| 05 | Model Comparison | So sánh models, SHAP analysis, business metrics |
| 06 | Dashboard | Interactive visualizations với Plotly |

---

## 📈 Kết quả

### Model Performance

| Model | Accuracy | Precision | Recall | F1-Score | ROC-AUC |
|-------|----------|-----------|--------|----------|---------|
| [Best Model] | [x.xx] | [x.xx] | [x.xx] | [x.xx] | [x.xx] |
| [2nd Model] | [x.xx] | [x.xx] | [x.xx] | [x.xx] | [x.xx] |
| [3rd Model] | [x.xx] | [x.xx] | [x.xx] | [x.xx] | [x.xx] |

*Cập nhật bảng sau khi chạy notebooks*

### Visualizations

<details>
<summary>📊 Churn Distribution</summary>

![Churn Distribution](images/01_churn_distribution.png)
</details>

<details>
<summary>📈 Model Comparison</summary>

![Model Comparison](images/04_model_comparison.png)
</details>

<details>
<summary>🔍 SHAP Feature Importance</summary>

![SHAP](images/05_shap_summary.png)
</details>

---

## 💡 Key Insights

1. **[Insight 1]**: Mô tả insight quan trọng nhất từ phân tích
2. **[Insight 2]**: Mô tả về yếu tố ảnh hưởng churn
3. **[Insight 3]**: Đề xuất cho business

*Cập nhật sau khi hoàn thành phân tích*

---

## 🛠 Công nghệ sử dụng

### Data Processing
- ![Pandas](https://img.shields.io/badge/Pandas-150458?style=flat&logo=pandas&logoColor=white)
- ![NumPy](https://img.shields.io/badge/NumPy-013243?style=flat&logo=numpy&logoColor=white)

### Visualization
- ![Matplotlib](https://img.shields.io/badge/Matplotlib-3776AB?style=flat&logo=python&logoColor=white)
- ![Seaborn](https://img.shields.io/badge/Seaborn-3776AB?style=flat&logo=python&logoColor=white)
- ![Plotly](https://img.shields.io/badge/Plotly-3F4F75?style=flat&logo=plotly&logoColor=white)

### Machine Learning
- ![Scikit-learn](https://img.shields.io/badge/Scikit--learn-F7931E?style=flat&logo=scikit-learn&logoColor=white)
- ![XGBoost](https://img.shields.io/badge/XGBoost-FF6600?style=flat&logo=xgboost&logoColor=white)
- ![LightGBM](https://img.shields.io/badge/LightGBM-02569B?style=flat&logo=microsoft&logoColor=white)
- ![CatBoost](https://img.shields.io/badge/CatBoost-FFCC00?style=flat&logoColor=black)

### Model Interpretation
- ![SHAP](https://img.shields.io/badge/SHAP-FF6F61?style=flat&logoColor=white)

---

## 📄 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

---

## 👤 Tác giả

**[White King]**

- GitHub: [@yourusername](https://github.com/WhiteKingDataScience)
- LinkedIn: [Your LinkedIn](https://linkedin.com/in/yourprofile)
- Email: kien.bachtrung1907@gmail.com

---

## 🙏 Acknowledgments

- Dataset: [Tran Huu Nhan](https://www.kaggle.com/tranhuunhan) on Kaggle
- Inspiration: Various data science portfolio projects

---

⭐ **Nếu project này hữu ích, hãy cho một star nhé!** ⭐
