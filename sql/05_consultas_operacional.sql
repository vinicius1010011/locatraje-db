SELECT
    ped.id_pedido,
    cl.nome AS cliente,
    cl.telefone AS telefone_cliente,
    fn.nome AS atendente,
    ped.data_retirada,
    ped.data_entrega AS previsao_devolucao,
    COALESCE(itens.total_pecas, 0) AS total_pecas,
    CASE
        WHEN ped.data_entrega < CURRENT_TIMESTAMP THEN 'ATRASADO'
        ELSE 'NO PRAZO'
    END AS status_devolucao,
    GREATEST(0, EXTRACT(DAY FROM (CURRENT_TIMESTAMP - ped.data_entrega))::INTEGER) AS dias_atraso
FROM Pedido ped
INNER JOIN Cliente cl ON ped.id_cliente = cl.id_cliente
INNER JOIN Funcionario fn ON ped.id_funcionario = fn.id_funcionario
LEFT JOIN (
    SELECT
        id_pedido,
        SUM(quantidade) AS total_pecas
    FROM Item_pedido
    GROUP BY id_pedido
) itens ON ped.id_pedido = itens.id_pedido
WHERE ped.foi_devolvido = 0
ORDER BY ped.data_entrega ASC;

SELECT
    lav.id_lavanderia,
    ped.id_pedido,
    p.tipo AS produto,
    p.tamanho,
    p.cor,
    ip.quantidade,
    lav.data_de_envio,
    lav.data_de_retorno,
    ROUND(
        EXTRACT(EPOCH FROM (COALESCE(lav.data_de_retorno, CURRENT_TIMESTAMP) - lav.data_de_envio)) / 86400.0,
        1
    ) AS dias_processamento,
    CASE
        WHEN lav.data_de_retorno IS NULL THEN 'EM LAVAGEM'
        ELSE 'CONCLUIDO'
    END AS status_lavanderia
FROM Lavanderia lav
INNER JOIN Item_pedido ip ON lav.id_lavanderia = ip.id_lavanderia
INNER JOIN Produto p ON ip.id_produto = p.id_produto
INNER JOIN Pedido ped ON ip.id_pedido = ped.id_pedido
ORDER BY
    CASE WHEN lav.data_de_retorno IS NULL THEN 0 ELSE 1 END ASC,
    lav.data_de_envio ASC;

SELECT
    cos.id_costura,
    ped.id_pedido,
    cl.nome AS cliente,
    p.tipo AS produto,
    p.tamanho,
    ip.medida,
    cos.descricao AS ajuste_solicitado,
    cos.data_de_envio,
    ped.data_retirada AS prazo_retirada,
    COALESCE(cos.custo, 0.00) AS custo_ajuste
FROM Costura cos
INNER JOIN Item_pedido ip ON cos.id_item_pedido = ip.id_item_pedido
INNER JOIN Produto p ON ip.id_produto = p.id_produto
INNER JOIN Pedido ped ON ip.id_pedido = ped.id_pedido
INNER JOIN Cliente cl ON ped.id_cliente = cl.id_cliente
ORDER BY cos.data_de_envio DESC;

SELECT
    fn.id_funcionario,
    fn.nome AS funcionario,
    COALESCE(ped_stats.total_pedidos, 0) AS pedidos_atendidos,
    COALESCE(ped_stats.pedidos_abertos, 0) AS pedidos_em_aberto,
    COALESCE(pega_stats.pecas_separadas, 0) AS modelos_manuseados_estoque
FROM Funcionario fn
LEFT JOIN (
    SELECT
        id_funcionario,
        COUNT(*) AS total_pedidos,
        SUM(CASE WHEN foi_devolvido = 0 THEN 1 ELSE 0 END) AS pedidos_abertos
    FROM Pedido
    GROUP BY id_funcionario
) ped_stats ON fn.id_funcionario = ped_stats.id_funcionario
LEFT JOIN (
    SELECT
        id_funcionario,
        COUNT(DISTINCT id_produto) AS pecas_separadas
    FROM pega
    GROUP BY id_funcionario
) pega_stats ON fn.id_funcionario = pega_stats.id_funcionario
ORDER BY pedidos_atendidos DESC, modelos_manuseados_estoque DESC, fn.nome ASC;

SELECT
    cl.id_cliente,
    cl.nome AS cliente,
    cl.cpf,
    cl.email,
    cl.telefone
FROM Cliente cl
WHERE NOT EXISTS (
    SELECT 1
    FROM Pedido ped
    WHERE ped.id_cliente = cl.id_cliente
)
ORDER BY cl.nome ASC;