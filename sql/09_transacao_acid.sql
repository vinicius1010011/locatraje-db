BEGIN;

SELECT id_produto, tipo, quantidade_estoque
FROM Produto
WHERE id_produto IN (1, 22)
ORDER BY id_produto ASC
FOR UPDATE;

WITH novo_pedido AS (
    INSERT INTO Pedido (id_cliente, id_funcionario, foi_devolvido, data_retirada, data_entrega)
    VALUES (14, 6, 0, '2026-12-14 10:00:00', '2026-12-17 18:00:00')
    RETURNING id_pedido
),
itens_inseridos AS (
    INSERT INTO Item_pedido (id_produto, id_lavanderia, id_pedido, quantidade, medida, valor_unitario)
    SELECT 1, NULL::INTEGER, id_pedido, 1, 1.80, 380.00 FROM novo_pedido
    UNION ALL
    SELECT 22, NULL::INTEGER, id_pedido, 1, 0.00, 45.00 FROM novo_pedido
    RETURNING id_pedido, quantidade, valor_unitario
)
INSERT INTO Pagamento (id_pedido, valor, data_pagamento, forma_pagamento, status_pagamento, juros)
SELECT
    id_pedido,
    SUM(quantidade * valor_unitario),
    CURRENT_TIMESTAMP,
    'PIX',
    1,
    0.00
FROM itens_inseridos
GROUP BY id_pedido;

UPDATE Produto
SET quantidade_estoque = quantidade_estoque - 1
WHERE id_produto IN (1, 22)
  AND quantidade_estoque >= 1;

COMMIT;

BEGIN;

INSERT INTO Pedido (id_cliente, id_funcionario, foi_devolvido, data_retirada, data_entrega)
VALUES (15, 6, 0, '2026-12-15 09:00:00', '2026-12-18 18:00:00');

UPDATE Produto
SET quantidade_estoque = quantidade_estoque - 1
WHERE id_produto = 9;

ROLLBACK;

SELECT
    p.id_produto,
    p.tipo,
    p.quantidade_estoque
FROM Produto p
WHERE p.id_produto IN (1, 9, 22)
ORDER BY p.id_produto ASC;