# Market Analysis Using SQL

## Project Overview

This project focuses on analyzing customer purchasing behavior, product performance, and order patterns using SQL. The analysis helps businesses understand customer preferences, identify popular products, analyze repeat purchases, and improve marketing strategies and customer satisfaction.

## Project Objectives

- Analyze product distribution across aisles and departments.
- Identify the most ordered and reordered products.
- Understand customer purchasing behavior.
- Identify peak ordering hours and days.
- Analyze customer ordering frequency.
- Understand average order size and shopping cart patterns.
- Provide meaningful business insights and recommendations.

## Tools and Technologies

- MySQL
- MySQL Workbench
- Microsoft PowerPoint
- SQL

## Dataset Description

**Database Name:** `project_orders`

The project uses five relational database tables:

| Table | Description |
|---|---|
| aisles | Product aisle information |
| departments | Product department information |
| products | Product details and classifications |
| orders | Customer order information |
| order_products_train | Ordered products, cart positions and reorder information |

## SQL Concepts Used

- SELECT and WHERE
- INNER JOIN
- GROUP BY and HAVING
- ORDER BY and LIMIT
- Aggregate Functions (COUNT, SUM, AVG)
- DISTINCT
- Subqueries
- ROUND

## Analysis Performed

1. Top 10 aisles with the highest number of products.
2. Total number of unique departments.
3. Product distribution across departments.
4. Top 10 products with the highest reorder rates.
5. Total number of unique customers.
6. Average number of days between orders for each user.
7. Peak hours of order placement.
8. Order volume by day of the week.
9. Top 10 most ordered products.
10. Number of customers ordering from each department.
11. Average number of products per order.
12. Most reordered products by department.
13. Products reordered more than once.
14. Average number of products added to the cart.
15. Order volume by hour of the day.
16. Order sizes based on product counts.
17. Reorder rate by aisle.
18. Average order size by day of the week.
19. Top 10 customers with the highest number of orders.
20. Product distribution across aisles and departments.

## Key Performance Indicators

| KPI | Result |
|---|---:|
| Total Unique Customers | 63,100 |
| Total Departments | 21 |
| Average Products per Order | 10.53 |
| Products Reordered More Than Once | 20,085 |
| Peak Ordering Hour | 10 AM |
| Orders During Peak Hour | 88,228 |
| Maximum Observed Order Size | 74 Products |

## Key Insights

- Personal Care has the highest number of products, with 6,524 products.
- Candy Chocolate is the largest named aisle, with 1,235 products, excluding the missing category.
- Banana ranks first in the most ordered products query output.
- Produce has the highest number of unique purchasing customers, with 22,303 customers.
- The highest ordering activity occurs at 10 AM.
- Day 0 records the highest order volume, with 183,939 orders.
- Customers purchase approximately 11 products per order on average.
- The top 10 customers displayed in the results have placed 100 orders each.
- Aisle ID 84 records the highest reorder rate of approximately 79.23%.

## Business Recommendations

- Maintain sufficient stock of frequently purchased products.
- Schedule marketing campaigns during peak ordering hours.
- Introduce loyalty programs for frequent customers.
- Provide personalized offers based on purchasing behavior.
- Promote frequently reordered products through targeted campaigns.
- Improve product classification by reviewing missing categories.
- Introduce product bundles to encourage larger orders.

## Project Files

- SQL Queries – Contains SQL queries for all 20 analysis questions.
- SQL Result Screenshots – Contains query execution results.
- Project Presentation – Contains project objectives, analysis, findings and recommendations.

## Data Limitations

- Product-level purchasing analysis uses the `order_products_train` table.
- Products with high reorder rates should also be evaluated based on their purchase counts.
- Some query outputs require further validation, including product order and reorder counts.
- Day-of-week values are retained as numerical codes because their weekday mapping has not been confirmed.

## Conclusion

This project demonstrates how SQL can be used to analyze customer purchasing behavior, product performance, and order trends. The findings can support better inventory management, targeted marketing, customer engagement, and data-driven business decisions.

## Author

Maniteja

Aspiring Data Analyst
