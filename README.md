## Project Overview

This project builds an ELT-style analytics pipeline that transforms raw e-commerce
event data into clean staging tables, aggregated fact tables, and standardized
business metrics such as conversion rate and AOV.

## Data Source
- Dataset: E-commerce behavior data (Kaggle)
- Events include: view, cart, remove_from_cart, purchase
- Data is sampled locally for development purposes

## Pipeline Architecture

raw_events
→ stg_events
→ fact_daily_product
→ metrics_daily_product

- Raw: original event logs (immutable)
- Staging: cleaned and standardized events
- Fact: daily × product aggregates
- Metrics: business-defined KPIs

## Fact Table Design

Table: fact_daily_product

Grain:
- One row per product per day

Key fields:
- viewers: distinct users who viewed the product
- purchasers: distinct users with positive purchase events
- gross_revenue: sum of positive purchase prices

## Metrics Definition

- Conversion Rate = purchasers / viewers
- AOV (Average Order Value) = gross revenue / purchasers

Refunds:
- Negative purchase prices are treated as refunds
- Refund amounts are tracked separately and excluded from AOV

## Validation & Assumptions

- Division-by-zero is handled explicitly
- Metrics are undefined (NULL) when denominators are zero
- remove_from_cart events are excluded from core metrics

## Tech Stack

- PostgreSQL
- Docker
- SQL
- VS Code
