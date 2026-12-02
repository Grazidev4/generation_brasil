SELECT
    c.nome_cliente,
    SUM(p.quantidade) AS quantidade_total
FROM pedidos AS p
INNER JOIN clientes AS c
    ON p.id_cliente = c.id_cliente
GROUP BY c.nome_cliente
ORDER BY quantidade_total DESC;
