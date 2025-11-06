USE bank_data;

SHOW TABLES;

SELECT * FROM account_info;


SELECT number_of_loans, COUNT(*) AS number_of_clients
 FROM (SELECT *, 
  CASE 
    WHEN personal_loan = 'no' AND housing_loan = 'no' THEN "0"
    WHEN personal_loan = 'yes' AND housing_loan = 'yes' THEN "2"
    ELSE "1"
  END AS number_of_loans
FROM account_info) AS loans
GROUP BY number_of_loans
ORDER BY number_of_loans ASC;

CREATE TEMPORARY TABLE above_average_balance AS
SELECT * 
FROM account_info
WHERE balance >=
		(SELECT AVG(balance) AS average_balance
		FROM account_info);
        
SELECT * FROM above_average_balance;

SELECT number_of_loans, COUNT(*) AS number_of_clients
 FROM (SELECT *, 
  CASE 
    WHEN personal_loan = 'no' AND housing_loan = 'no' THEN "0"
    WHEN personal_loan = 'yes' AND housing_loan = 'yes' THEN "2"
    ELSE "1"
  END AS number_of_loans
FROM above_average_balance) AS loans
GROUP BY number_of_loans
ORDER BY number_of_loans ASC;

SELECT 
  personal_loan, 
  housing_loan, 
  COUNT(*) AS num_clients
FROM account_info
GROUP BY personal_loan, housing_loan;


SELECT
  MIN(balance) AS min_balance,
  MAX(balance) AS max_balance,
  AVG(balance) AS avg_balance,
  STDDEV(balance) AS stddev_balance
FROM account_info;

SELECT
  CASE
    WHEN balance < 0 THEN "0_Negative balance"
	WHEN balance < 25000 THEN '1_Under 25k'
    WHEN balance >= 25000 AND balance < 50000 THEN '2_25k-50k'
    WHEN balance >= 50000 AND balance < 75000 THEN '3_50k-75k'
    WHEN balance >= 75000 THEN '4_Above 75k'
    ELSE 'Unknown'
  END AS balance_range,
  COUNT(*) AS num_clients
FROM account_info
GROUP BY balance_range
ORDER BY balance_range ASC;


SELECT * FROM bank_full;

SELECT 
	CASE
		WHEN balance < 0 THEN "0_Negative balance"
		WHEN balance < 25000 THEN '1_Under 25k'
		WHEN balance >= 25000 AND balance < 50000 THEN '2_25k-50k'
		WHEN balance >= 50000 AND balance < 75000 THEN '3_50k-75k'
		WHEN balance >= 75000 THEN '4_Above 75k'
    ELSE 'Unknown'
  END AS balance_range,
  COUNT(*) AS num_clients
FROM bank_full
WHERE y = "yes"
GROUP BY balance_range
ORDER BY balance_range ASC;

SELECT 
	CASE
		WHEN balance < 0 THEN "0_Negative balance"
		WHEN balance < 25000 THEN '1_Under 25k'
		WHEN balance >= 25000 AND balance < 50000 THEN '2_25k-50k'
		WHEN balance >= 50000 AND balance < 75000 THEN '3_50k-75k'
		WHEN balance >= 75000 THEN '4_Above 75k'
    ELSE 'Unknown'
  END AS balance_range,
  COUNT(*) AS num_clients
FROM bank_full
WHERE y = "no"
GROUP BY balance_range
ORDER BY balance_range ASC;

USE bank_data;
SELECT * FROM bank_full;

SELECT `default`, personal_loan, housing_loan, COUNT(*) 
FROM account_info a
JOIN campaign c
ON a.client_id = c.client_id
GROUP BY personal_loan, housing_loan, `default`;

SELECT 
  loan, 
  housing, 
  COUNT(*) AS num_clients
FROM bank_full
WHERE y = "yes"
GROUP BY loan, housing;

SELECT 
  loan, 
  housing, 
  COUNT(*) AS num_clients
FROM bank_full
GROUP BY loan, housing;

SELECT 
  loan, 
  housing, 
  COUNT(*) AS num_clients
FROM bank_full
WHERE y = "no"
GROUP BY loan, housing;
