# Fresh Marts Sales and Stockout Analysis

## Project Overview

Fresh Marts is a South African retail chain with stores across different provinces and store formats. This project analyses store transactions, store information, and stockout records to understand sales performance and identify factors affecting revenue.

The project combines transaction data with store and stockout data to create a complete view of how customers shop, how stores perform, and how stock availability affects sales.

*Live Dashboard:* https://fresh-marts-pulse.base44.app

## Business Problem

Fresh Marts needs to understand why some stores perform better than others and whether stockouts are causing lost sales. Management also needs to know which customers spend the most, when customers shop, and how nearby competitors affect store performance.

Without this analysis, decisions about stock replenishment, staffing, loyalty programmes, and store support would be based on guesswork instead of data.

## Project Aim

The aim of this project is to:

- Measure total sales, number of transactions, and average basket value
- Compare performance across stores, provinces, and store formats
- Identify how stockouts affect sales and transactions
- Compare loyalty members with non-loyalty customers
- Analyse weekend versus weekday shopping behaviour
- Identify stores that need operational support

## Analysis Focus

The analysis focuses on:

- *Sales performance:* Total sales, average basket value, basket size, and basket value tiers
- *Customer behaviour:* Loyalty members versus non-loyalty customers, known customers versus guests, and payment methods
- *Shopping patterns:* Weekend versus weekday sales, monthly trends, and quarterly trends
- *Store performance:* Store size, store age, province, store format, and nearby competitors
- *Stockouts:* Stockout frequency, duration, severity, category, reasons, and sales on stockout days

## Data Used

The project uses three main tables:

- *Transactions:* Transaction date, customer, number of items, basket value, loyalty status, and payment method
- *Stores:* Store name, province, format, floor area, opened year, region manager, and competitor status
- *Stockouts:* Store, date, product category, duration in hours, and stockout notes

## Tools Used

- *Databricks:* Data storage, exploration, and preparation
- *SQL:* Joining tables, aggregations, and CASE statements to create analysis categories such as basket size, loyalty segment, day type, store size, and stockout severity
- *Microsoft Excel:* PivotTables, charts, slicers, and dashboard reporting
- *Base44:* Building and publishing the live interactive dashboard
- *GitHub:* Project documentation and portfolio presentation
