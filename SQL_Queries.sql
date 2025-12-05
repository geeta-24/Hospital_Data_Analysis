--1. Total Number of Patients
SELECT SUM(Patients_Count) AS Total_Patients
FROM HospitalData;

-- 2. Average Number of Doctors per Hospital
SELECT AVG(Doctors_Count) AS Avg_Doctors
FROM HospitalData;

-- 3. Top 3 Departments With the Highest Number of Patients
SELECT Department, SUM(Patients_Count) AS Total_Patients
FROM HospitalData
GROUP BY Department
ORDER BY Total_Patients DESC
LIMIT 3;

-- 4. Hospital With the Maximum Medical Expenses
SELECT Hospital_Name, SUM(Medical_Expenses) AS Total_Expenses
FROM HospitalData
GROUP BY Hospital_Name
ORDER BY Total_Expenses DESC
LIMIT 1;

-- 5. Daily Average Medical Expenses 
SELECT Hospital_Name,
       AVG(Medical_Expenses) AS Avg_Daily_Expenses
FROM HospitalData
GROUP BY Hospital_Name;

-- 6. Longest Hospital Stay 
SELECT Hospital_Name, Department, 
       (Discharge_Date - Admission_Date) AS Stay_Duration
FROM HospitalData
ORDER BY Stay_Duration DESC
LIMIT 1;

-- 7. Total Patients Treated Per City
SELECT Location AS City,
       SUM(Patients_Count) AS Total_Patients
FROM HospitalData
GROUP BY Location;

-- 8. Average Length of Stay Per Department
SELECT Department,
       AVG(Discharge_Date - Admission_Date) AS Avg_Stay
FROM HospitalData
GROUP BY Department;

-- 9. Identity the Department With the Lowest Number of Patients
SELECT Department, SUM(Patients_Count) AS Total_Patients
FROM HospitalData
GROUP BY Department
ORDER BY Total_Patients ASC
LIMIT 1;

--10. Monthly Medical Expenses Report
SELECT EXTRACT(MONTH FROM Admission_Date) AS Month,
       SUM(Medical_Expenses) AS Total_Expenses
FROM HospitalData
GROUP BY Month
ORDER BY Month;