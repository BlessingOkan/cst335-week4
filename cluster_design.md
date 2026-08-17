# Cluster Design

## Overview
This document describes a simulated mini distributed storage cluster for the equipment lending data lake project.

## Nodes
This simulation uses 3 nodes, represented as folders:


'''
cluster/
  node1/
  node2/
  node3/
'''


## Replication Factor
Replication factor: 2 (each block is stored on 2 different nodes)

## How This Represents Distributed Storage Concepts
- **Blocks**: Each small CSV file (e.g., block1_loans_2025_01.csv) represents an individual data block, similar to how HDFS splits large files into blocks.
- **Nodes**: Each top-level folder (node1, node2, node3) represents a separate machine in a storage cluster.
- **Replication**: Each block is copied into 2 different node folders, so if one node fails, the data still exists on another node.

## Block-to-Node Mapping
| Block | Node1 | Node2 | Node3 |
|---|---|---|---|
| block1_loans_2025_01.csv | ✓ | ✓ | |
| block2_loans_2025_02.csv | | ✓ | ✓ |
| block3_loans_2024_12.csv | ✓ | | ✓ |