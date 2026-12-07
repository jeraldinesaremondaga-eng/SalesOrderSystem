
USE sales_order_system;


CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100),
    city VARCHAR(50)
);

INSERT INTO customers VALUES
(1, 'John', 'Smith', 'john.smith@gmail.com', 'Cebu City'),
(2, 'Maria', 'Santos', 'maria.santos@gmail.com', 'Tagbilaran City'),
(3, 'David', 'Reyes', 'david.reyes@gmail.com', 'Manila'),
(4, 'Anna', 'Cruz', 'anna.cruz@gmail.com', 'Davao City'),
(5, 'Mark', 'Garcia', 'mark.garcia@gmail.com', 'Ubay');


CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    position VARCHAR(50),
    salary DECIMAL(10,2)
);

INSERT INTO employees VALUES
(1, 'James', 'Brown', 'Manager', 30000.00),
(2, 'Sarah', 'Miller', 'Sales Staff', 18000.00),
(3, 'Peter', 'Wilson', 'Cashier', 16000.00),
(4, 'Linda', 'Taylor', 'Sales Staff', 18000.00),
(5, 'Kevin', 'Anderson', 'Inventory Clerk', 17000.00);


CREATE TABLE categories (
    category_id INT PRIMARY KEY,
    category_name VARCHAR(50),
    description VARCHAR(150)
);

INSERT INTO categories VALUES
(1, 'Electronics', 'Electronic devices and gadgets'),
(2, 'Clothing', 'Clothes and apparel'),
(3, 'Food', 'Packaged food products'),
(4, 'Furniture', 'Home and office furniture'),
(5, 'Accessories', 'Personal accessories');


CREATE TABLE suppliers (
    supplier_id INT PRIMARY KEY,
    supplier_name VARCHAR(100),
    contact_number VARCHAR(20),
    city VARCHAR(50),
    email VARCHAR(100)
);

INSERT INTO suppliers VALUES
(1, 'Tech Supplies', '09171234561', 'Cebu City', 'techsupplies@gmail.com'),
(2, 'Fashion Hub', '09171234562', 'Manila', 'fashionhub@gmail.com'),
(3, 'Food Central', '09171234563', 'Tagbilaran City', 'foodcentral@gmail.com'),
(4, 'Home Essentials', '09171234564', 'Davao City', 'homeessentials@gmail.com'),
(5, 'Style Corner', '09171234565', 'Cebu City', 'stylecorner@gmail.com');


CREATE TABLE products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100),
    category_id INT,
    supplier_id INT,
    price DECIMAL(10,2),
    FOREIGN KEY (category_id) REFERENCES categories(category_id),
    FOREIGN KEY (supplier_id) REFERENCES suppliers(supplier_id)
);

INSERT INTO products VALUES
(1, 'Laptop', 1, 1, 35000.00),
(2, 'Cotton T-Shirt', 2, 2, 350.00),
(3, 'Chocolate Bar', 3, 3, 100.00),
(4, 'Office Chair', 4, 4, 2500.00),
(5, 'Wrist Watch', 5, 5, 1200.00);


CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    employee_id INT,
    order_date DATE,
    order_status VARCHAR(30),
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
    FOREIGN KEY (employee_id) REFERENCES employees(employee_id)
);

INSERT INTO orders VALUES
(1, 1, 2, '2026-11-20', 'Completed'),
(2, 2, 4, '2026-11-21', 'Pending'),
(3, 3, 2, '2026-11-22', 'Processing'),
(4, 4, 1, '2026-11-23', 'Completed'),
(5, 5, 4, '2026-11-24', 'Cancelled');


CREATE TABLE order_details (
    order_detail_id INT PRIMARY KEY,
    order_id INT,
    product_id INT,
    quantity INT,
    subtotal DECIMAL(10,2),
    FOREIGN KEY (order_id) REFERENCES orders(order_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);

INSERT INTO order_details VALUES
(1, 1, 1, 1, 35000.00),
(2, 2, 2, 2, 700.00),
(3, 3, 3, 5, 500.00),
(4, 4, 4, 1, 2500.00),
(5, 5, 5, 2, 2400.00);


CREATE TABLE payments (
    payment_id INT PRIMARY KEY,
    order_id INT,
    payment_date DATE,
    amount DECIMAL(10,2),
    payment_method VARCHAR(30),
    payment_status VARCHAR(30),
    FOREIGN KEY (order_id) REFERENCES orders(order_id)
);

INSERT INTO payments VALUES
(1, 1, '2026-11-20', 35000.00, 'Cash', 'Paid'),
(2, 2, '2026-11-21', 700.00, 'GCash', 'Paid'),
(3, 3, '2026-11-22', 500.00, 'Credit Card', 'Paid'),
(4, 4, '2026-11-23', 2500.00, 'Cash', 'Paid'),
(5, 5, '2026-11-24', 0.00, 'Not Applicable', 'Unpaid');


CREATE TABLE deliveries (
    delivery_id INT PRIMARY KEY,
    order_id INT,
    delivery_date DATE,
    delivery_address VARCHAR(150),
    delivery_status VARCHAR(30),
    FOREIGN KEY (order_id) REFERENCES orders(order_id)
);

INSERT INTO deliveries VALUES
(1, 1, '2026-11-21', 'Cebu City', 'Delivered'),
(2, 2, '2026-11-23', 'Tagbilaran City', 'Preparing'),
(3, 3, '2026-11-24', 'Manila', 'In Transit'),
(4, 4, '2026-11-24', 'Davao City', 'Delivered'),
(5, 5, '2026-11-25', 'Ubay', 'Cancelled');


CREATE TABLE inventory (
    inventory_id INT PRIMARY KEY,
    product_id INT,
    stock_quantity INT,
    reorder_level INT,
    last_updated DATE,
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);

INSERT INTO inventory VALUES
(1, 1, 20, 5, '2026-11-20'),
(2, 2, 100, 20, '2026-11-20'),
(3, 3, 200, 30, '2026-11-20'),
(4, 4, 15, 5, '2026-11-20'),
(5, 5, 50, 10, '2026-11-20');


CREATE TABLE discounts (
    discount_id INT PRIMARY KEY,
    discount_name VARCHAR(50),
    discount_percentage DECIMAL(5,2),
    start_date DATE,
    end_date DATE
);

INSERT INTO discounts VALUES
(1, 'Christmas Sale', 10.00, '2026-12-01', '2026-12-31'),
(2, 'New Customer', 5.00, '2026-11-01', '2026-12-31'),
(3, 'Black Friday', 15.00, '2026-11-25', '2026-11-30'),
(4, 'Student Discount', 8.00, '2026-11-01', '2027-01-31'),
(5, 'Special Offer', 20.00, '2026-12-10', '2026-12-20');


CREATE TABLE order_discounts (
    order_discount_id INT PRIMARY KEY,
    order_id INT,
    discount_id INT,
    discount_amount DECIMAL(10,2),
    FOREIGN KEY (order_id) REFERENCES orders(order_id),
    FOREIGN KEY (discount_id) REFERENCES discounts(discount_id)
);

INSERT INTO order_discounts VALUES
(1, 1, 1, 3500.00),
(2, 2, 2, 35.00),
(3, 3, 3, 75.00),
(4, 4, 4, 200.00),
(5, 5, 5, 480.00);


CREATE TABLE shipping_methods (
    shipping_method_id INT PRIMARY KEY,
    method_name VARCHAR(50),
    shipping_fee DECIMAL(10,2),
    estimated_days INT,
    description VARCHAR(150)
);

INSERT INTO shipping_methods VALUES
(1, 'Standard', 100.00, 5, 'Regular delivery service'),
(2, 'Express', 200.00, 2, 'Faster delivery service'),
(3, 'Same Day', 300.00, 1, 'Delivery within the same day'),
(4, 'Store Pickup', 0.00, 0, 'Customer collects the order'),
(5, 'Provincial', 150.00, 7, 'Delivery to provincial locations');


CREATE TABLE order_shipping (
    order_shipping_id INT PRIMARY KEY,
    order_id INT,
    shipping_method_id INT,
    tracking_number VARCHAR(50),
    shipping_status VARCHAR(30),
    FOREIGN KEY (order_id) REFERENCES orders(order_id),
    FOREIGN KEY (shipping_method_id) REFERENCES shipping_methods(shipping_method_id)
);

INSERT INTO order_shipping VALUES
(1, 1, 2, 'TRK1001', 'Delivered'),
(2, 2, 1, 'TRK1002', 'Preparing'),
(3, 3, 5, 'TRK1003', 'In Transit'),
(4, 4, 3, 'TRK1004', 'Delivered'),
(5, 5, 4, 'TRK1005', 'Cancelled');


CREATE TABLE returns (
    return_id INT PRIMARY KEY,
    order_id INT,
    product_id INT,
    return_date DATE,
    reason VARCHAR(150),
    return_status VARCHAR(30),
    FOREIGN KEY (order_id) REFERENCES orders(order_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);

INSERT INTO returns VALUES
(1, 1, 1, '2026-11-25', 'Defective product', 'Under Review'),
(2, 2, 2, '2026-11-26', 'Wrong size', 'Approved'),
(3, 3, 3, '2026-11-27', 'Damaged packaging', 'Pending'),
(4, 4, 4, '2026-11-28', 'Wrong item received', 'Completed'),
(5, 5, 5, '2026-11-29', 'Customer changed mind', 'Rejected');




