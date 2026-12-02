SELECT
    c.nome_cliente,
    COUNT(p.id_pedido) AS total_pedidos
FROM pedidos AS p
INNER JOIN clientes AS c
    ON p.id_cliente = c.id_cliente
WHERE p.data_pedido >= '2023-12-01'
  AND p.data_pedido < '2024-01-01'
  AND p.total > 100
GROUP BY c.nome_cliente
HAVING COUNT(p.id_pedido) >= 2;
