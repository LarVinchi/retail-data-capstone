# 🛒 Retail Data Analysis Capstone

## Executive Summary

This project demonstrates a complete end‑to‑end retail analytics workflow — transforming raw transactional CSV data into structured, queryable, and insight‑driven business intelligence using Excel, SQL, and Python.

The objective was not just to "analyze data," but to simulate how a real organization operationalizes analytics:

* Establish a single source of truth
* Build reproducible ETL processes
* Perform structured SQL analysis
* Conduct advanced exploratory data analysis (EDA)
* Translate findings into executive‑level insights

This repository reflects production‑minded thinking, analytical rigor, and clean engineering structure.

---

# 🏗️ Architecture Overview

## Data Pipeline Architecture (Mermaid Diagram)

```mermaid
graph TD
    A[Raw CSV Files] --> B[Excel Cleaning & Modeling]
    B --> C[SQLite Database]
    C --> D[SQL Business Queries]
    C --> E[Python EDA & Visualization]
    D --> F[Business Insights]
    E --> F
```

## System Components

| Layer                   | Responsibility                              |
| ----------------------- | ------------------------------------------- |
| Raw Data                | Source CSV files (immutable inputs)         |
| Excel                   | Initial cleaning, normalization, validation |
| Python ETL              | Automated sync from Excel → SQLite          |
| SQLite                  | Centralized analytical database             |
| SQL                     | Aggregations, JOINs, window functions       |
| Python (Pandas/Seaborn) | Statistical analysis & visualization        |

---

## 🖼️ Exporting the Diagram as PNG

### Option 1: Using VS Code

1. Install the **Markdown Preview Mermaid Support** extension.
2. Open this README.
3. Right‑click inside the preview window.
4. Select **"Export as PNG"**.

### Option 2: Using Mermaid Live Editor

1. Copy the Mermaid code block above.
2. Go to [https://mermaid.live](https://mermaid.live)
3. Paste the code.
4. Click **Export → PNG**.

---

# 📂 Project Structure

```text
/Retail_Capstone_Project
│
├── 01_Raw_Data/                 # Original CSV extracts (Do not modify)
│   ├── customers.csv
│   ├── distributors.csv
│   ├── products.csv
│   ├── sales_reps.csv
│   └── sales_transactions.csv
│
├── 02_Excel_Analysis/           # Data cleaning and spreadsheet modeling
│   └── Capstone_Analysis_v1.xlsx
│
├── 03_SQL_Analysis/             # Database modeling and querying
│   ├── retail_capstone.db       # SQLite database (Single Source of Truth)
│   ├── refresh_db_from_excel.py # Python ETL script (Excel → SQL sync)
│   └── analysis_queries.sql     # Strategic business queries
│
├── 04_Python_Analysis/          # Advanced Exploratory Data Analysis
│   └── capstone_analysis.ipynb  # Pandas, NumPy, Matplotlib, Seaborn
│
├── requirements.txt             # Python dependencies
└── README.md                    # Project documentation
```

Each directory represents a stage in the data lifecycle, mirroring how analytics teams structure real production workflows.

---

# 🔎 Key Analytical Insights

### 1️⃣ Regional Revenue Concentration

The South and West regions generate the highest transaction volume and revenue contribution. Central and East regions show opportunity for targeted demand stimulation strategies.

### 2️⃣ Discount Sensitivity & Margin Erosion

Correlation analysis reveals that discounts approaching 20% frequently push transactions into negative profitability — highlighting the nonlinear risk of aggressive promotional strategies.

### 3️⃣ Category Performance

Beverages and Personal Care categories dominate transaction frequency, particularly among B2C segments.

### 4️⃣ High‑Value Customer Identification

Using SQL window functions (RANK, SUM OVER PARTITION), top revenue‑contributing customers were identified. The majority belong to the B2B wholesale segment, representing high retention value.

---

# 🎯 Why This Project Matters

Modern analytics roles require more than dashboard building. They require:

* Structured data modeling
* Reproducible ETL pipelines
* Advanced SQL fluency
* Statistical reasoning
* Clear business communication

This project demonstrates:

• End‑to‑end ownership of the analytics lifecycle
• Ability to convert raw data into decision‑grade insights
• Strong SQL fundamentals including JOINs and window functions
• Practical understanding of margin analysis and profitability modeling
• Clean, modular repository organization aligned with production standards

It reflects the type of thinking required in high‑performance data teams.

---

# 🚀 Running the Project Locally

## 1. Clone the Repository

```bash
git clone https://github.com/Your-Username/Your-Repo-Name.git
cd Your-Repo-Name
```

## 2. Create Virtual Environment

```bash
python -m venv venv
source venv/bin/activate  # Mac/Linux
venv\Scripts\activate     # Windows
```

## 3. Install Dependencies

```bash
pip install -r requirements.txt
```

## 4. Refresh the Database

```bash
python 03_SQL_Analysis/refresh_db_from_excel.py
```

## 5. Run Analysis

* Execute SQL queries in `analysis_queries.sql`
* Open `capstone_analysis.ipynb` and run all cells


---

# 🧠 Technical Competencies Demonstrated

* Relational database design
* SQL aggregation & window functions
* Data normalization principles
* Python ETL scripting
* Exploratory data analysis (EDA)
* Data visualization best practices
* Margin & profitability modeling

---

# 👤 Author

[Your Name]
[Month & Year]

---

If you are reviewing this project from a hiring perspective, I welcome technical discussion around schema design decisions, query optimization, or analytical tradeoffs made during development.
