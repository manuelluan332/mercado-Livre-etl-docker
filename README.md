# Engenharia de Dados Aplicada ao E-commerce: Pipeline ETL para Monitoramento de Preços no Mercado Livre

## Objetivo do Projeto:

Projeto focado na área de **Engenharia de Dados**, na qual consiste em criar um Pipeline ETL(Extract, Transform e Loard) com o  python, docker(para distribuição , padronização e criação de  containers personalizados) e o  PostgreSQL para armazenamento dos dados.A infraestrura  consome  as informações de  anúncios de propagandas de notebook em tempo real.

## Arquitetura: 
 Nessa demonstração visiual, feita no **Excalidraw Whiteboard**, aqui temos a arquitetura do projeto .
 Basicamente funciona da seguinte maneira, o **Docker** ele cria uma imagem personalizada armazenando toda nossa estrutura por meio de um container, dentro dele tem nosso fluxo do ambiente de trabalho para a criação da nossa ETL.

![alt text](docs/Arquitetura.png)



 1. Primeiro, extraimos e selecionamos os dados da API do  **Mercado Livre Developer**, a partir disso eles são armazenados  no fluxo dentro  da pasta **Data Storage** em formato JSON, graças ao **requets** .
 2. Com a API pronta passamos  por uma série de tranformações com uso da biblioteca **pandas** .Na qual, a mesma  ira selecionar os dados podendo renomear colunas, remover duplicatas,transformar as datas,fazer avaliação de conta de preços do notebook  e etc...
 3. Com o fluxo dos dados  prontos, eles seram redirencionados para o banco de dados **Postgresql**  com o **SqlAlchemy**  

 Obs: O  jupyter Notebooks é utilizado para fins de testes, enquanto o logs está presente durante o fluxo do trabalho.


## Modelagem de Dados:
Por aqui temos a modelagem de dados, nessa representação visiual, desenvolvida no **Editor DrawDB** .


![alt text](docs/modelagem.png)




- Products: A tabela  tem como por exemplo na modelagem um  id,o item, preço, titulo e uma categoria.
 Então, imagine que  um usuário ele quer comprar um produto ou mais de um(que no caso é um notebook) por meio de um anúncio.Podemos  fazer um redirecionamento dos dados, da propaganda de notebooks no seu histórico no preço com as devidas informações.


- Etl_runs: É  a parte do ambiente de trabalho: Inicializamos, coletamos,finalizamos, os status e o preço de coleta no fluxo do nosso desenvolvimento O pipeline fica rodando para redirecionar  o fluxo dos dados dos preços dos produtos da propaganda.

- O Price_history: Conecta as duas tableas(Products e ETL_runs) com o uso da chave estrangeira para armazenar  os dados da coleta do histórico da propaganda dos produtos, assim como o preços.




## Estruturas das Pastas:
```
pipeline_mercadoLivre+Docker_Enginner/-
|
├──config/
|     └──.env
|
├──data/
|     ├──dataframes
|     └──raw
|
|
├──docs/
|  ├──arquitetura.png
|  └──modelagem.png
|
├──logs
|
├──notebook
|
├──src
|
├──dockerignore
├──gitignore
├──docker-compose.yml
├──dockerfile
├──README.md
├──requirements.txt


```


## Status do projeto

### Em desenvolvimento

**Versão 1.0:**

- Integração da API do Mercado Livre Developer.
- Infraestrutura do pipeline ETL.
- Confgiguração do ambiente Dokcer.
- Integraçãõ do PostgreSQL 
- Monitoramnento do histórico dos preços 
