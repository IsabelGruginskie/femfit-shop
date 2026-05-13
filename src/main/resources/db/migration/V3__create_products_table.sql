CREATE TABLE products (
    id  BIGSERIAL   PRIMARY KEY,
    name    VARCHAR(100)    NOT NULL,
    description VARCHAR(255),
    price   NUMERIC(10,2)   NOT NULL,
    stock_quantity  INTEGER NOT NULL
);