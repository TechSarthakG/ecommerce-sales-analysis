# E-commerce Sales Analysis in SQL

## Objective
Analyze the Olist Brazilian E-Commerce dataset using PostgreSQL to understand sales performance, product categories, customer behavior, payments, delivery, and reviews.

## Dataset
Brazilian E-Commerce Public Dataset by Olist, hosted on Kaggle. The data covers orders placed from 2016 to 2018.

## Tools
- PostgreSQL
- SQL: JOINs, CTEs, and window functions
- Dashboard tool: to be selected

## Audience
A business stakeholder who wants to understand ecommerce performance and identify areas for improvement.

## Deliverables
- PostgreSQL database with raw and cleaned data
- Data quality and cleaning notes
- SQL analysis scripts
- Dashboard
- EDA report with findings and recommendations

## Business questions
1. How do order volume and sales change month by month?
2. Which product categories generate the most sales?
3. Which payment methods are most common?
4. How long do orders take to reach customers?
5. What share of orders arrive later than estimated?
6. How are delivery outcomes related to review scores?
7. Which Brazilian states have the most customers and orders?

## Initial scope and metric definitions
- **Analysis period:** all dates available in the dataset.
- **Geography:** Brazil, with state-level comparisons where appropriate.
- **Sales measure:** item price, with freight shown separately.
- **Order volume:** count distinct orders, not item rows.
- **Delivery delay:** actual delivery date later than estimated delivery date.
- **Missing data:** measure and document missingness before deciding whether to exclude records.
- **Repeat customers:** analyze only if the dataset's customer identifiers support a reliable definition.

These are draft definitions. Confirm them after inspecting the actual data.

## Limitations
This dataset represents one Brazilian marketplace over a historical period. Findings should not be generalized to all ecommerce businesses or treated as current market performance.
