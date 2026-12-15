SELECT
    c.nome AS categoria,
    COUNT(p.id_produto) AS modelos_cadastrados,
    COALESCE(SUM(p.quantidade_estoque), 0) AS total_pecas_disponiveis,
    ROUND(AVG(p.preco), 2) AS preco_medio_aluguel,
    COALESCE(SUM(p.preco * p.quantidade_estoque), 0) AS valor_potencial_estoque
FROM Categoria c
LEFT JOIN Produto p ON c.id_categoria = p.id_categoria
GROUP BY c.id_categoria, c.nome
ORDER BY valor_potencial_estoque DESC;

SELECT
    p.id_produto,
    p.tipo AS produto,
    c.nome AS categoria,
    p.tamanho,
    p.cor,
    p.quantidade_estoque,
    p.localizacao,
    CASE
        WHEN p.quantidade_estoque = 0 THEN 'ESGOTADO'
        ELSE 'ESTOQUE CRITICO'
    END AS status_reposicao
FROM Produto p
INNER JOIN Categoria c ON p.id_categoria = c.id_categoria
WHERE p.quantidade_estoque <= 2
ORDER BY p.quantidade_estoque ASC, p.tipo ASC;

SELECT
    p.id_produto,
    p.tipo AS produto,
    c.nome AS categoria,
    p.tamanho,
    p.cor,
    p.preco,
    p.quantidade_estoque,
    p.localizacao
FROM Produto p
INNER JOIN Categoria c ON p.id_categoria = c.id_categoria
LEFT JOIN Item_pedido ip ON p.id_produto = ip.id_produto
WHERE ip.id_item_pedido IS NULL
ORDER BY p.preco DESC;

SELECT
    p.id_produto,
    p.tipo AS produto,
    c.nome AS categoria,
    COUNT(DISTINCT ip.id_pedido) AS qtd_pedidos,
    SUM(ip.quantidade) AS total_unidades_alugadas,
    SUM(ip.quantidade * ip.valor_unitario) AS receita_bruta_gerada
FROM Produto p
INNER JOIN Categoria c ON p.id_categoria = c.id_categoria
INNER JOIN Item_pedido ip ON p.id_produto = ip.id_produto
GROUP BY p.id_produto, p.tipo, c.nome
HAVING SUM(ip.quantidade) >= 1
ORDER BY total_unidades_alugadas DESC, receita_bruta_gerada DESC;

SELECT
    ped.id_pedido,
    cl.nome AS cliente,
    p.tipo AS produto,
    ip.quantidade,
    ped.data_entrega AS previsao_devolucao,
    CASE
        WHEN ped.foi_devolvido = 0 AND ped.data_entrega < NOW() THEN 'ATRASADO COM CLIENTE'
        WHEN ped.foi_devolvido = 0 THEN 'EM USO NO PRAZO'
        ELSE 'RETIDO NA LAVANDERIA'
    END AS situacao_peca
FROM Item_pedido ip
INNER JOIN Pedido ped ON ip.id_pedido = ped.id_pedido
INNER JOIN Cliente cl ON ped.id_cliente = cl.id_cliente
INNER JOIN Produto p ON ip.id_produto = p.id_produto
LEFT JOIN Lavanderia lav ON ip.id_lavanderia = lav.id_lavanderia
WHERE ped.foi_devolvido = 0
   OR (ip.id_lavanderia IS NOT NULL AND lav.data_de_retorno IS NULL)
ORDER BY ped.data_entrega ASC;