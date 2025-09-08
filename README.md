# Insurance Cost SQL Analysis

## Project Overview
This project contains a SQL-based exploratory data analysis (EDA) of a health insurance dataset, performed as part of my learning journey in data analytics. The goal is to uncover patterns and factors that influence medical insurance charges, such as age, gender, BMI, smoking status, and region.

## Dataset
The analysis is performed on the `insurance_data` table. The schema includes the following columns:
- `age`: Age of the primary beneficiary
- `sex`: Gender of the beneficiary (male/female)
- `bmi`: Body Mass Index
- `children`: Number of children covered by the insurance
- `smoker`: Smoking status (yes/no)
- `region`: Beneficiary's residential area in the US
- `charges`: Individual medical costs billed by insurance

## SQL Analysis
The script [`insurance_cost_analysis.sql`](insurance_cost_analysis.sql) performs the following key analyses:
1.  **Basic Data Exploration**: First look at the dataset.
2.  **Policyholder Demographics**: Count of records and distribution by region.
3.  **Cost Analysis by Factors**: Average charges segmented by gender, smoking status, and number of children.
4.  **High-Cost Policyholders**: Identification of the top 10 most expensive policies.
5.  **Health Metrics**: Analysis of average BMI by region and the percentage of policyholders classified as obese (BMI >= 30).


## Key Insights
The SQL analysis of the health insurance dataset revealed several clear and significant trends:

*   **Smoking is the Single Greatest Cost Driver:** The data reveals a staggering difference in insurance costs. Smokers are charged an average of **$32,050**, which is nearly **4x** the average cost for non-smokers (**$8,434**).

*   **Region Impacts Health Metrics and Costs:** The **Southeast** region has the highest number of policyholders (364) and also the highest average BMI (**33.36**), which is well into the obese range. The **Southwest** follows with the second-highest average BMI (**30.6**). This likely contributes to higher costs in these regions.

*   **Obesity is Prevalent:** A majority of policyholders (**52.84%**) have a BMI ≥ 30, classifying them as obese. This is a critical factor for insurers as it is directly linked to higher health risks and costs.

*   **Costs by Number of Children Show a Curvilinear Relationship:** The average cost is lowest for those with 5 children (**$8,786**) and highest for those with 3 children (**$15,355**). Costs generally increase from 0 to 3 children before decreasing, suggesting that very large families might be on different, more cost-effective plans, or that other variables are at play.

*   **The Most Expensive Policies are Exceptional:** The top 10 most expensive policies range from **$48,885 to $63,770**, which is far above the overall average. This indicates a small cohort of high-cost individuals that significantly impact the risk pool. This group includes a mix of older males and females.

*   **Demographic Factors Play a Role:** On average, males (**$13,957**) are charged more than females (**$12,570**). The average age of smokers (38.5) is slightly younger than that of non-smokers (39.4).


## Tools Used
- **MySQL** for data querying and analysis.

## How to Use
1.  Clone this repository.
2.  Load the `insurance_data` table into your SQL database environment.
3.  Run the queries in the `insurance_cost_analysis.sql` file to reproduce the analysis.
