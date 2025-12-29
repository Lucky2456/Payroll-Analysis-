
-- SQL Queries [Payroll Data Analysis]

use Payroll_data;


SELECT * 
FROM employees;

SELECT TOP 10* 
FROM payroll_info;

SELECT TOP 10* 
FROM leave_info;



-- Monthly Payroll Cost

SELECT DATENAME(MONTH,pay_month) AS Months,SUM(base_salary + overtime_pay - deductions) AS Monthly_payroll_cost
FROM payroll_info
GROUP BY pay_month
ORDER BY pay_month;

-- Department wise salary Distribution

SELECT department, MIN(base_salary) AS Min_Dept_Salary,
				   MAX(base_salary) AS Max_Dept_Salary,
				   ROUND(AVG(base_salary),2) AS Avg_Dept_Salary
FROM employees
GROUP BY department
ORDER BY Avg_Dept_Salary DESC;

-- Over time Trends by Months

SELECT DATENAME(MONTH,pay_month) AS Months,
SUM(overtime_hours) AS total_hours,
SUM(overtime_pay) AS total_pay
FROM payroll_info
GROUP BY pay_month;

-- Over Time Trends by Department

SELECT e.department,
SUM(p.overtime_hours) AS total_ot_hours,
SUM(p.overtime_pay) AS total_ot_pay
FROM  employees e 
JOIN payroll_info p
ON e.employee_id=p.employee_id
GROUP BY e.department
ORDER BY total_ot_hours DESC;


-- Over Time Trends by Designation

SELECT e.designation,
SUM(p.overtime_hours) AS total_ot_hours,
SUM(p.overtime_pay) AS total_ot_pay
FROM  employees e 
JOIN payroll_info p
ON e.employee_id=p.employee_id
GROUP BY e.designation
ORDER BY total_ot_hours DESC;

-- Leave Pattern by Department

SELECT DISTINCT(e.department),l.leave_type,
SUM(l.leave_days) OVER(PARTITION BY e.department,l.leave_type) AS total_leaves,
SUM(l.leave_days) OVER(partition by e.department) AS total_leaves_dept
FROM leave_info l JOIN employees e
ON l.employee_id=e.employee_id
ORDER BY e.department,l.leave_type,total_leaves;


-- Leave Pattern by Designation

SELECT DISTINCT(e.designation),l.leave_type,
SUM(l.leave_days) OVER(PARTITION BY e.designation,l.leave_type) AS total_leaves,
SUM(l.leave_days) OVER(partition by e.designation) AS total_leaves_dept
FROM leave_info l JOIN employees e
ON l.employee_id=e.employee_id
ORDER BY e.designation,l.leave_type,total_leaves;

-- Leave Pattern by Months
SELECT DISTINCT datepart(month,p.pay_month),l.leave_type,
SUM(l.leave_days) OVER(PARTITION BY p.pay_month,l.leave_type) AS total_leaves,
SUM(l.leave_days) OVER(partition by p.pay_month) AS total_leaves_dept
FROM leave_info l JOIN payroll_info p
ON l.employee_id=p.employee_id
ORDER BY datepart(month,p.pay_month),l.leave_type,total_leaves;


-- Leave Pattern by Months
SELECT DISTINCT datename(month,p.pay_month) AS Months,l.leave_type,SUM(l.leave_days) OVER(PARTITION BY p.pay_month,l.leave_type) AS total_leaves,
SUM(l.leave_days) OVER(partition by p.pay_month) AS monthlytotal_leaves
FROM leave_info l JOIN payroll_info p
ON l.employee_id=p.employee_id
ORDER BY datename(month,p.pay_month),l.leave_type,monthlytotal_leaves DESC;

