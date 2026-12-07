# Sales Order System

A simple MySQL database for managing customers, products, orders, payments, and deliveries.

## File

- `SaleOrderSystem.sql` – creates all tables and inserts sample data.

## How to Use

1. Open MySQL (Workbench, phpMyAdmin, or command line).
2. Create the database:
   ```sql
   CREATE DATABASE sales_order_system;
   ```
3. Run `SaleOrderSystem.sql`.

## Tables

| Table | Description |
|-------|-------------|
| `customers` | Customer information |
| `employees` | Employee records and positions |
| `categories` | Product categories |
| `suppliers` | Supplier contact details |
| `products` | Products with price, category, and supplier |
| `orders` | Customer orders handled by employees |
| `order_details` | Products, quantity, and subtotal per order |
| `payments` | Payment records for orders |
| `deliveries` | Delivery date, address, and status |
| `inventory` | Stock quantity and reorder level |
| `discounts` | Discount names, percentages, and dates |
| `order_discounts` | Discounts applied to orders |
| `shipping_methods` | Shipping options and fees |
| `order_shipping` | Shipping method and tracking per order |
| `returns` | Returned products and reasons |

## Sample Query

```sql
SELECT o.order_id, c.first_name, c.last_name, o.order_status
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id;
```
