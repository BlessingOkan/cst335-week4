# CST335 Week 4 — Simulating Distributed Storage and a Data Lake Layout

## Overview
This project is a small, laptop-friendly simulation of a distributed storage cluster and a partitioned data lake, built around a mini "equipment lending" dataset (loan_id, loan_date, campus, item_category). It demonstrates blocks, replication, node failure/recovery, and time-based partitioning for analytics, using only the local filesystem and DuckDB.

## Cluster Layout Summary
- 3 nodes: node1, node2 (later renamed to node2_failed), node3
- Replication factor: 2 (every block is stored on exactly 2 of the 3 nodes)
- Blocks: block1_loans_2025_01.csv, block2_loans_2025_02.csv, block3_loans_2024_12.csv
- Block-to-node mapping is documented in cluster_design.md
- Node failure and recovery (renaming node2 to node2_failed and restoring its blocks into node2_replacement) is documented in failure_simulation.md

## Lake Layout Summary
Loan data is partitioned by year and month:
lake/
  loans/
    year=2024/month=12/loans_2024_12.csv
    year=2025/month=01/loans_2025_01.csv
    year=2025/month=02/loans_2025_02.csv

This layout is explained in lake_design.md, including how it supports date-based queries and lets an analytics engine skip irrelevant partitions.

## How to Reproduce This Simulation

View the folder structure: open this project folder in VS Code, or run "find . -not -path '*/.git*'" in the terminal from the project root.

Run the DuckDB queries:
cd cst335-week
duckdb < week4_queries.sql

This loads all lake CSVs into a view (using hive partitioning to pull year/month from folder names) and runs two queries: loans per item category for January 2025, and total loans per campus for 2025.

## AI Assistance
AI assistance: I used a chat-based AI assistant (Claude) to help plan the folder structure, draft the SQL queries, and help phrase the explanations in cluster_design.md, failure_simulation.md, lake_design.md, and integrity_reflection.md. I reviewed, ran, and verified every command and query myself before including it here.
