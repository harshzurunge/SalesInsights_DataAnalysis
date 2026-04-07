-- Customer Table
ALTER TABLE dbo.gold_customers
ALTER COLUMN customer_name
ADD MASKED WITH (FUNCTION = 'partial(2,"***",0)');


-- Products Table
ALTER TABLE dbo.gold_products
ALTER COLUMN product_type
ADD MASKED WITH (FUNCTION = 'partial(2,"***",0)');


-- Markets Table
ALTER TABLE dbo.gold_markets
ALTER COLUMN market_name
ADD MASKED WITH (FUNCTION = 'partial(2,"***",0)');

ALTER TABLE dbo.gold_markets
ALTER COLUMN market_zone
ADD MASKED WITH (FUNCTION = 'default()');


-- Transaction Table
ALTER TABLE dbo.gold_transactions
ALTER COLUMN selling_price
ADD MASKED WITH (FUNCTION = 'default()');

ALTER TABLE dbo.gold_transactions
ALTER COLUMN cost_price
ADD MASKED WITH (FUNCTION = 'default()');

ALTER TABLE dbo.gold_transactions
ALTER COLUMN profit
ADD MASKED WITH (FUNCTION = 'default()');

ALTER TABLE dbo.gold_transactions
ALTER COLUMN total_profit
ADD MASKED WITH (FUNCTION = 'default()');

ALTER TABLE dbo.gold_transactions
ALTER COLUMN total_cost
ADD MASKED WITH (FUNCTION = 'default()');

ALTER TABLE dbo.gold_transactions
ALTER COLUMN total_sales_amount
ADD MASKED WITH (FUNCTION = 'default()');

ALTER TABLE dbo.gold_transactions
ALTER COLUMN profit_percentage
ADD MASKED WITH (FUNCTION = 'default()');


-- GRANT UNMASK TO [rrathod1@parkar.in];
-- REVOKE UNMASK TO [rrathod1@parkar.in];

-- GRANT UNMASK TO [Contributor];
-- GRANT UNMASK TO [Member];