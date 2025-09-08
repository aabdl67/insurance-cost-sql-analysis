-- INSURANCE COST ANALYSIS

-- 1. Basic data exploration: Get a first look at the dataset structure and sample records
SELECT * 
FROM insurance_data LIMIT 10;

-- 2. Count of records: Find the total number of policyholders in the dataset
SELECT COUNT(*) AS total_policyholders 
FROM insurance_data;

-- 3. Average charges by gender: Compare the average insurance costs between males and females
SELECT 
    sex,
    ROUND(AVG(charges), 2) AS avg_charges
FROM insurance_data
GROUP BY sex;

-- 4. Average charges by smoking status: Analyze the cost difference between smokers and non-smokers
SELECT 
    smoker,
    ROUND(AVG(charges), 2) AS avg_charges
FROM insurance_data
GROUP BY smoker;

-- 5. Count of policyholders by region: See the distribution of customers across different regions
SELECT 
    region,
    COUNT(*) AS policyholder_count
FROM insurance_data
GROUP BY region
ORDER BY policyholder_count DESC;

-- 6. Average charges by number of children: Examine how the number of children affects average costs
SELECT 
    children,
    ROUND(AVG(charges), 2) AS avg_charges
FROM insurance_data
GROUP BY children
ORDER BY children;

-- 7. Top 10 most expensive policies: Identify the highest-cost individuals in the dataset
SELECT 
    age,
    sex,
    ROUND(charges, 2) charges
FROM insurance_data
ORDER BY charges DESC
LIMIT 10;

-- 8. Average BMI by region: Compare the average Body Mass Index across different regions
SELECT 
    region,
    ROUND(AVG(bmi), 2) AS avg_bmi
FROM insurance_data
GROUP BY region;

-- 9. Policyholders with BMI in obese range: Calculate the count and percentage of obese policyholders (BMI >= 30)
SELECT 
    COUNT(*) AS obese_policyholders,
    ROUND(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM insurance_data), 2) AS percentage
FROM insurance_data
WHERE bmi >= 30;

-- 10. Average age of policyholders by smoking status: Compare the average age of smokers vs. non-smokers
SELECT 
    smoker,
    ROUND(AVG(age), 1) AS avg_age
FROM insurance_data
GROUP BY smoker;