SELECT
    LOWER(pr.nome_produto) AS nome_produto_minusculo,
    SUM(p.quantidade) AS quantidade_total_pedida
FROM pedidos AS p
INNER JOIN produtos AS pr
    ON p.id_produto = pr.id_produto
GROUP BY pr.nome_produto
ORDER BY nome_produto_minusculo;
