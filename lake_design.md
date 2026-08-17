# Lake Design

## Overview
This document describes the partitioned data lake layout for loan records, organized by year and month.

## Partition Structure
lake/
  loans/
    year=2024/
      month=12/
        loans_2024_12.csv
    year=2025/
      month=01/
        loans_2025_01.csv
      month=02/
        loans_2025_02.csv

## How This Supports Date-Based Queries
Partitioning by year=YYYY/month=MM means loan data is physically grouped by time period on disk. A query asking for "loans in January 2025" only needs to read the year=2025/month=01/ folder, it doesn't have to open or scan the December 2024 or February 2025 files at all.

## How This Helps an Analytics Engine Skip Irrelevant Data
This is called partition pruning. An engine like DuckDB can look at the folder path itself (year=2025/month=01) and determine, before reading any file contents, which partitions are relevant to a query's WHERE clause. Partitions that don't match are skipped entirely rather than scanned and filtered afterward. At small scale (a few CSVs) this saves almost no time, but at real-world scale, years of data, millions of rows, skipping irrelevant partitions is the difference between scanning gigabytes and scanning terabytes.
