# Business Sales Analytics (SQL practice project)

A small PostgreSQL / Supabase database that models customers, products and orders, with example queries that answer simple business questions.

## Tables

| Table | Purpose | Rows |
|---|---|---|
| `customers` | Who buys: name, email, city | 5 |
| `products` | What is sold: name, category, price, stock | 10 |
| `orders` | One row per order line: which customer bought which product, how many, when | 10 |

## Relationships

- One customer can have many orders (`orders.customer_id` references `customers.id`).
- One product can appear in many orders (`orders.product_id` references `products.id`).
- `orders` is the link table between customers and products (a many-to-many relationship).

## Rebuild it

Run `business-sales-schema.sql`, then `business-sales-seed.sql`, in any Postgres database or in the Supabase SQL editor.

## Example queries

### 1. How much has each customer spent?

```sql
select c.name, sum(o.quantity * p.price) as total_spent
from customers c
join orders o on o.customer_id = c.id
join products p on p.id = o.product_id
group by c.name
order by total_spent desc;
```

Result: Peter Taylor 1399.97, Maria Brown 999.97, John Smith 949.97, Alex Wilson 324.96, Sofia Davis 209.97.

### 2. Which city brings the most revenue?

```sql
select c.city, count(*) as orders, sum(o.quantity * p.price) as revenue
from customers c
join orders o on o.customer_id = c.id
join products p on p.id = o.product_id
group by c.city
order by revenue desc;
```

Result: Heraklion 1399.97 (2 orders), Athens 1274.93 (4), Thessaloniki 999.97 (2), Patras 209.97 (2).

### 3. Which products sell the most units?

```sql
select p.product_name, sum(o.quantity) as units_sold
from products p
join orders o on o.product_id = p.id
group by p.product_name
order by units_sold desc, p.product_name;
```

Result: Mouse 5, Keyboard 3, Laptop 3, Monitor 3, Headphones 2.

### 4. Which products have never been ordered?

```sql
select p.id, p.product_name
from products p
left join orders o on o.product_id = p.id
where o.id is null
order by p.id;
```

Result: product ids 6 to 10 (see the data-quality notes below).

## Data-quality notes (known issues)

- Products 6 to 10 repeat products 1 to 5 exactly, so every product exists twice and the duplicates were never ordered.
- The column `products.catagory` is misspelled (should be `category`).
- Most columns allow nulls and there are no unique constraints (for example on `customers.email`).
- There are no indexes on the foreign key columns in `orders`.

## What I would improve next

1. Remove the duplicate products and add a unique constraint on product name.
2. Rename `catagory` to `category`.
3. Add `not null` to key columns and a unique constraint on `customers.email`.
4. Add indexes on `orders.customer_id` and `orders.product_id`.
5. Add Row Level Security policies. RLS is enabled on all three tables, but the project has no policies, so API users cannot read any rows until policies are added.
