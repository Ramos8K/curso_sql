# 📊 Projeto de Análise de Vendas no Varejo com SQL

## 📌 Visão Geral
Este projeto foi desenvolvido para demonstrar habilidades em **SQL** aplicadas à análise de dados de vendas no varejo.  
Ele envolve a criação de um banco de dados, limpeza dos dados, análise exploratória (EDA) e resposta a perguntas de negócio por meio de consultas SQL.  

Ideal para quem está iniciando na área de **Análise de Dados** e deseja construir uma base sólida em SQL.

---

## 🎯 Objetivos
- **Configuração do Banco de Dados:** Criar e alimentar o banco `p1_retail_db`.
- **Limpeza dos Dados:** Identificar e remover registros incompletos.
- **Análise Exploratória:** Entender a estrutura e qualidade dos dados.
- **Análise de Negócio:** Responder perguntas estratégicas com SQL.

---

## 🗄️ Estrutura do Banco de Dados
Banco: `p1_retail_db`  
Tabela: `retail_sales`

```sql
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
```

---

## 🔎 Análise Exploratória e Limpeza
- **Quantidade de registros:**
```sql
SELECT COUNT(*) FROM retail_sales;
```

- **Clientes únicos:**
```sql
SELECT COUNT(DISTINCT customer_id) FROM retail_sales;
```

- **Categorias disponíveis:**
```sql
SELECT DISTINCT category FROM retail_sales;
```

- **Verificação de valores nulos:**
```sql
SELECT * FROM retail_sales
WHERE sale_date IS NULL 
   OR sale_time IS NULL 
   OR customer_id IS NULL 
   OR gender IS NULL 
   OR age IS NULL 
   OR category IS NULL 
   OR quantity IS NULL 
   OR price_per_unit IS NULL 
   OR cogs IS NULL;
```

- **Remoção de registros incompletos:**
```sql
DELETE FROM retail_sales
WHERE sale_date IS NULL 
   OR sale_time IS NULL 
   OR customer_id IS NULL 
   OR gender IS NULL 
   OR age IS NULL 
   OR category IS NULL 
   OR quantity IS NULL 
   OR price_per_unit IS NULL 
   OR cogs IS NULL;
```

---

## 📈 Consultas de Negócio

### 1. Vendas em 05/11/2022
```sql
SELECT * 
FROM retail_sales 
WHERE sale_date = '2022-11-05';
```

---

### 2. Transações em “Roupas” com mais de 4 unidades em novembro/2022
```sql
SELECT * 
FROM retail_sales
WHERE category = 'Clothing'
  AND TO_CHAR(sale_date, 'YYYY-MM') = '2022-11'
  AND quantity >= 4;
```

---

### 3. Total de vendas por categoria
```sql
SELECT category, 
       SUM(total_sale) AS net_sale,
       COUNT(*) AS total_orders
FROM retail_sales
GROUP BY category;
```

---

### 4. Idade média dos clientes da categoria “Beleza”
```sql
SELECT ROUND(AVG(age), 2) AS avg_age
FROM retail_sales
WHERE category = 'Beauty';
```

---

### 5. Transações acima de 1000
```sql
SELECT * 
FROM retail_sales 
WHERE total_sale > 1000;
```

---

### 6. Total de transações por gênero e categoria
```sql
SELECT category, gender, COUNT(*) AS total_trans
FROM retail_sales
GROUP BY category, gender
ORDER BY category;
```

---

### 7. Melhor mês de vendas por ano
```sql
SELECT year, month, avg_sale
FROM (
  SELECT 
    EXTRACT(YEAR FROM sale_date) AS year,
    EXTRACT(MONTH FROM sale_date) AS month,
    AVG(total_sale) AS avg_sale,
    RANK() OVER(
      PARTITION BY EXTRACT(YEAR FROM sale_date)
      ORDER BY AVG(total_sale) DESC
    ) AS rank
  FROM retail_sales
  GROUP BY 1, 2
) t1
WHERE rank = 1;
```

---

### 8. Top 5 clientes por volume de compras
```sql
SELECT customer_id, SUM(total_sale) AS total_sales
FROM retail_sales
GROUP BY customer_id
ORDER BY total_sales DESC
LIMIT 5;
```

---

### 9. Clientes únicos por categoria
```sql
SELECT category, COUNT(DISTINCT customer_id) AS cnt_unique_cs
FROM retail_sales
GROUP BY category;
```

---

### 10. Número de pedidos por turno do dia
```sql
WITH hourly_sale AS (
  SELECT CASE
           WHEN EXTRACT(HOUR FROM sale_time) < 12 THEN 'Morning'
           WHEN EXTRACT(HOUR FROM sale_time) BETWEEN 12 AND 17 THEN 'Afternoon'
           ELSE 'Evening'
         END AS shift
  FROM retail_sales
)
SELECT shift, COUNT(*) AS total_orders
FROM hourly_sale
GROUP BY shift;
```

---

## 📊 Descobertas
- **Perfil dos clientes:** Ampla faixa etária com destaque para categorias **Roupas** e **Beleza**.  
- **Compras de alto valor:** Transações superiores a **R$ 1000** revelam vendas premium.  
- **Tendências sazonais:** Vendas variam conforme o mês e o turno do dia.  
- **Clientes de maior valor:** Identificação dos clientes que mais gastam e categorias mais populares.  

---

## 📑 Relatórios
- **Resumo de vendas:** Volume total, categorias e perfil de clientes.  
- **Tendências:** Picos de vendas por **mês** e **turno**.  
- **Clientes:** Top 5 clientes e clientes únicos por categoria.  

---

## ✅ Conclusão
Este projeto fornece uma introdução prática ao uso de **SQL para análise de dados no varejo**, cobrindo desde:
- Criação e estruturação do banco de dados,  
- Limpeza e exploração de dados,  
- Até **consultas orientadas ao negócio**.  

As descobertas ajudam a **suportar decisões estratégicas**, entender o comportamento de compra e avaliar o desempenho de produtos.

---
📌 **Nível:** Iniciante  
📌 **Banco de Dados:** PostgreSQL / MySQL (compatível com ajustes mínimos)  
📌 **Dataset:** `retail_sales` (transações de vendas simuladas)  
