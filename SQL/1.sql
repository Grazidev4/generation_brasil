SELECT
    p.id_pedido,
    p.id_produto,
    p.quantidade,
    p.total
FROM pedidos AS p
INNER JOIN produtos AS pr
    ON p.id_produto = pr.id_produto
WHERE pr.preco > 25;
