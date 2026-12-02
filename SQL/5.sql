SELECT
    p.id_pedido,
    LEFT(c.nome_cliente, 3) AS nome_cliente_abreviado,
    pr.nome_produto,
    p.total
FROM pedidos AS p
INNER JOIN clientes AS c
    ON p.id_cliente = c.id_cliente
INNER JOIN produtos AS pr
    ON p.id_produto = pr.id_produto;
