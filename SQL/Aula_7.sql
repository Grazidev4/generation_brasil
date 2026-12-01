USE db_vendas;

-- Média geral de valor_total e vendas acima de 768.52 (primeiros 10 registros)
SELECT AVG(valor_total) FROM fato_vendas;

SELECT
    id_venda,
    valor_total
FROM fato_vendas
WHERE valor_total > 768.52
LIMIT 10;

-- Média geral de valor_total, filtro fixo e subconsulta com média dinâmica (primeiros 10 registros)
SELECT AVG(valor_total) FROM fato_vendas;

SELECT
    id_venda,
    valor_total
FROM fato_vendas
WHERE valor_total > 768.52
LIMIT 10;

SELECT
    id_venda,
    valor_total
FROM fato_vendas
WHERE valor_total > (SELECT AVG(valor_total) FROM fato_vendas)
LIMIT 10;

-- Clientes que realizaram compras com preço unitário acima de 5000
SELECT
    id_cliente,
    nome
FROM dim_cliente
WHERE id_cliente IN (SELECT id_cliente FROM fato_vendas WHERE preco_unitario > 5000);

-- Clientes com pedidos devolvidos usando EXISTS (primeiros 10 registos)
SELECT
    c.id_cliente,
    c.nome
FROM dim_cliente AS c
WHERE EXISTS (
    SELECT 1
    FROM fato_vendas AS f
    WHERE f.id_cliente = c.id_cliente
      AND f.status_pedido = 'Devolvido'
)
LIMIT 10;

-- Top 5 clientes com gasto total superior ao do cliente 1
SELECT
    id_cliente,
    SUM(valor_total) AS gasto_total
FROM fato_vendas
WHERE id_cliente IS NOT NULL
GROUP BY id_cliente
HAVING SUM(valor_total) > (
    SELECT SUM(valor_total)
    FROM fato_vendas
    WHERE id_cliente = 1
)
ORDER BY gasto_total DESC
LIMIT 5;

-- Top 5 lojas com maior receita e top 5 com menor receita usando CTEs e ROW_NUMBER (MySQL 8)
WITH receita_loja AS (
    SELECT
        id_loja,
        SUM(valor_total) AS receita
    FROM fato_vendas
    GROUP BY id_loja
),
ranqueado AS (
    SELECT
        id_loja,
        receita,
        ROW_NUMBER() OVER (ORDER BY receita DESC) AS pos_maior,
        ROW_NUMBER() OVER (ORDER BY receita ASC) AS pos_menor
    FROM receita_loja
)
SELECT
    id_loja,
    receita,
    CASE
        WHEN pos_maior <= 5 THEN 'Top 5 maiores'
        ELSE 'Top 5 menores'
    END AS ranking
FROM ranqueado
WHERE pos_maior <= 5 OR pos_menor <= 5
ORDER BY receita DESC;

-- Estrutura da tabela dim_loja
DESCRIBE dim_loja;

-- Top 5 lojas com maior receita e top 5 com menor receita usando UNION e JOIN
(
    SELECT
        l.id_loja,
        l.nome_loja,
        SUM(f.valor_total) AS receita,
        'Top 5 maiores' AS ranking
    FROM fato_vendas AS f
    JOIN dim_loja AS l
        ON l.id_loja = f.id_loja
    GROUP BY
        l.id_loja,
        l.nome_loja
    ORDER BY receita DESC
    LIMIT 5
)
UNION
(
    SELECT
        l.id_loja,
        l.nome_loja,
        SUM(f.valor_total) AS receita,
        'Top 5 menores' AS ranking
    FROM fato_vendas AS f
    JOIN dim_loja AS l
        ON l.id_loja = f.id_loja
    GROUP BY
        l.id_loja,
        l.nome_loja
    ORDER BY receita ASC
    LIMIT 5
)
ORDER BY
    ranking,
    receita DESC;

-- Calçados com custo maior que pelo menos um item da subcategoria Livros
SELECT
    nome_produto,
    custo
FROM dim_produto
WHERE subcategoria = 'Calçados'
  AND custo > ANY (
      SELECT custo
      FROM dim_produto
      WHERE subcategoria = 'Livros'
  );




























