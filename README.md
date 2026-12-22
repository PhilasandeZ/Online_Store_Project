# Online Store Project

A SQL Server project that models a small online store and answers business questions about customers, orders and products. It practises joins, aggregation and filtering, using a layered (bronze, silver, gold) structure.

**Tools:** SQL Server Express, SQL Server Management Studio (SSMS), T-SQL

## Data

| File | Rows | Columns |
|---|---|---|
| `customers.csv` | 3 | CustomerID, CustomerName, Email |
| `orders.csv` | 3 | OrderID, CustomerID, OrderDate |
| `order_details.csv` | 4 | OrderDetailID, OrderID, ProductID, Quantity |
| `products.csv` | 4 | ProductID, ProductName, Price, CategoryID |
| `categories.csv` | 3 | CategoryID, CategoryName |

```mermaid
erDiagram
    customers ||--o{ orders : places
    orders ||--|{ order_details : contains
    products ||--o{ order_details : "appears in"
    categories ||--o{ products : groups
```

## Layers

- **Bronze:** raw data loaded from the CSV files.
- **Silver:** copies of the tables used for cleaning (removing blank rows) and querying.
- **Gold:** the business queries. A `gold` schema is created, but the queries currently read straight from `silver` and are not saved as views.

## How to run

1. In SSMS, run the database and schema statements in `Bronze Layer Script.sql`.
2. Import each CSV file into a `bronze` table with the same name.
3. Copy the tables into `silver`:

```sql
SELECT * INTO silver.customers     FROM bronze.customers;
SELECT * INTO silver.orders        FROM bronze.orders;
SELECT * INTO silver.order_details FROM bronze.order_details;
SELECT * INTO silver.products      FROM bronze.products;
SELECT * INTO silver.categories    FROM bronze.categories;
```

4. Run the cleaning blocks in `Bronze Layer Script.sql` **one at a time**. Each block declares `@sql`, so running them all in one batch causes an error.
5. Run the queries in `Gold Layer.sql`.

The cleaning step uses `STRING_AGG`, which needs SQL Server 2017 or later.

## Questions and results

| Question | Technique | Result |
|---|---|---|
| All orders with customer names | INNER JOIN | 3 orders ([screenshot](INNER%20JOIN.png)) |
| All customers, with or without orders | LEFT JOIN | David Brown has no orders ([screenshot](LEFT%20JOIN.png)) |
| All orders, even without customer details | RIGHT JOIN | 3 orders, all matched to a customer ([screenshot](RIGHT%20JOIN.png)) |
| All customers and all orders | FULL OUTER JOIN | 4 rows ([screenshot](FULL%20OUTER%20JOIN.png)) |
| Total spent by each customer | SUM, GROUP BY | John Smith R29 500, Mary Jones R2 500 ([screenshot](Total%20spent%20by%20each%20customer.png)) |
| Most expensive product ordered | TOP, ORDER BY | Laptop, R12 000 ([screenshot](Most%20Expensive%20Product.png)) |
| Two cheapest products ordered | TOP, ORDER BY | T-Shirt R300, Desk R2 500 ([screenshot](2%20Cheapest%20Products.png)) |
| Customers who spent more than R10 000 | GROUP BY, HAVING | John Smith, R29 500 ([screenshot](Greater%20than%2010K.png)) |

## Possible improvements

- Add a script that creates and loads the bronze and silver tables.
- Include `order_details` in the blank-row cleaning.
- Add primary and foreign keys.
- Save the gold queries as views in the `gold` schema.
- Group total spend by `CustomerID` as well as name, so customers who share a name stay separate.
- Use `DISTINCT` in the cheapest products query, so a product ordered twice is not listed twice.# Online_Store_Project