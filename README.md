## Live Dashboard

[Open Dashboard](https://ecommerce-sales-analysis-bmvc2kqum3xsdg3hzsj3k5.streamlit.app/)

# E-commerce Sales Analysis in SQL

An end-to-end analysis of the Olist Brazilian E-Commerce dataset using PostgreSQL and a Streamlit dashboard.

## Dataset

Source: [Olist Brazilian E-Commerce Public Dataset](https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce), 2016–2018. Raw CSV files are downloaded separately and stored locally under `data/raw/archive/`.

## Workflow

1. Create raw tables with `01_create_raw_tables.sql` and import the source CSVs with psql `\copy`.
2. Profile the data with `02_profile_raw_data.sql`.
3. Create clean tables with `03_create_clean_tables.sql`.
4. Compare row counts with `04_validate_clean_tables.sql`.
5. Analyze sales with `05_sales_analysis.sql`.
6. Explore the dashboard using the exported summaries in the CSV files at the repository root.

## Key results

- Total orders: 99,441
- Delivered orders: 96,478
- Delivered item sales: R$13,221,498.11
- Average delivered order item value: R$137.04
- On-time delivery rate: 91.89% among delivered orders with available dates

## Run the dashboard

From the project folder, install dependencies and start Streamlit.

```text
python -m pip install -r requirements.txt
python -m streamlit run app.py
```

## Reports

- `analysis_findings.md` contains findings and limitations.
- `data_inventory.md` records data profiling notes.
- `project_brief.md` describes the project scope.

## Limitations

Sales use item prices for delivered orders. Freight is reported separately. The dashboard uses saved SQL summaries. The dataset represents historical marketplace activity.

