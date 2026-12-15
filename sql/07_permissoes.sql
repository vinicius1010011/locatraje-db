-- Criação de perfis (roles) sem login direto (apenas grupos de permissão)
DO $$
BEGIN
    IF NOT EXISTS (SELECT FROM pg_roles WHERE rolname = 'role_financeiro') THEN
        CREATE ROLE role_financeiro NOLOGIN;
    END IF;
    IF NOT EXISTS (SELECT FROM pg_roles WHERE rolname = 'role_operacional') THEN
        CREATE ROLE role_operacional NOLOGIN;
    END IF;
END
$$;

GRANT SELECT, INSERT, UPDATE ON pagamento TO role_financeiro;
GRANT SELECT ON pedido, item_pedido TO role_financeiro;
GRANT SELECT ON vw_resumo_financeiro_pedido, vw_pagamentos_pendentes TO role_financeiro;

REVOKE DELETE ON pagamento FROM role_financeiro;

GRANT SELECT ON vw_pagamentos_pendentes TO role_operacional;
REVOKE INSERT, UPDATE, DELETE ON pagamento FROM role_operacional;