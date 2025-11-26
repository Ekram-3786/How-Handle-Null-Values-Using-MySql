		# HOW TO HANDLE NULL VALUE IN DATA
/*
| Purpose                | Example                      |
| ---------------------- | ---------------------------- |
| Convert AVG to integer | `CAST(AVG(age) AS INT)`      |
| Convert text to number | `CAST('45' AS UNSIGNED)`     |
| Convert text to date   | `CAST('2024-02-01' AS DATE)` |
| Clean decimals         | `CAST(22.5 AS INT)`          |
| Fix sorting            | `CAST(col AS INT)`           |
*/

use analyst;
select * ,
ifnull(age,"Null") Show_Null,      #  IFNULL() use To convert NULL into a readable value
ifnull(Gender,"Null") Show_Null,
avg(age) over()as Avg_Age_In_Float,			# OVER() use to Perform calculations across rows WITHOUT using GROUP BY
avg(coalesce(age,0)) over() as Avg_Age_Without_Null,     # COALESCE() use To replace NULL values (like IFNULL)
coalesce(age,0) as Age_Without_Null_Value,
		  # CAST() use To convert data type (string → int, float → int, date → string, etc.)
cast(avg(coalesce(age,0)) over() as signed) as Avg_Age_Without_Null, 
coalesce(Age,cast(avg(coalesce(age,0)) over() as signed)) as Age_With_Avg,     # Filling with Mean/Average 
coalesce(Gender,"M") as New_Gender
from nullvalue;

