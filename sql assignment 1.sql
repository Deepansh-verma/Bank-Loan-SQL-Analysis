create database Bank;
use Bank;
    CREATE TABLE LOAN1 (
    Loan_ID INT PRIMARY KEY,
    Customer_ID INT NOT NULL,
    Customer_Name VARCHAR(50) NOT NULL,
    Gender VARCHAR(10) CHECK (Gender IN ('Male', 'Female')),
    Age INT CHECK (Age >= 18),
    City VARCHAR(30),
    State VARCHAR(30),
    Employment_Type VARCHAR(20),
    Annual_Income DECIMAL(12,2) CHECK (Annual_Income > 0),
    Loan_Type VARCHAR(20) CHECK 
        (Loan_Type IN ('Home', 'Personal', 'Car', 'Education', 'Business')),
    Loan_Amount DECIMAL(12,2) CHECK (Loan_Amount > 0),
    Interest_Rate DECIMAL(5,2) CHECK (Interest_Rate > 0),
    Loan_Term INT,
    Application_Date DATE,
    Approval_Date DATE,
    Disbursement_Date DATE,
    Loan_Status VARCHAR(20) CHECK 
        (Loan_Status IN ('Applied', 'Approved', 'Rejected', 'Disbursed', 'Closed')),
    Credit_Score INT CHECK 
        (Credit_Score BETWEEN 300 AND 900),
    Monthly_EMI DECIMAL(10,2),
    Amount_Paid DECIMAL(12,2),
    Outstanding_Amount DECIMAL(12,2),
    Overdue_Amount DECIMAL(12,2),
    Payment_Status VARCHAR(20) CHECK 
        (Payment_Status IN ('Paid', 'Pending', 'Overdue', 'Default'))
);


INSERT INTO LOAN1 VALUES
(1001, 501, 'Amit Sharma', 'Male', 35, 'Delhi', 'Delhi', 'Salaried', 900000, 'Home', 5000000, 8.50, 240, '2026-01-05', '2026-01-08', '2026-01-10', 'Disbursed', 780, 43391, 500000, 4500000, 0, 'Paid'),

(1002, 502, 'Priya Verma', 'Female', 29, 'Mumbai', 'Maharashtra', 'Salaried', 650000, 'Personal', 800000, 12.50, 60, '2026-01-07', '2026-01-09', '2026-01-12', 'Disbursed', 720, 17992, 180000, 620000, 0, 'Paid'),

(1003, 503, 'Rahul Singh', 'Male', 42, 'Bangalore', 'Karnataka', 'Business', 1200000, 'Business', 2500000, 11.00, 120, '2026-01-10', '2026-01-15', '2026-01-18', 'Disbursed', 680, 34400, 300000, 2200000, 25000, 'Overdue'),

(1004, 504, 'Sneha Gupta', 'Female', 31, 'Pune', 'Maharashtra', 'Salaried', 750000, 'Car', 1200000, 9.25, 60, '2026-01-12', '2026-01-14', '2026-01-16', 'Disbursed', 810, 25000, 100000, 1100000, 0, 'Paid'),

(1005, 505, 'Vikas Kumar', 'Male', 27, 'Delhi', 'Delhi', 'Self-Employed', 550000, 'Personal', 500000, 14.50, 36, '2026-01-15', '2026-01-20', NULL, 'Approved', 640, 17200, 0, 500000, 0, 'Pending'),

(1006, 506, 'Neha Kapoor', 'Female', 24, 'Jaipur', 'Rajasthan', 'Salaried', 450000, 'Education', 600000, 10.50, 60, '2026-01-18', '2026-01-21', '2026-01-25', 'Disbursed', 750, 12900, 50000, 550000, 0, 'Paid'),

(1007, 507, 'Rohit Mehta', 'Male', 45, 'Chennai', 'Tamil Nadu', 'Business', 1500000, 'Business', 4000000, 13.00, 120, '2026-01-20', '2026-01-25', '2026-01-28', 'Disbursed', 590, 53000, 400000, 3600000, 150000, 'Default'),

(1008, 508, 'Anjali Patel', 'Female', 38, 'Ahmedabad', 'Gujarat', 'Salaried', 1000000, 'Home', 3500000, 8.75, 180, '2026-01-22', '2026-01-25', '2026-01-30', 'Disbursed', 800, 31000, 350000, 3150000, 0, 'Paid'),

(1009, 509, 'Suresh Yadav', 'Male', 52, 'Lucknow', 'Uttar Pradesh', 'Self-Employed', 700000, 'Personal', 900000, 15.00, 60, '2026-01-25', '2026-01-28', '2026-02-01', 'Disbursed', 610, 21500, 100000, 800000, 75000, 'Overdue'),

(1010, 510, 'Pooja Malhotra', 'Female', 33, 'Kolkata', 'West Bengal', 'Salaried', 850000, 'Car', 1500000, 9.75, 60, '2026-01-28', '2026-02-01', '2026-02-04', 'Disbursed', 770, 31500, 200000, 1300000, 0, 'Paid'),

(1011, 511, 'Arjun Rao', 'Male', 40, 'Hyderabad', 'Telangana', 'Business', 1100000, 'Business', 3000000, 12.00, 120, '2026-02-02', '2026-02-06', '2026-02-10', 'Disbursed', 690, 43000, 250000, 2750000, 30000, 'Overdue'),

(1012, 512, 'Kavita Joshi', 'Female', 28, 'Delhi', 'Delhi', 'Salaried', 600000, 'Education', 400000, 10.00, 48, '2026-02-05', '2026-02-08', '2026-02-12', 'Disbursed', 735, 10150, 100000, 300000, 0, 'Paid'),

(1013, 513, 'Manish Agarwal', 'Male', 36, 'Noida', 'Uttar Pradesh', 'Self-Employed', 800000, 'Home', 2800000, 9.00, 180, '2026-02-08', '2026-02-12', '2026-02-15', 'Disbursed', 760, 28300, 200000, 2600000, 0, 'Paid'),

(1014, 514, 'Riya Shah', 'Female', 30, 'Surat', 'Gujarat', 'Salaried', 500000, 'Personal', 700000, 13.50, 60, '2026-02-10', '2026-02-14', NULL, 'Approved', 670, 15900, 0, 700000, 0, 'Pending'),

(1015, 515, 'Deepak Mishra', 'Male', 48, 'Bhopal', 'Madhya Pradesh', 'Business', 950000, 'Business', 1800000, 14.00, 84, '2026-02-12', NULL, NULL, 'Rejected', 540, 0, 0, 0, 0, 'Pending'),

(1016, 516, 'Meena Iyer', 'Female', 55, 'Chennai', 'Tamil Nadu', 'Salaried', 1250000, 'Home', 4500000, 8.25, 240, '2026-02-15', '2026-02-18', '2026-02-20', 'Disbursed', 820, 38200, 450000, 4050000, 0, 'Paid'),

(1017, 517, 'Karan Bansal', 'Male', 26, 'Gurgaon', 'Haryana', 'Salaried', 480000, 'Car', 900000, 10.25, 60, '2026-02-18', '2026-02-22', '2026-02-25', 'Disbursed', 700, 19200, 50000, 850000, 10000, 'Overdue'),

(1018, 518, 'Nisha Reddy', 'Female', 34, 'Hyderabad', 'Telangana', 'Self-Employed', 720000, 'Personal', 1000000, 14.00, 60, '2026-02-20', '2026-02-24', '2026-02-28', 'Disbursed', 630, 23200, 100000, 900000, 50000, 'Overdue'),

(1019, 519, 'Sameer Khan', 'Male', 43, 'Mumbai', 'Maharashtra', 'Business', 1400000, 'Business', 5000000, 12.50, 120, '2026-02-22', '2026-02-26', '2026-03-01', 'Disbursed', 580, 70000, 500000, 4500000, 200000, 'Default'),

(1020, 520, 'Divya Nair', 'Female', 32, 'Kochi', 'Kerala', 'Salaried', 900000, 'Home', 3200000, 8.50, 180, '2026-02-25', '2026-02-28', '2026-03-03', 'Closed', 790, 28500, 3200000, 0, 0, 'Paid');



/--------------------------------------------------------------
-- 1. BASIC SQL ANALYSIS (Q1–Q10)
--------------------------------------------------------------

-- Q1: Display all loan records
SELECT *
FROM Loan1;

-- Q2: Display customer name, city, loan type, and loan amount
SELECT Customer_Name, City, Loan_Type, Loan_Amount
FROM Loan1;

-- Q3: Find all customers who have applied for a Personal Loan
SELECT Customer_ID, Customer_Name, Loan_Type, Loan_Amount
FROM Loan1
WHERE Loan_Type = 'Personal Loan';

-- Q4: Find customers whose loan amount is greater than ₹5,00,000
SELECT Customer_ID, Customer_Name, Loan_Amount
FROM Loan1
WHERE Loan_Amount > 500000;

-- Q5: Find customers from Lucknow
SELECT Customer_ID, Customer_Name, City
FROM Loan1
WHERE City = 'Lucknow';

-- Q6: Display customers whose credit score is greater than 750
SELECT Customer_ID, Customer_Name, Credit_Score
FROM Loan1
WHERE Credit_Score > 750;

-- Q7: Find customers whose annual income is between ₹5 lakh and ₹15 lakh
SELECT Customer_ID, Customer_Name, Annual_Income
FROM Loan1
WHERE Annual_Income BETWEEN 500000 AND 1500000;

-- Q8: Display all customers whose loan status is Approved
SELECT Customer_ID, Customer_Name, Loan_Status
FROM Loan1
WHERE Loan_Status = 'Approved';

-- Q9: Find all customers whose payment status is Overdue
SELECT Customer_ID, Customer_Name, Payment_Status
FROM Loan1
WHERE Payment_Status = 'Overdue';

-- Q10: Display loans where outstanding amount is greater than ₹2,00,000
SELECT Customer_ID, Customer_Name, Loan_Type, Outstanding_Amount
FROM Loan1
WHERE Outstanding_Amount > 200000;

--------------------------------------------------------------
-- 2. FILTERING & SORTING (Q11–Q20)
--------------------------------------------------------------

-- Q11: Display the 10 largest loans
SELECT Customer_ID, Customer_Name, Loan_Amount
FROM Loan1
ORDER BY Loan_Amount DESC
LIMIT 10;

-- Q12: Display customers in descending order of credit score
SELECT Customer_ID, Customer_Name, Credit_Score
FROM Loan1
ORDER BY Credit_Score DESC;

-- Q13: Display customers in ascending order of loan amount
SELECT Customer_ID, Customer_Name, Loan_Amount
FROM Loan1
ORDER BY Loan_Amount ASC;

-- Q14: Find loans with interest rates greater than 10%
SELECT Customer_ID, Customer_Name, Loan_Type, Interest_Rate
FROM Loan1
WHERE Interest_Rate > 10;

-- Q15: Find customers between the ages of 25 and 40
SELECT Customer_ID, Customer_Name, Age
FROM Loan1
WHERE Age BETWEEN 25 AND 40;

-- Q16: Find customers whose names start with A
SELECT Customer_ID, Customer_Name
FROM Loan1
WHERE Customer_Name LIKE 'A%';

-- Q17: Find customers whose city contains the letter 'a'
SELECT Customer_ID, Customer_Name, City
FROM Loan1
WHERE City LIKE '%a%';

-- Q18: Find customers who are not from Uttar Pradesh
SELECT Customer_ID, Customer_Name, State
FROM Loan1
WHERE State <> 'Uttar Pradesh';

-- Q19: Find loans that are either Approved or Disbursed
SELECT Customer_ID, Customer_Name, Loan_Status
FROM Loan1
WHERE Loan_Status IN ('Approved', 'Disbursed');

-- Q20: Find customers whose payment status is not Paid
SELECT Customer_ID, Customer_Name, Payment_Status
FROM Loan1
WHERE Payment_Status <> 'Paid';

--------------------------------------------------------------
-- 3. AGGREGATE ANALYSIS (Q21–Q30)
--------------------------------------------------------------

-- Q21: Total number of loan applications
SELECT COUNT(*) AS TotalApplications
FROM Loan1;

-- Q22: Total number of approved loans
SELECT COUNT(*) AS ApprovedLoans
FROM Loan1
WHERE Loan_Status = 'Approved';

-- Q23: Total loan amount requested
SELECT SUM(Loan_Amount) AS TotalRequested
FROM Loan1;

-- Q24: Total loan amount disbursed
SELECT SUM(Loan_Amount) AS TotalDisbursed
FROM Loan1
WHERE Loan_Status = 'Disbursed';

-- Q25: Total outstanding loan amount
SELECT SUM(Outstanding_Amount) AS TotalOutstanding
FROM Loan1;

-- Q26: Total overdue amount
SELECT SUM(Overdue_Amount) AS TotalOverdue
FROM Loan1;

-- Q27: Average loan amount
SELECT AVG(Loan_Amount) AS AvgLoanAmount
FROM Loan1;

-- Q28: Average interest rate
SELECT AVG(Interest_Rate) AS AvgInterestRate
FROM Loan1;

-- Q29: Maximum loan amount
SELECT MAX(Loan_Amount) AS MaxLoanAmount
FROM Loan1;

-- Q30: Minimum loan amount
SELECT MIN(Loan_Amount) AS MinLoanAmount
FROM Loan1;

--------------------------------------------------------------
-- 4. AGGREGATE ANALYSIS (continued)
--------------------------------------------------------------

-- Q31: Average credit score
SELECT AVG(Credit_Score) AS AvgCreditScore
FROM Loan1;

-- Q32: Average annual income of borrowers
SELECT AVG(Annual_Income) AS AvgAnnualIncome
FROM Loan1;

--------------------------------------------------------------
-- 5. GROUP BY ANALYSIS (Q33–Q42)
--------------------------------------------------------------

-- Q33: Number of loans for each loan type
SELECT Loan_Type, COUNT(*) AS NumberOfLoans
FROM Loan1
GROUP BY Loan_Type;

-- Q34: Total loan amount for each loan type
SELECT Loan_Type, SUM(Loan_Amount) AS TotalLoanAmount
FROM Loan1
GROUP BY Loan_Type;

-- Q35: Average loan amount for each loan type
SELECT Loan_Type, AVG(Loan_Amount) AS AvgLoanAmount
FROM Loan1
GROUP BY Loan_Type;

-- Q36: Total loan amount by city
SELECT City, SUM(Loan_Amount) AS TotalLoanAmount
FROM Loan1
GROUP BY City;

-- Q37: Number of customers by state
SELECT State, COUNT(Customer_ID) AS NumberOfCustomers
FROM Loan1
GROUP BY State;

-- Q38: Average credit score by loan type
SELECT Loan_Type, AVG(Credit_Score) AS AvgCreditScore
FROM Loan1
GROUP BY Loan_Type;

-- Q39: Total outstanding amount by loan type
SELECT Loan_Type, SUM(Outstanding_Amount) AS TotalOutstanding
FROM Loan1
GROUP BY Loan_Type;

-- Q40: Total overdue amount by city
SELECT City, SUM(Overdue_Amount) AS TotalOverdue
FROM Loan1
GROUP BY City;

-- Q41: Number of loans by payment status
SELECT Payment_Status, COUNT(*) AS NumberOfLoans
FROM Loan1
GROUP BY Payment_Status;

-- Q42: Number of loans by employment type
SELECT Employment_Type, COUNT(*) AS NumberOfLoans
FROM Loan1
GROUP BY Employment_Type;

--------------------------------------------------------------
-- 6. HAVING CLAUSE (Q43–Q47)
--------------------------------------------------------------

-- Q43: Loan types having more than 5 loans
SELECT Loan_Type, COUNT(*) AS NumberOfLoans
FROM Loan1
GROUP BY Loan_Type
HAVING COUNT(*) > 5;

-- Q44: Cities where total loan disbursement is greater than ₹50 lakh
SELECT City, SUM(Loan_Amount) AS TotalDisbursement
FROM Loan1
GROUP BY City
HAVING SUM(Loan_Amount) > 5000000;

-- Q45: Loan types whose average loan amount is greater than ₹3 lakh
SELECT Loan_Type, AVG(Loan_Amount) AS AvgLoanAmount
FROM Loan1
GROUP BY Loan_Type
HAVING AVG(Loan_Amount) > 300000;

-- Q46: Cities having total overdue amount greater than ₹1 lakh
SELECT City, SUM(Overdue_Amount) AS TotalOverdue
FROM Loan1
GROUP BY City
HAVING SUM(Overdue_Amount) > 100000;

-- Q47: Employment types having more than 10 borrowers
SELECT Employment_Type, COUNT(Customer_ID) AS NumberOfBorrowers
FROM Loan1
GROUP BY Employment_Type
HAVING COUNT(Customer_ID) > 10;

--------------------------------------------------------------
-- 7. CASE STATEMENT — RISK CLASSIFICATION (Q48–Q51)
--------------------------------------------------------------

-- Q48: Display customer name, credit score, and risk category
SELECT Customer_Name, Credit_Score,
CASE
    WHEN Credit_Score >= 750 THEN 'Low Risk'
    WHEN Credit_Score BETWEEN 650 AND 749 THEN 'Medium Risk'
    WHEN Credit_Score BETWEEN 550 AND 649 THEN 'High Risk'
    ELSE 'Very High Risk'
END AS RiskCategory
FROM Loan1;

-- Q49: Count customers in each risk category
SELECT
CASE
    WHEN Credit_Score >= 750 THEN 'Low Risk'
    WHEN Credit_Score BETWEEN 650 AND 749 THEN 'Medium Risk'
    WHEN Credit_Score BETWEEN 550 AND 649 THEN 'High Risk'
    ELSE 'Very High Risk'
END AS RiskCategory,
COUNT(*) AS CustomerCount
FROM Loan1
GROUP BY
CASE
    WHEN Credit_Score >= 750 THEN 'Low Risk'
    WHEN Credit_Score BETWEEN 650 AND 749 THEN 'Medium Risk'
    WHEN Credit_Score BETWEEN 550 AND 649 THEN 'High Risk'
    ELSE 'Very High Risk'
END;

-- Q50: Find the total outstanding amount for each risk category
SELECT
CASE
    WHEN Credit_Score >= 750 THEN 'Low Risk'
    WHEN Credit_Score BETWEEN 650 AND 749 THEN 'Medium Risk'
    WHEN Credit_Score BETWEEN 550 AND 649 THEN 'High Risk'
    ELSE 'Very High Risk'
END AS RiskCategory,
SUM(Outstanding_Amount) AS TotalOutstanding
FROM Loan1
GROUP BY
CASE
    WHEN Credit_Score >= 750 THEN 'Low Risk'
    WHEN Credit_Score BETWEEN 650 AND 749 THEN 'Medium Risk'
    WHEN Credit_Score BETWEEN 550 AND 649 THEN 'High Risk'
    ELSE 'Very High Risk'
END;

--------------------------------------------------------------
-- 7. CASE STATEMENT — RISK CLASSIFICATION (continued)
--------------------------------------------------------------

-- Q51: Find the total overdue amount for each risk category
SELECT
CASE
    WHEN Credit_Score >= 750 THEN 'Low Risk'
    WHEN Credit_Score BETWEEN 650 AND 749 THEN 'Medium Risk'
    WHEN Credit_Score BETWEEN 550 AND 649 THEN 'High Risk'
    ELSE 'Very High Risk'
END AS RiskCategory,
SUM(Overdue_Amount) AS TotalOverdue
FROM Loan1
GROUP BY
CASE
    WHEN Credit_Score >= 750 THEN 'Low Risk'
    WHEN Credit_Score BETWEEN 650 AND 749 THEN 'Medium Risk'
    WHEN Credit_Score BETWEEN 550 AND 649 THEN 'High Risk'
    ELSE 'Very High Risk'
END;

--------------------------------------------------------------
-- 8. BUSINESS KPI ANALYSIS (Q52–Q60)
--------------------------------------------------------------

-- Q52: Loan Approval Rate
SELECT
(SUM(CASE WHEN Loan_Status = 'Approved' THEN 1 ELSE 0 END) * 100.0 / COUNT(*)) AS ApprovalRate
FROM Loan1;

-- Q53: Loan Rejection Rate
SELECT
(SUM(CASE WHEN Loan_Status = 'Rejected' THEN 1 ELSE 0 END) * 100.0 / COUNT(*)) AS RejectionRate
FROM Loan1;

-- Q54: Average Loan Amount
SELECT AVG(Loan_Amount) AS AverageLoanAmount
FROM Loan1;

-- Q55: Total Disbursed Amount
SELECT SUM(Loan_Amount) AS TotalDisbursedAmount
FROM Loan1
WHERE Loan_Status = 'Approved';

-- Q56: Total Outstanding Amount
SELECT SUM(Outstanding_Amount) AS TotalOutstandingAmount
FROM Loan1;

-- Q57: Total Overdue Amount
SELECT SUM(Overdue_Amount) AS TotalOverdueAmount
FROM Loan1;

-- Q58: Average Credit Score
SELECT AVG(Credit_Score) AS AverageCreditScore
FROM Loan1;

-- Q59: Default Customer Count
SELECT COUNT(*) AS DefaultCustomerCount
FROM Loan1
WHERE Payment_Status = 'Default';

-- Q60: Percentage of Overdue Loans
SELECT
(SUM(CASE WHEN Overdue_Amount > 0 THEN 1 ELSE 0 END) * 100.0 / COUNT(*)) AS OverdueLoanPercentage
FROM Loan1;

--------------------------------------------------------------
-- 9. DATE ANALYSIS (Q61–Q67)
--------------------------------------------------------------

-- Q61: Find loans applied for in a particular year
SELECT Customer_Name, Application_Date
FROM Loan1
WHERE YEAR(Application_Date) = 2025;

-- Q62: Find loans approved during a particular month
SELECT Customer_Name, Approval_Date
FROM Loan1
WHERE Loan_Status = 'Approved'
  AND MONTH(Approval_Date) = 2;

-- Q63: Find the number of loans applied for each year
SELECT YEAR(Application_Date) AS YearApplied,
       COUNT(*) AS LoanCount
FROM Loan1
GROUP BY YEAR(Application_Date)
ORDER BY YearApplied;

-- Q64: Find the total loan amount disbursed each year
SELECT YEAR(Disbursement_Date) AS YearDisbursed,
       SUM(Loan_Amount) AS TotalDisbursed
FROM Loan1
WHERE Loan_Status = 'Approved'
GROUP BY YEAR(Disbursement_Date)
ORDER BY YearDisbursed;

-- Q65: Find customers whose loan was approved but not yet disbursed
SELECT Customer_Name, Loan_ID, Loan_Amount
FROM Loan1
WHERE Loan_Status = 'Approved'
  AND Disbursement_Date IS NULL;

-- Q66: Find the number of loans approved in each month
SELECT MONTH(Approval_Date) AS MonthApproved,
       COUNT(*) AS ApprovedLoanCount
FROM Loan1
WHERE Loan_Status = 'Approved'
GROUP BY MONTH(Approval_Date)
ORDER BY MonthApproved;

-- Q67: Find the average number of days between application and approval

SELECT AVG(DATEDIFF(Approval_Date, Application_Date)) AS AvgDaysBetween
FROM Loan1
WHERE Loan_Status = 'Approved';

--------------------------------------------------------------
-- 10. SUBQUERY CHALLENGES (Q68–Q73)
--------------------------------------------------------------

-- Q68: Find customers whose loan amount is greater than the average loan amount
SELECT Customer_Name, Loan_Amount
FROM Loan1
WHERE Loan_Amount > (SELECT AVG(Loan_Amount) FROM Loan);

-- Q69: Find customers whose credit score is greater than the average credit score
SELECT Customer_Name, Credit_Score
FROM Loan1
WHERE Credit_Score > (SELECT AVG(Credit_Score) FROM Loan1);

-- Q70: Find the customer who has taken the highest loan amount
SELECT Customer_Name, Loan_Amount
FROM Loan1
ORDER BY Loan_Amount DESC
LIMIT 1;

-- Q71: Find customers who have outstanding amounts greater than the average outstanding amount
SELECT Customer_Name, Outstanding_Amount
FROM Loan1
WHERE Outstanding_Amount > (SELECT AVG(Outstanding_Amount) FROM Loan1);

-- Q72: Find the loan type having the highest total loan amount
SELECT Loan_Type, SUM(Loan_Amount) AS TotalLoanAmount
FROM Loan1
GROUP BY Loan_Type
ORDER BY TotalLoanAmount DESC
LIMIT 1;

-- Q73: Find customers whose annual income is greater than the average annual income
SELECT Customer_Name, Annual_Income
FROM Loan1
WHERE Annual_Income > (SELECT AVG(Annual_Income) FROM Loan1);

--------------------------------------------------------------
-- 11. ADVANCED SQL ANALYSIS (Q74–Q80)
--------------------------------------------------------------

-- Q74: Find the top 5 customers by total loan amount
SELECT Customer_Name, SUM(Loan_Amount) AS TotalLoan
FROM Loan1
GROUP BY Customer_Name
ORDER BY TotalLoan DESC
LIMIT 5;

-- Q75: Find the top 3 cities by total loan disbursement
SELECT City, SUM(Loan_Amount) AS TotalDisbursement
FROM Loan1
GROUP BY City
ORDER BY TotalDisbursement DESC
LIMIT 3;

-- Q76: Find the top 3 loan types by outstanding amount
SELECT Loan_Type, SUM(Outstanding_Amount) AS TotalOutstanding
FROM Loan1
GROUP BY Loan_Type
ORDER BY TotalOutstanding DESC
LIMIT 3;

-- Q77: Find customers who have both credit score below 650 and overdue amount greater than ₹50,000
SELECT Customer_Name, Credit_Score, Overdue_Amount
FROM Loan1
WHERE Credit_Score < 650
  AND Overdue_Amount > 50000;

-- Q78: Identify customers whose loan amount is high compared with their annual income
SELECT Customer_Name, Loan_Amount, Annual_Income
FROM Loan1
WHERE Loan_Amount > Annual_Income;

-- Q79: Identify customers who have multiple loans
SELECT Customer_Name, COUNT(*) AS LoanCount
FROM Loan1
GROUP BY Customer_Name
HAVING COUNT(*) > 1;

-- Q80: Find customers whose previous loan is closed but who have another active loan
SELECT DISTINCT l1.Customer_ID, l1.Customer_Name
FROM Loan1 l1
JOIN Loan1 l2 ON l1.Customer_ID = l2.Customer_ID
WHERE l1.Loan_Status = 'Closed'
  AND l2.Loan_Status = 'Active';
