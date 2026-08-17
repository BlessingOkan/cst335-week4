# Failure Simulation

## Simulated Failure
Node `node2` was simulated as failed by renaming it to `node2_failed`.

## Blocks Lost on node2
- block1_loans_2025_01.csv
- block2_loans_2025_02.csv

## Why the Data Survived
Because the replication factor is 2, each block on node2 had a second copy on another node:
- block1_loans_2025_01.csv → surviving copy on **node1**
- block2_loans_2025_02.csv → surviving copy on **node3**

No data was permanently lost. The cluster could still serve both blocks from the surviving nodes even while node2 was down.

## Recovery Steps
1. Created a new folder `node2_replacement` to stand in for the failed node.
2. Copied `block1_loans_2025_01.csv` from `node1` into `node2_replacement`.
3. Copied `block2_loans_2025_02.csv` from `node3` into `node2_replacement`.
4. Verified `node2_replacement` now holds the same two blocks node2 originally had, restoring the replication factor of 2 for both blocks.

## Takeaway
This mirrors how real distributed storage systems (e.g., HDFS) work: when a node fails, the system detects which blocks dropped below their target replication factor and automatically re-replicates them from surviving copies onto a healthy node, rather than losing data or waiting for manual recovery.