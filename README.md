Projeto de Análise de Vendas no Varejo com SQL
Visão Geral

Título do Projeto: Análise de Vendas no Varejo
Nível: Iniciante
Banco de Dados: p1_retail_db

Este projeto foi desenvolvido para demonstrar habilidades e técnicas em SQL normalmente utilizadas por analistas de dados para explorar, limpar e analisar dados de vendas no varejo. Ele envolve a criação de um banco de dados, análise exploratória dos dados (EDA) e resposta a perguntas de negócio por meio de consultas SQL. Ideal para quem está iniciando na área de análise de dados e deseja construir uma base sólida em SQL.

Objetivos

Configurar o banco de dados de vendas: Criar e alimentar um banco de dados com os dados fornecidos.

Limpeza dos dados: Identificar e remover registros com valores ausentes ou nulos.

Análise exploratória: Realizar uma análise inicial para entender o conjunto de dados.

Análise de negócios: Usar SQL para responder a perguntas estratégicas com base nos dados.

Estrutura do Projeto
1. Configuração do Banco de Dados

Criação do banco: O projeto começa com a criação do banco de dados chamado p1_retail_db.

Criação da tabela: Criar a tabela retail_sales para armazenar os dados, com as seguintes colunas: ID da transação, data e hora da venda, ID do cliente, gênero, idade, categoria do produto, quantidade, preço unitário, custo dos produtos vendidos (COGS) e valor total da venda.

CREATE DATABASE p1_retail_db;

CREATE TABLE retail_sales (
    transactions_id INT PRIMARY KEY,
    sale_date DATE,	
    sale_time TIME,
    customer_id INT,	
    gender VARCHAR(10),
    age INT,
    category VARCHAR(35),
    quantity INT,
    price_per_unit FLOAT,	
    cogs FLOAT,
    total_sale FLOAT
);

2. Exploração e Limpeza dos Dados

Quantidade de registros:

SELECT COUNT(*) FROM retail_sales;


Número de clientes únicos:

SELECT COUNT(DISTINCT customer_id) FROM retail_sales;


Categorias de produtos:

SELECT DISTINCT category FROM retail_sales;


Verificação de valores nulos:

SELECT * FROM retail_sales
WHERE 
    sale_date IS NULL OR sale_time IS NULL OR customer_id IS NULL OR 
    gender IS NULL OR age IS NULL OR category IS NULL OR 
    quantity IS NULL OR price_per_unit IS NULL OR cogs IS NULL;


Remoção de registros incompletos:

DELETE FROM retail_sales
WHERE 
    sale_date IS NULL OR sale_time IS NULL OR customer_id IS NULL OR 
    gender IS NULL OR age IS NULL OR category IS NULL OR 
    quantity IS NULL OR price_per_unit IS NULL OR cogs IS NULL;

3. Análise de Dados e Resultados

1. Vendas realizadas em 05/11/2022:

SELECT *
FROM retail_sales
WHERE sale_date = '2022-11-05';


2. Transações na categoria “Roupas” com mais de 4 unidades vendidas em novembro de 2022:

SELECT *
FROM retail_sales
WHERE category = 'Clothing'
  AND TO_CHAR(sale_date, 'YYYY-MM') = '2022-11'
  AND quantity >= 4;


3. Total de vendas por categoria:

SELECT 
    category,
    SUM(total_sale) AS net_sale,
    COUNT(*) AS total_orders
FROM retail_sales
GROUP BY category;


4. Idade média dos clientes que compraram produtos da categoria “Beleza”:

SELECT
    ROUND(AVG(age), 2) AS avg_age
FROM retail_sales
WHERE category = 'Beauty';


5. Transações com valor total superior a 1000:

SELECT * FROM retail_sales
WHERE total_sale > 1000;


6. Total de transações por gênero e categoria:

SELECT 
    category,
    gender,
    COUNT(*) AS total_trans
FROM retail_sales
GROUP BY category, gender
ORDER BY category;


7. Média de vendas por mês e identificação do melhor mês de cada ano:

SELECT 
    year,
    month,
    avg_sale
FROM 
(    
    SELECT 
        EXTRACT(YEAR FROM sale_date) AS year,
        EXTRACT(MONTH FROM sale_date) AS month,
        AVG(total_sale) AS avg_sale,
        RANK() OVER(PARTITION BY EXTRACT(YEAR FROM sale_date) ORDER BY AVG(total_sale) DESC) AS rank
    FROM retail_sales
    GROUP BY 1, 2
) AS t1
WHERE rank = 1;


8. Top 5 clientes com maiores volumes de compra:

SELECT 
    customer_id,
    SUM(total_sale) AS total_sales
FROM retail_sales
GROUP BY customer_id
ORDER BY total_sales DESC
LIMIT 5;


9. Quantidade de clientes únicos por categoria:

SELECT 
    category,    
    COUNT(DISTINCT customer_id) AS cnt_unique_cs
FROM retail_sales
GROUP BY category;


10. Número de pedidos por turno do dia (manhã, tarde, noite):

WITH hourly_sale AS (
    SELECT *,
        CASE
            WHEN EXTRACT(HOUR FROM sale_time) < 12 THEN 'Morning'
            WHEN EXTRACT(HOUR FROM sale_time) BETWEEN 12 AND 17 THEN 'Afternoon'
            ELSE 'Evening'
        END AS shift
    FROM retail_sales
)
SELECT 
    shift,
    COUNT(*) AS total_orders    
FROM hourly_sale
GROUP BY shift;

Descobertas

Perfil dos clientes: A base inclui clientes de diferentes faixas etárias, com destaque para categorias como Roupas e Beleza.

Compras de alto valor: Algumas transações superaram R$ 1000, indicando vendas premium.

Tendências de vendas: Análises mensais mostram variações sazonais nas vendas.

Comportamento do consumidor: Foi possível identificar os clientes que mais gastam e as categorias mais populares.

Relatórios

Resumo de vendas: Inclui dados sobre volume total de vendas, perfil dos clientes e desempenho por categoria.

Tendências: Identificação de picos de vendas por mês e por turno.

Informações sobre clientes: Clientes mais valiosos e volume de clientes únicos por categoria.

Conclusão

Este projeto oferece uma introdução prática ao SQL voltada para análise de dados. Abrange desde a criação do banco de dados, passando por limpeza e análise exploratória, até consultas orientadas ao negócio. As descobertas podem ser utilizadas para apoiar decisões estratégicas, entendendo o comportamento de compra e o desempenho de produtos.
