
CREATE INDEX IF NOT EXISTS idx_produto_id_categoria
    ON Produto (id_categoria);

CREATE INDEX IF NOT EXISTS idx_pedido_id_cliente
    ON Pedido (id_cliente);

CREATE INDEX IF NOT EXISTS idx_pedido_id_funcionario
    ON Pedido (id_funcionario);

CREATE INDEX IF NOT EXISTS idx_item_pedido_id_pedido
    ON Item_pedido (id_pedido);

CREATE INDEX IF NOT EXISTS idx_item_pedido_id_produto
    ON Item_pedido (id_produto);

CREATE INDEX IF NOT EXISTS idx_item_pedido_id_lavanderia
    ON Item_pedido (id_lavanderia)
    WHERE id_lavanderia IS NOT NULL;

CREATE INDEX IF NOT EXISTS idx_pagamento_id_pedido
    ON Pagamento (id_pedido);


CREATE INDEX IF NOT EXISTS idx_pega_id_funcionario
    ON pega (id_funcionario);


CREATE INDEX IF NOT EXISTS idx_pedido_aberto_data_entrega
    ON Pedido (data_entrega)
    WHERE foi_devolvido = 0;


CREATE INDEX IF NOT EXISTS idx_pagamento_pendente_pedido
    ON Pagamento (id_pedido)
    INCLUDE (valor, juros, forma_pagamento)
    WHERE status_pagamento = 0;

CREATE INDEX IF NOT EXISTS idx_produto_estoque_critico
    ON Produto (quantidade_estoque)
    INCLUDE (tipo, tamanho, cor, localizacao)
    WHERE quantidade_estoque <= 2;

CREATE INDEX IF NOT EXISTS idx_lavanderia_em_aberto
    ON Lavanderia (data_de_envio)
    WHERE data_de_retorno IS NULL;


CREATE INDEX IF NOT EXISTS idx_cliente_nome_lower
    ON Cliente (LOWER(nome) varchar_pattern_ops);


COMMENT ON INDEX idx_pedido_aberto_data_entrega IS
    'Índice parcial para identificar rapidamente locações não devolvidas e em atraso.';

COMMENT ON INDEX idx_pagamento_pendente_pedido IS
    'Covering index parcial que acelera a view vw_pagamentos_pendentes sem heap fetch.';

COMMENT ON INDEX idx_produto_estoque_critico IS
    'Covering index parcial para alertas de peças esgotadas ou com estoque <= 2 unidades.';

COMMENT ON INDEX idx_cliente_nome_lower IS
    'Índice funcional para buscas case-insensitive por prefixo de nome no balcão.';

ANALYZE Categoria;
ANALYZE Cliente;
ANALYZE Funcionario;
ANALYZE Lavanderia;
ANALYZE Pedido;
ANALYZE Produto;
ANALYZE Item_pedido;
ANALYZE pega;
ANALYZE Costura;
ANALYZE Pagamento;