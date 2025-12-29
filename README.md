📊 Payroll, Overtime & Leave Analytics Dashboard

📌 Project Overview

This project focuses on analyzing payroll, overtime, salary distribution, and leave patterns using SQL and Power BI.
The objective is to transform raw HR/payroll data into actionable insights that support cost optimization, workforce planning, and management decision-making.

The project simulates a real-world payroll analytics use case commonly handled by data analysts in HR and finance teams.

🎯 Business Objectives

Analyze monthly payroll cost trends

Identify department-wise salary distribution

Evaluate overtime utilization and cost impact

Understand leave patterns and their relationship with overtime

Provide data-driven recommendations for workforce optimization


🧩 Dataset Description

The project uses synthetic but realistic payroll data with over 500+ records, split across three tables:

1️⃣ Employees

Employee ID

Name

Department

Designation

Hire Date

Base Salary

2️⃣ Payroll

Payroll ID

Employee ID

Pay Month

Base Salary

Overtime Hours

Overtime Pay

Deductions

Net Pay

3️⃣ Leave Records

Leave ID

Employee ID

Leave Date

Leave Type (Casual, Sick, Annual)

Leave Days


🛠 Tools & Technologies

SQL Server  – data storage, joins, window functions, KPIs

Power BI – dashboards, DAX measures, visual analytics

Excel / CSV – data preparation

GitHub – version control and project sharing


📐 Data Model

Star schema design

Employees as the dimension table

Payroll and Leave Records as fact tables

Relationships built on employee_id


📊 Key KPIs

Total Payroll Cost

Monthly Payroll Cost

Average Salary

Overtime Cost % of Payroll

Department-wise Payroll Cost

Total Leave Days

Leave Distribution by Type and Department


📈 Dashboards

The Power BI report includes the following pages:

Executive Payroll Overview

Department Salary Analysis

Overtime Analysis

Leave Pattern Analysis

Each dashboard is designed with:

KPI cards

Trend charts

Department drill-downs

Conditional formatting for risk indicators


🔍 Key Insights

Payroll costs are stable with a gradual downward trend.

Sales and Operations are the highest contributors to payroll and overtime.

Overtime costs remain within healthy limits but are department-concentrated.

Casual leave is the most frequently used leave type.

Higher leave usage correlates with increased overtime dependency.


✅ Recommendations

Optimize overtime usage in high-impact departments.

Improve leave planning and cross-training.

Review salary dispersion in Operations and IT.

Use dashboards regularly for HR–Finance decision reviews.
