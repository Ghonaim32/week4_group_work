USE bank;

WITH cte_issued_cards AS (
			SELECT DATE_FORMAT(CONVERT(LEFT(issued, 6), DATE), "%m-%Y") AS issued_date,
				COUNT(*) AS n_cards
			FROM card
            GROUP BY issued_date
)
SELECT *
FROM cte_issued_cards
WHERE n_cards > 35;

-- Using window function
USE bank;

SELECT AVG(amount) FROM loan;

SELECT *,
	AVG(amount) OVER() AS avg_amount
    FROM loan;
    
    
SELECT *,
	AVG(amount) OVER(PARTITION BY status) AS avg_amount
FROM loan;

SELECT *,
	ROW_NUMBER() OVER(PARTITION BY status ORDER BY date) AS loan_per_status
FROM loan;

WITH cte_number_of_loans AS (SELECT *,
	ROW_NUMBER() OVER(PARTITION BY status ORDER BY date) AS loan_per_status
    FROM loan)
SELECT * FROM cte_number_of_loans
	WHERE loan_per_status = 1;