### DS 2002 Midterm AdventureWorks ETL Data Warehouse Project

This project focuses on building a small data warehouse that integrates data from multiple sources to analyze business performance.
I used the AdventureWorks MySQL database as the main data source for sales, MongoDB Atlas to store product star ratings, and a CSV file containing major U.S. holidays.
The goal was to combine these different data types into one consistent schema and use SQL queries to analyze trends like total revenue, product performance, and differences between holiday and non-holiday sales.

The workflow can be reproduced by rerunning the SQL files `Create_advrentureworks_dw.sql` to create the `adventureworks_dw` database and `Create_dim_date_adventureworks_dw.sql` to create the `dim_date` table, then running the notebook cells from top to bottom
