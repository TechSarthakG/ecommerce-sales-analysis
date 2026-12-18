from pathlib import Path

import pandas as pd
import plotly.express as px
import streamlit as st

st.set_page_config(page_title="E-commerce Sales Analysis", page_icon="🛒", layout="wide")

data_dir = Path(__file__).parent / "data" / "dashboard"
summary = pd.read_csv(data_dir / "sales_summary.csv").iloc[0]
monthly = pd.read_csv(data_dir / "monthly_sales.csv")
categories = pd.read_csv(data_dir / "category_sales.csv")
states = pd.read_csv(data_dir / "state_sales.csv")
delivery = pd.read_csv(data_dir / "delivery_summary.csv").iloc[0]

monthly["sales_month"] = pd.to_datetime(monthly["sales_month"])
monthly["year"] = monthly["sales_month"].dt.year

st.title("🛒 E-commerce Sales Analysis")
st.write("Olist Brazilian E-Commerce Sales Dashboard")
st.subheader("Overall delivered sales")
col1, col2, col3 = st.columns(3)
col1.metric("Delivered orders", f"{int(summary['delivered_orders']):,}")
col2.metric("Item sales", f"R${summary['item_sales_brl']:,.2f}")
col3.metric("Average order value", f"R${summary['average_order_value_brl']:,.2f}")

st.subheader("Monthly sales")
year = st.selectbox("Select year", ["All years"] + sorted(monthly["year"].unique().tolist()))
filtered = monthly if year == "All years" else monthly[monthly["year"] == year]
fig = px.line(filtered, x="sales_month", y="item_sales_brl", labels={"sales_month": "Month", "item_sales_brl": "Sales (BRL)"})
st.plotly_chart(fig, use_container_width=True, key="monthly_sales")

st.subheader("Top 10 product categories")
fig = px.bar(categories, x="item_sales_brl", y="product_category", orientation="h", labels={"item_sales_brl": "Sales (BRL)", "product_category": "Category"})
fig.update_yaxes(categoryorder="total ascending")
st.plotly_chart(fig, use_container_width=True, key="category_sales")

st.subheader("Sales by customer state")
fig = px.bar(states.head(10), x="customer_state", y="item_sales_brl", labels={"customer_state": "State", "item_sales_brl": "Sales (BRL)"})
st.plotly_chart(fig, use_container_width=True, key="state_sales")

st.subheader("Delivery performance")
on_time_rate = delivery["on_time_orders"] / delivery["orders_with_delivery_dates"] * 100
col1, col2, col3 = st.columns(3)
col1.metric("Average delivery days", f"{delivery['average_delivery_days']:.2f}")
col2.metric("On-time rate", f"{on_time_rate:.2f}%")
col3.metric("Late orders", f"{int(delivery['late_orders']):,}")
