

--Seleção das tabelas: 
select * from products;
select * from etl_runs;
select * from price_history;


--Seleção  da tabela do  historico de preço:Consultando o etl_run
select price_history.id as historico_preco_id , 
etl_runs.started_at as inicando_tempo,
etl_runs.finished_at as finalizando_tempo,
etl_runs.status 
from price_history
Inner join etl_runs on price_history.etl_run_id  = etl_runs.id;



---Seleção da tabela historico de preço: consultando o products
select * from price_history;
select * from products;

select 
price_history.price as preco_produto,
price_history.collected_at as  colecao_preco_historico,
price_history.product_id as produtos_colecao,
products.item_id  as categoria_produto_item,
products.condition as produto_condicao,
products.title as titulo_produto
from  price_history
inner join products on price_history.product_id = products.id;


--Junção das duas tabelas no historico de preço:

select 
price_history.price as preco_historico,
products.item_id as item_produto,
products.title as tiulo_produto,
products.category_id as categoria_produto,
products.condition as condicao_produto,
etl_runs.started_at as etl_runs_inicializando_tempo,
etl_runs.finished_at as etl_runs_finalizando_tempo,
etl_runs.records_collected as etl_runs_records_colecao,
etl_runs.status  as elt_runs_status_preco
from price_history
inner join products on price_history.product_id = products.id
inner join etl_runs on price_history.etl_run_id = etl_runs.id;


--Seleção com join: 