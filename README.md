# EX603 Unit 7 – Query Performance Optimization

## Student Information

- Student Name: [Your full name]
- Teammates: [Your teammates' names]

## Project Overview

This project focuses on improving SQL query performance
using execution plans, indexing strategies, and
SARGable query conditions on a music streaming database
containing 3,000,226 play records.

## Reports

- [Report A – Your Top Songs This Year](report_a/)
- [Report B – Top Listeners This Month](report_b/)
- [Report C – Your Recent Listening (Bonus)](report_c_bonus/)

## Performance Results

| Report | Before | After |
|---|---|---|
| Report A | 818.605 ms | 10.321 ms |
| Report B | 1445.771 ms | 911.289 ms |
| Report C | 31.385 ms | 0.117 ms |

## Optimization Strategies

- Report A: Composite covering index.
- Report B: SARGable date-range filtering.
- Report C: Reuse of the composite covering index.

## Additional Deliverables

- [Index Definitions](indexes.sql)
- [Schema Recommendation](schema_recommendation.md)

## Tools Used

- PostgreSQL 16
- pgAdmin 4
- GitHub
- EXPLAIN (ANALYZE, BUFFERS)
