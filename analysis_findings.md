# E-commerce Sales Analysis — Findings

## Executive summary

This project analyzes the Olist Brazilian E-Commerce dataset using PostgreSQL. The dataset contains 99,441 orders from 2016 to 2018.

- 96,478 orders were delivered.
- Delivered item sales totaled R$13,221,498.11. Freight is reported separately.
- Average delivered order item sales were R$137.04.
- 91.89% of delivered orders with available delivery dates arrived on time.
- Health and beauty had the highest item sales among the top 10 categories.
- Credit cards represented 78.34% of recorded payment value.
## Key findings

- **Monthly sales:** November 2017 had the highest delivered item sales, at R$987,765.37.
- **Category sales:** Health and beauty led the top 10 categories, with R$1,233,131.72 in delivered item sales.
- **Customer location:** São Paulo (SP) had the highest delivered item sales by state, at R$5,067,633.16.
- **Delivery and reviews:** Orders delivered late had an average review score of 2.57, compared with 4.29 for on-time orders.
- **Repeat customers:** 3.00% of customers with delivered orders placed more than one delivered order in the dataset.
## Definitions and limitations

- Sales figures use item prices from delivered orders. Freight is shown separately and is not included in item sales.
- Average order value here means delivered item sales divided by delivered orders.
- The repeat-customer rate is based on customers’ delivered orders in this dataset; it may not represent their full purchasing history.
- September and October 2018 have no delivered orders in the dataset. Their zero delivered sales should not be interpreted as a sales collapse.
- The dataset represents one Brazilian marketplace during a historical period. Findings may not apply to other businesses or current market conditions.