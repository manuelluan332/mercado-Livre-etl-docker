
--Tabela etl_runs:
create table if not exists etl_runs(
    etl_run_id  SERIAL PRIMARY KEY,
    started_at TIMESTAMP,
    finished_at  TIMESTAMP,
    records_collected  INT,
    status  VARCHAR(255)
);



-- Tabela products:
create table if not exists products(
    produtcts_id SERIAL PRIMARY KEY ,
    item_id  varchar(30),
    title  TEXT,
    seller_id  BIGINT,
    category_id  VARCHAR(255),
    condition VARCHAR(255),
    permalink TEXT
);



-- Tabela Price_history:
CREATE TABLE IF NOT EXISTS Price_history(
    id INT,
    product_fk  INT NOT NULL,
    etl_run_fk INT NOT NULL,
    price NUMERIC(12,2),
    currency_id  VARCHAR(3),
    collect_at TIMESTAMP,
    CONSTRAINT fk_product_id  FOREIGN Key (product_fk) REFERENCES  products (produtcts_id),
    CONSTRAINT fk_etl_run_id  FOREIGN Key (etl_run_fk) REFERENCES  etl_runs  (etl_run_id)

);

