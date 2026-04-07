-- Customer Table
ALTER TABLE dbo.bronze_customers
ALTER COLUMN custmer_name
ADD MASKED WITH (FUNCTION = 'partial(2,"***",0)');

ALTER TABLE dbo.bronze_customers
ALTER COLUMN customer_type
ADD MASKED WITH (FUNCTION = 'partial(2,"***",0)');


-- Date Table
ALTER TABLE dbo.bronze_date
ALTER COLUMN date
ADD MASKED WITH (FUNCTION = 'default()');


-- Markets Table
ALTER TABLE dbo.bronze_markets
ALTER COLUMN markets_name
ADD MASKED WITH (FUNCTION = 'partial(2,"***",0)');

ALTER TABLE dbo.bronze_markets
ALTER COLUMN zone
ADD MASKED WITH (FUNCTION = 'partial(2,"***",0)');


-- Products Table
ALTER TABLE dbo.bronze_products
ALTER COLUMN product_type
ADD MASKED WITH (FUNCTION = 'partial(2,"***",0)');

-- Tranasctions Table
ALTER TABLE dbo.bronze_transactions
ALTER COLUMN sales_qty
ADD MASKED WITH (FUNCTION = 'default()');

ALTER TABLE dbo.bronze_transactions
ALTER COLUMN sales_amount
ADD MASKED WITH (FUNCTION = 'default()');

ALTER TABLE dbo.bronze_transactions
ALTER COLUMN order_date
ADD MASKED WITH (FUNCTION = 'default()');
