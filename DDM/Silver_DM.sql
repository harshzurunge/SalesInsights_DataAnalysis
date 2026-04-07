-- Customer Table
ALTER TABLE dbo.silver_customers
ALTER COLUMN customer_name
ADD MASKED WITH (FUNCTION = 'partial(2,"***",0)');

ALTER TABLE dbo.silver_customers
ALTER COLUMN customer_type
ADD MASKED WITH (FUNCTION = 'partial(2,"***",0)');

-- Date Table
ALTER TABLE dbo.silver_date
ALTER COLUMN date_id
ADD MASKED WITH (FUNCTION = 'default()')


-- Products Table
ALTER TABLE dbo.silver_products
ALTER COLUMN product_type
ADD MASKED WITH (FUNCTION = 'partial(2,"***",0)');


-- Markets Table
ALTER TABLE dbo.silver_markets
ALTER COLUMN market_name
ADD MASKED WITH (FUNCTION = 'partial(2,"***",0)');

ALTER TABLE dbo.silver_markets
ALTER COLUMN market_zone
ADD MASKED WITH (FUNCTION = 'partial(2,"***",0)');


--Transactions Table
ALTER TABLE dbo.silver_transactions
ALTER COLUMN sales_quantity
ADD MASKED WITH (FUNCTION = 'default()');

ALTER TABLE dbo.silver_transactions
ALTER COLUMN total_sales_amount
ADD MASKED WITH (FUNCTION = 'default()');
