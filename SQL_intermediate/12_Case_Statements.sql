-- "CASE STATEMENT"

-- mainly used for ( CATEGORIZING DATA )
-- Group the data into different categories based in certain condtions.

/*
SQL TASK
Generate a report showing the total sales for each category:
- High: If the sales higher than 50
- Medium: If the sales between 20 and 50
- Low: If the sales equal or lower than 20
Sort the result from lowest to highest.
*/

select * from orders;


SELECT
	CASE
		WHEN SALES > 50 THEN 'High'
		WHEN SALES > 20 THEN 'Medium'
		ELSE 'low'
	END AS CATEGORY,
	SUM(SALES) AS TOTAL_SALES
FROM
	ORDERS
GROUP BY
	CATEGORY
ORDER BY
	TOTAL_SALES ASC;

