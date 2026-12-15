-- 1.
SELECT 
    id_pagamento,
    id_pedido,
    valor,
    juros,
    (valor + juros) AS valor_total_previsto,
    forma_pagamento
FROM pagamento
WHERE status_pagamento = 0
ORDER BY id_pedido;

-- 2.
SELECT 
    CASE 
        WHEN status_pagamento = 1 THEN 'Pago'
        ELSE 'Pendente'
    END AS situacao,
    COUNT(*) AS total_parcelas,
    SUM(valor) AS soma_valor_base,
    SUM(juros) AS soma_juros,
    SUM(valor + juros) AS montante_total
FROM pagamento
GROUP BY status_pagamento;

-- 3.
SELECT 
    forma_pagamento,
    COUNT(*) AS qtd_pagamentos,
    SUM(valor + juros) AS total_arrecadado
FROM pagamento
WHERE status_pagamento = 1
GROUP BY forma_pagamento
ORDER BY total_arrecadado DESC;

-- 4.
SELECT 
    p.id_pedido,
    p.data_retirada,
    p.data_entrega,
    p.foi_devolvido,
    pg.id_pagamento,
    pg.valor,
    pg.juros,
    pg.status_pagamento
FROM pagamento pg
INNER JOIN pedido p ON pg.id_pedido = p.id_pedido
WHERE pg.juros > 0
ORDER BY pg.juros DESC;

-- 5.
SELECT 
    p.id_pedido,
    p.id_cliente,
    SUM(ip.quantidade * ip.valor_unitario) AS valor_itens_pedido,
    COALESCE(pg_resumo.total_pago_ou_lancado, 0) AS total_pagamentos
FROM pedido p
INNER JOIN item_pedido ip ON p.id_pedido = ip.id_pedido
LEFT JOIN (
    SELECT id_pedido, SUM(valor) AS total_pago_ou_lancado
    FROM pagamento
    GROUP BY id_pedido
) pg_resumo ON p.id_pedido = pg_resumo.id_pedido
GROUP BY p.id_pedido, p.id_cliente, pg_resumo.total_pago_ou_lancado
ORDER BY p.id_pedido;