# Sales Analytics using PostgreSQL

This project is an exploration of sales data using PostgreSQL. I have been writing SQL queries to understand different parts of the business, including revenue, order fulfilment, customer behaviour, product performance, promotions, and returns.

I wanted to use the data to answer practical business questions rather than only report total sales. For example: which sales channels generate more revenue, where orders are getting delayed or cancelled, which customer groups are more valuable, and whether promotions are actually improving order value.

The project currently focuses on SQL analysis. Building a Power BI report is a planned next step; the dashboard has not been completed yet.

## Tools

- **PostgreSQL** – querying and analysing the data
- **DBeaver** – writing and running SQL queries
- **Git and GitHub** – version control and documentation
- **Power BI** – planned for the visualisation stage

## Project structure

The SQL scripts are organised by the business area they explore.

```text
Sales-Analytics-Project/
│
├── SQL/
│   ├── FR01_Sales_Revenue/
│   ├── FR02_Order_Operations/
│   ├── FR03_Customer_Analytics/
│   ├── FR04_Product_Analytics/
│   └── FR05_Promotions_Returns/
│
├── PowerBI/                 # Planned; dashboard not completed yet
│
└── README.md
```

The folder names above are suggested organisation. They can be adjusted to match the names used in the repository.

## What I analysed

### 1. Sales and revenue

These queries look at revenue trends and sales performance across channels and regions.

- Month-over-month and year-over-year revenue
- Average order value and order volume by channel
- Regional revenue leaders and laggards
- Revenue impact of cancellations and discounts

### 2. Order operations

This section looks at order progress and fulfilment performance.

- Order status funnel
- Time taken at different stages of the order process
- Shipment status distribution
- Conversion rate analysis

### 3. Customer analytics

These queries explore customer value, retention, and acquisition.

- RFM segmentation using recency, frequency, and monetary value
- Customer lifetime value (CLV)
- Cohort-based customer retention
- Dealer credit analysis
- Channel-wise customer acquisition

### 4. Product and pricing analytics

This section focuses on product performance and pricing.

- Revenue and performance by product category
- Top-performing parts
- OEM vs. non-OEM product comparison
- Effect of price changes on sales

### 5. Promotions, returns, and refunds

These queries examine how promotions perform and how returns affect sales.

- Promotion redemption rate and average discount depth
- Promoted vs. non-promoted order value and volume
- Return rate by category and sales channel
- Refund amount and refund rate
- Common return reasons and their association with products and channels

## SQL concepts used

The scripts use PostgreSQL features including:

- Common Table Expressions (CTEs)
- Joins across related tables
- Aggregate functions and conditional aggregation using `FILTER`
- Window functions such as `LAG`, `NTILE`, and running totals
- Date functions and date-based grouping
- `CASE` expressions and `NULLIF`
- `GROUPING SETS`
- `generate_series`
- Recursive CTEs for hierarchical analysis

## Current progress

- [x] SQL analysis queries written for five business areas
- [x] Queries covering sales, orders, customers, products, promotions, and returns
- [ ] Review and validate query results and business definitions
- [ ] Build the Power BI report
- [ ] Add dashboard screenshots and document key findings

## Notes

The SQL scripts include analysis queries as well as some exploratory statements used while working with the data. The queries and metric definitions may be refined as the project develops.

This is an ongoing project. I will update the repository as I continue validating the analysis and work on the visualisation stage.
