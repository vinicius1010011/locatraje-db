CREATE OR REPLACE VIEW vw_resumo_financeiro_pedido AS
SELECT 
    p.id_pedido,
    p.id_cliente,
    p.data_retirada,
    p.data_entrega,
    p.foi_devolvido,
    COUNT(pg.id_pagamento) AS qtd_lancamentos,
    SUM(CASE WHEN pg.status_pagamento = 1 THEN pg.valor + pg.juros ELSE 0 END) AS total_recebido,
    SUM(CASE WHEN pg.status_pagamento = 0 THEN pg.valor + pg.juros ELSE 0 END) AS total_pendente
FROM pedido p
LEFT JOIN pagamento pg ON p.id_pedido = pg.id_pedido
GROUP BY p.id_pedido, p.id_cliente, p.data_retirada, p.data_entrega, p.foi_devolvido;

CREATE OR REPLACE VIEW vw_pagamentos_pendentes AS
SELECT 
    pg.id_pagamento,
    pg.id_pedido,
    p.id_cliente,
    p.data_entrega,
    pg.forma_pagamento,
    pg.valor,
    pg.juros,
    (pg.valor + pg.juros) AS total_a_cobrar
FROM pagamento pg
INNER JOIN pedido p ON pg.id_pedido = p.id_pedido
WHERE pg.status_pagamento = 0;