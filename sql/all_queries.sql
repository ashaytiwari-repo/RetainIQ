
CREATE TABLE telco_customers (
    customerID VARCHAR(20) PRIMARY KEY,
    gender VARCHAR(10),
    SeniorCitizen TINYINT,
    Partner VARCHAR(5),
    Dependents VARCHAR(5),
    tenure INT,
    PhoneService VARCHAR(5),
    MultipleLines VARCHAR(25),
    InternetService VARCHAR(20),
    OnlineSecurity VARCHAR(25),
    OnlineBackup VARCHAR(25),
    DeviceProtection VARCHAR(25),
    TechSupport VARCHAR(25),
    StreamingTV VARCHAR(25),
    StreamingMovies VARCHAR(25),
    Contract VARCHAR(20),
    PaperlessBilling VARCHAR(5),
    PaymentMethod VARCHAR(40),
    MonthlyCharges DECIMAL(10,2),
    TotalCharges DECIMAL(10,2),
    Churn VARCHAR(5)
);


SELECT COUNT(*) AS total_records
FROM telco_customers;

SELECT *
FROM telco_customers
LIMIT 10;

SELECT COUNT(DISTINCT customerID) AS unique_customers
FROM telco_customers;

SELECT
    customerID,
    COUNT(*) AS duplicate_count
FROM telco_customers
GROUP BY customerID
HAVING COUNT(*) > 1;

SELECT COUNT(*) AS missing_total_charges
FROM telco_customers
WHERE TotalCharges IS NULL;

SELECT
    Churn,
    COUNT(*) AS customer_count
FROM telco_customers
GROUP BY Churn;


SELECT
    COUNT(DISTINCT customerID) AS total_customers,

    COUNT(DISTINCT CASE
        WHEN Churn = 'Yes' THEN customerID
    END) AS churned_customers,

    COUNT(DISTINCT CASE
        WHEN Churn = 'No' THEN customerID
    END) AS retained_customers

FROM telco_customers;

SELECT
    COUNT(CASE WHEN Churn = 'Yes' THEN 1 END)
    AS churned_customers,

    COUNT(*) AS total_customers,

    ROUND(
        COUNT(CASE WHEN Churn = 'Yes' THEN 1 END)
        * 100.0 / COUNT(*),
        2
    ) AS churn_rate

FROM telco_customers;

SELECT
    ROUND(
        COUNT(CASE WHEN Churn = 'No' THEN 1 END)
        * 100.0 / COUNT(*),
        2
    ) AS retention_rate

FROM telco_customers;

SELECT
    ROUND(
        SUM(
            CASE
                WHEN Churn = 'Yes'
                THEN MonthlyCharges
                ELSE 0
            END
        ),
        2
    ) AS revenue_at_risk

FROM telco_customers;

SELECT
    ROUND(SUM(MonthlyCharges), 2)
    AS total_monthly_charges

FROM telco_customers;

SELECT
    ROUND(AVG(tenure), 2) AS average_tenure,
    MIN(tenure) AS minimum_tenure,
    MAX(tenure) AS maximum_tenure

FROM telco_customers;


SELECT
    Contract,

    COUNT(*) AS total_customers,

    SUM(CASE
        WHEN Churn = 'Yes' THEN 1
        ELSE 0
    END) AS churned_customers,

    ROUND(
        SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END)
        * 100.0 / COUNT(*),
        2
    ) AS churn_rate

FROM telco_customers

GROUP BY Contract
ORDER BY churn_rate DESC;

SELECT
    PaymentMethod,

    COUNT(*) AS total_customers,

    SUM(CASE
        WHEN Churn = 'Yes' THEN 1
        ELSE 0
    END) AS churned_customers,

    ROUND(
        SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END)
        * 100.0 / COUNT(*),
        2
    ) AS churn_rate

FROM telco_customers

GROUP BY PaymentMethod
ORDER BY churn_rate DESC;

SELECT
    InternetService,

    COUNT(*) AS total_customers,

    SUM(CASE
        WHEN Churn = 'Yes' THEN 1
        ELSE 0
    END) AS churned_customers,

    ROUND(
        SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END)
        * 100.0 / COUNT(*),
        2
    ) AS churn_rate

FROM telco_customers

GROUP BY InternetService
ORDER BY churn_rate DESC;

SELECT
    gender,

    COUNT(*) AS total_customers,

    SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END)
    AS churned_customers,

    ROUND(
        SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END)
        * 100.0 / COUNT(*),
        2
    ) AS churn_rate

FROM telco_customers

GROUP BY gender;

SELECT
    SeniorCitizen,

    COUNT(*) AS total_customers,

    SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END)
    AS churned_customers,

    ROUND(
        SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END)
        * 100.0 / COUNT(*),
        2
    ) AS churn_rate

FROM telco_customers

GROUP BY SeniorCitizen;

SELECT
    Partner,

    COUNT(*) AS total_customers,

    SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END)
    AS churned_customers,

    ROUND(
        SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END)
        * 100.0 / COUNT(*),
        2
    ) AS churn_rate

FROM telco_customers

GROUP BY Partner;

SELECT
    Dependents,

    COUNT(*) AS total_customers,

    SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END)
    AS churned_customers,

    ROUND(
        SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END)
        * 100.0 / COUNT(*),
        2
    ) AS churn_rate

FROM telco_customers

GROUP BY Dependents;

SELECT
    TechSupport,

    COUNT(*) AS total_customers,

    SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END)
    AS churned_customers,

    ROUND(
        SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END)
        * 100.0 / COUNT(*),
        2
    ) AS churn_rate

FROM telco_customers

GROUP BY TechSupport;

SELECT
    OnlineSecurity,

    COUNT(*) AS total_customers,

    SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END)
    AS churned_customers,

    ROUND(
        SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END)
        * 100.0 / COUNT(*),
        2
    ) AS churn_rate

FROM telco_customers

GROUP BY OnlineSecurity;

SELECT
    CASE
        WHEN tenure BETWEEN 0 AND 12 THEN '0-12 Months'
        WHEN tenure BETWEEN 13 AND 24 THEN '13-24 Months'
        WHEN tenure BETWEEN 25 AND 48 THEN '25-48 Months'
        WHEN tenure BETWEEN 49 AND 72 THEN '49-72 Months'
    END AS tenure_group,

    COUNT(*) AS total_customers,

    SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END)
    AS churned_customers,

    ROUND(
        SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END)
        * 100.0 / COUNT(*),
        2
    ) AS churn_rate

FROM telco_customers

GROUP BY tenure_group

ORDER BY MIN(tenure);

SELECT
    CASE
        WHEN MonthlyCharges < 35 THEN 'Low'
        WHEN MonthlyCharges < 70 THEN 'Medium'
        WHEN MonthlyCharges < 90 THEN 'High'
        ELSE 'Very High'
    END AS charge_group,

    COUNT(*) AS total_customers,

    SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END)
    AS churned_customers,

    ROUND(
        SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END)
        * 100.0 / COUNT(*),
        2
    ) AS churn_rate

FROM telco_customers

GROUP BY charge_group

ORDER BY
    CASE charge_group
        WHEN 'Low' THEN 1
        WHEN 'Medium' THEN 2
        WHEN 'High' THEN 3
        WHEN 'Very High' THEN 4
    END;

SELECT
    Churn,

    COUNT(*) AS total_customers,

    ROUND(AVG(MonthlyCharges), 2)
    AS avg_monthly_charges,

    ROUND(AVG(TotalCharges), 2)
    AS avg_total_charges,

    ROUND(AVG(tenure), 2)
    AS avg_tenure

FROM telco_customers

GROUP BY Churn;

SELECT
    CASE
        WHEN tenure BETWEEN 0 AND 12 THEN '0-12 Months'
        WHEN tenure BETWEEN 13 AND 24 THEN '13-24 Months'
        WHEN tenure BETWEEN 25 AND 48 THEN '25-48 Months'
        WHEN tenure BETWEEN 49 AND 72 THEN '49-72 Months'
    END AS tenure_group,

    COUNT(*) AS churned_customers,

    ROUND(SUM(MonthlyCharges), 2)
    AS revenue_at_risk

FROM telco_customers

WHERE Churn = 'Yes'

GROUP BY tenure_group

ORDER BY MIN(tenure);







WITH contract_churn AS (
    SELECT
        Contract,

        COUNT(*) AS total_customers,

        SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END)
        AS churned_customers,

        ROUND(
            SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END)
            * 100.0 / COUNT(*),
            2
        ) AS churn_rate

    FROM telco_customers

    GROUP BY Contract
)

SELECT
    Contract,
    total_customers,
    churned_customers,
    churn_rate,

    RANK() OVER (
        ORDER BY churn_rate DESC
    ) AS churn_rank

FROM contract_churn;



SELECT
    customerID,
    tenure,
    Contract,
    MonthlyCharges,
    TotalCharges

FROM telco_customers

WHERE Churn = 'Yes'

AND MonthlyCharges > (
    SELECT AVG(MonthlyCharges)
    FROM telco_customers
)

ORDER BY MonthlyCharges DESC

LIMIT 20;



WITH churned_customers AS (
    SELECT
        customerID,
        tenure,
        Contract,
        MonthlyCharges,
        TotalCharges

    FROM telco_customers

    WHERE Churn = 'Yes'
),

ranked_customers AS (
    SELECT
        *,
        ROW_NUMBER() OVER (
            ORDER BY MonthlyCharges DESC
        ) AS customer_rank

    FROM churned_customers
)

SELECT *
FROM ranked_customers
WHERE customer_rank <= 10;



WITH tenure_churn AS (
    SELECT
        CASE
            WHEN tenure BETWEEN 0 AND 12 THEN '0-12 Months'
            WHEN tenure BETWEEN 13 AND 24 THEN '13-24 Months'
            WHEN tenure BETWEEN 25 AND 48 THEN '25-48 Months'
            WHEN tenure BETWEEN 49 AND 72 THEN '49-72 Months'
        END AS tenure_group,

        MIN(tenure) AS group_order,

        COUNT(*) AS total_customers,

        SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END)
        AS churned_customers,

        ROUND(
            SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END)
            * 100.0 / COUNT(*),
            2
        ) AS churn_rate

    FROM telco_customers

    GROUP BY tenure_group
),

comparison AS (
    SELECT
        tenure_group,
        total_customers,
        churned_customers,
        churn_rate,

        LAG(churn_rate) OVER (
            ORDER BY group_order
        ) AS previous_group_churn_rate

    FROM tenure_churn
)

SELECT
    tenure_group,
    total_customers,
    churned_customers,
    churn_rate,
    previous_group_churn_rate,

    ROUND(
        churn_rate - previous_group_churn_rate,
        2
    ) AS difference_from_previous_group

FROM comparison

ORDER BY
    CASE tenure_group
        WHEN '0-12 Months' THEN 1
        WHEN '13-24 Months' THEN 2
        WHEN '25-48 Months' THEN 3
        WHEN '49-72 Months' THEN 4
    END;



