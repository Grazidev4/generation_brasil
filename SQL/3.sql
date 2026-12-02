SELECT
    pr.nome_produto,
    SUM(p.total) AS total_vendas,
    CASE
        WHEN SUM(p.total) > 300 THEN 'Receita Alta'
        ELSE 'Receita Baixa'
    END AS categoria_receita
FROM pedidos AS p
INNER JOIN produtos AS pr
    ON p.id_produto = pr.id_produto
GROUP BY pr.nome_produto;
