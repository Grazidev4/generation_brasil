USE db_vendas;

DESCRIBE fato_vendas;
DESCRIBE dim_cliente;

-- INNER JOIN (colunas específicas)
SELECT
    fato_vendas.id_venda,
    valor_total,
    dim_loja.nome_loja
FROM fato_vendas
INNER JOIN dim_loja
    ON fato_vendas.id_loja = dim_loja.id_loja;

-- INNER JOIN com apelidos (f e l): vendas com nome da loja
SELECT
    f.id_venda,
    f.valor_total,
    l.nome_loja
FROM fato_vendas AS f
INNER JOIN dim_loja AS l
    ON f.id_loja = l.id_loja;

-- INNER JOIN (todas as colunas)
SELECT *
FROM fato_vendas
INNER JOIN dim_loja
    ON fato_vendas.id_loja = dim_loja.id_loja
LIMIT 10;

-- INNER JOIN com apelidos (f e c): vendas com nome do cliente
SELECT
    f.id_venda,
    f.valor_total,
    c.nome
FROM fato_vendas AS f
INNER JOIN dim_cliente AS c
    ON f.id_cliente = c.id_cliente;

-- INNER JOIN com filtro: vendas apenas no canal Online
SELECT
    f.id_venda,
    f.valor_total,
    l.nome_loja
FROM fato_vendas AS f
INNER JOIN dim_loja AS l
    ON f.id_loja = l.id_loja
WHERE l.canal = 'Online';

-- Left Join: todas as vendas, mesmo sem cliente correspondente
SELECT
    f.id_venda,
    f.valor_total,
    c.nome
FROM fato_vendas AS f
LEFT JOIN dim_cliente AS c
    ON f.id_cliente = c.id_cliente;

-- LEFT JOIN: vendas com cliente associado (nome preenchido)
SELECT
    f.id_venda,
    f.valor_total,
    c.nome
FROM fato_vendas AS f
LEFT JOIN dim_cliente AS c
    ON f.id_cliente = c.id_cliente
WHERE c.nome IS NOT NULL;

-- RIGHT JOIN: todos os clientes, mesmo sem vendas registradas
SELECT
    f.id_venda,
    f.valor_total,
    c.nome
FROM fato_vendas AS f
RIGHT JOIN dim_cliente AS c
    ON f.id_cliente = c.id_cliente;	

-- RIGHT JOIN com filtro: clientes sem venda correspondente
SELECT
    f.id_venda,
    f.valor_total,
    c.nome
FROM fato_vendas AS f
RIGHT JOIN dim_cliente AS c
    ON f.id_cliente = c.id_cliente
WHERE f.id_cliente IS NULL;

-- FULL JOIN (simulado com LEFT JOIN + UNION + RIGHT JOIN no MySQL)
SELECT
    f.id_venda,
    f.valor_total,
    c.nome
FROM fato_vendas AS f
LEFT JOIN dim_cliente AS c
    ON f.id_cliente = c.id_cliente

UNION

SELECT
    f.id_venda,
    f.valor_total,
    c.nome
FROM fato_vendas AS f
RIGHT JOIN dim_cliente AS c
    ON f.id_cliente = c.id_cliente;

-- Exclusão mútua entre vendas e clientes (LEFT ANTI JOIN + RIGHT ANTI JOIN com UNION)
SELECT
    f.id_venda,
    f.valor_total,
    c.nome
FROM fato_vendas AS f
LEFT JOIN dim_cliente AS c
    ON f.id_cliente = c.id_cliente
WHERE c.id_cliente IS NULL

UNION

SELECT
    f.id_venda,
    f.valor_total,
    c.nome
FROM fato_vendas AS f
RIGHT JOIN dim_cliente AS c
    ON f.id_cliente = c.id_cliente
WHERE f.id_venda IS NULL;





