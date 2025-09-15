-- Loading CSVs (PostgreSQL examples)
-- 1) Ensure files are accessible to the server or use \copy from psql.
-- \copy users FROM 'data/users.csv' CSV HEADER;
-- \copy products FROM 'data/products.csv' CSV HEADER;
-- \copy events FROM 'data/events.csv' CSV HEADER;
-- \copy orders FROM 'data/orders.csv' CSV HEADER;

-- For MySQL, use:
-- LOAD DATA LOCAL INFILE 'data/users.csv' INTO TABLE users
-- FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"' LINES TERMINATED BY '\n' IGNORE 1 LINES;