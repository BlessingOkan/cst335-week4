-- week4_queries.sql
-- Notes on partitioning and query performance:
-- The lake/loans/year=YYYY/month=MM/ folder structure lets DuckDB use "partition
-- pruning" -- when a query filters on year and/or month, DuckDB can skip reading
-- any partition folder that doesn't match, rather than scanning every CSV file
-- and filtering rows afterward. On this tiny dataset (3 files) the speed
-- difference is invisible, but at real scale (years of data, many files per
-- partition) this means the engine only touches the handful of files relevant
-- to the query instead of the entire dataset.

-- Load all lake files into one view, using hive_partitioning to automatically
-- turn the year=YYYY/month=MM folder names into queryable columns.
CREATE OR REPLACE VIEW loans AS
SELECT *
FROM read_csv('lake/loans/year=*/month=*/*.csv', hive_partitioning = true);

-- Sanity check: see everything loaded, with year/month columns pulled from folder names
SELECT * FROM loans;

-- Query 1: Loans per item category for a specific month (January 2025)
-- DuckDB only needs to read lake/loans/year=2025/month=01/ for this one.
SELECT item_category, COUNT(*) AS loan_count
FROM loans
WHERE year = 2025 AND month = 1
GROUP BY item_category
ORDER BY loan_count DESC;

-- Query 2: Total loans per campus for a specific year (2025)
-- DuckDB only needs to read the year=2025 partitions (month=01 and month=02),
-- skipping year=2024/month=12 entirely.
SELECT campus, COUNT(*) AS total_loans
FROM loans
WHERE year = 2025
GROUP BY campus
ORDER BY total_loans DESC;
