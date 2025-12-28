# Attendance Anomaly Analysis using SQL + NumPy

## 📌 Project Overview
This project analyzes employee attendance data to identify unusual attendance patterns using **SQL for data extraction** and **NumPy for numerical analysis**.

The goal is to convert raw attendance records into meaningful insights such as present days, absent days, attendance percentage, and potential anomalies — using only core data analysis tools.

---

## ❓ Problem Statement
In organizations, attendance data is often stored in databases but not actively analyzed for patterns like frequent absences or low attendance consistency.

This project answers questions such as:
- How many days was each employee present or absent?
- What is the attendance percentage per employee?
- Which employees show irregular attendance behavior?

---

## 💼 Why This Project Matters (Real-World Relevance)
- Attendance monitoring is a common **HR and operations use case**
- Demonstrates how SQL data can be **prepared for numerical analysis**
- Shows how analysts convert categorical data into **numeric form for analysis**
- Reflects real tasks performed by **Data Analysts in early roles**

---

## 🛠 Tools & Technologies Used
*(Only tools actually used in this project)*

- **SQL (MySQL)** – data modeling, joins, filtering, aggregation
- **Python** – data handling
- **NumPy** – numerical analysis and array-based computations
- **Kaggle Notebook** – execution environment
- **CSV / Excel** – data export and inspection

---

## ✨ Key Features
- Structured attendance database using SQL
- Conversion of attendance status (`present/absent`) into numeric form (`1/0`)
- Employee-wise attendance analysis
- Attendance percentage calculation
- Identification of employees with irregular attendance patterns
- Clean separation of SQL logic and NumPy analysis

---

## 🔄 Project Workflow (Step-by-Step)

### 1️⃣ Data Creation & Storage (SQL)
- Created tables for:
  - Employees
  - Departments
  - Attendance Logs
- Used **primary keys, foreign keys, and joins**
- Inserted realistic attendance records

### 2️⃣ Data Preparation (SQL)
- Converted attendance status into numeric values using `CASE`
- Exported required columns:
  - `emp_id`
  - `date`
  - `attendance_value (1 = present, 0 = absent)`

### 3️⃣ Data Loading (NumPy)
- Loaded CSV data using NumPy
- Separated arrays for:
  - Employee IDs
  - Attendance values

### 4️⃣ Numerical Analysis (NumPy)
- Calculated:
  - Total present days per employee
  - Total absent days per employee
  - Attendance percentage
- Used NumPy operations instead of manual loops wherever possible

### 5️⃣ Anomaly Identification
- Flagged employees with low attendance or frequent absences
- Interpreted results from a business perspective

---

## 🧠 Skills Demonstrated
- SQL joins, grouping, and aggregation
- Data cleaning and transformation
- Converting categorical data into numeric form
- NumPy array operations and boolean indexing
- Analytical thinking and problem breakdown
- Interpreting results, not just computing them

---

## 📊 How This Reflects Data Analyst Thinking
- Starts from **raw database data**
- Transforms data into **analysis-ready format**
- Uses **simple, explainable logic**
- Focuses on **patterns and insights**, not just code
- Prioritizes clarity and correctness over complexity

---

## 📁 Folder Structure
Attendance-Anomaly-Analysis-SQL-Numpy/
│
├── attendance_queries.sql # SQL schema, inserts, and analysis queries
├── attendance_logs.csv # Exported attendance data for NumPy analysis
├── attendance_analysis.ipynb # Kaggle notebook (NumPy analysis)
└── README.md # Project documentation

---

## ▶️ How to Run / Understand This Project
1. Review `attendance_queries.sql` to understand database design and SQL logic
2. Open the Kaggle notebook to see NumPy-based analysis
3. Inspect `attendance_logs.csv` to see the data used for numerical computation
4. Follow the notebook cells in order — each step is logically explained

No advanced setup is required.

---

## ✅ Conclusion
This project demonstrates how **SQL and NumPy can work together** to solve a real operational problem using clean logic and structured analysis.

It reflects the practical workflow of an entry-level **Data Analyst** handling real-world attendance data.

---

📌 *This project focuses on fundamentals, clarity, and real use cases — exactly what is expected at an internship or entry-level role.*

