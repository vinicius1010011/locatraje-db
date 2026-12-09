-- ============================================================================
-- 02_insert_dados.sql - Carga Robusta de Dados do Sistema LocaTraje
-- ============================================================================

BEGIN;

-- Limpa as tabelas e reinicia os IDs para garantir integridade das FKs
TRUNCATE TABLE 
    Pagamento, 
    Costura, 
    Item_pedido, 
    pega, 
    Pedido, 
    Produto, 
    Lavanderia, 
    Funcionario, 
    Cliente, 
    Categoria 
RESTART IDENTITY CASCADE;

-- ============================================================================
-- 1. CATEGORIAS (8 registros -> IDs 1 a 8)
-- ============================================================================
INSERT INTO Categoria (nome) VALUES
('Ternos e Smokings'),          -- 1
('Vestidos de Gala'),           -- 2
('Vestidos de Noiva'),          -- 3
('Trajes de Debutante'),        -- 4
('Trajes Infantis e Pajens'),   -- 5
('Calçados Sociais'),           -- 6
('Acessórios e Gravatas'),      -- 7
('Trajes Típicos e Temáticos'); -- 8

-- ============================================================================
-- 2. PRODUTOS (25 registros -> IDs 1 a 25)
-- Inclui estoque alto, estoque baixo (1-2), zerado (0) e itens nunca alugados
-- ============================================================================
INSERT INTO Produto (id_categoria, tipo, tamanho, cor, preco, quantidade_estoque, localizacao) VALUES
(1, 'Smoking Slim Fit Lapela Cetim',      'M',      'Preto',           380.00,  5, 'Arara A1'), -- 1
(1, 'Terno Italiano Corte Moderno',       'G',      'Azul Marinho',    310.00,  4, 'Arara A1'), -- 2
(1, 'Terno Cinza Grafite Risca de Giz',   'GG',     'Cinza Grafite',   295.00,  2, 'Arara A2'), -- 3
(1, 'Blazer Linho Casual',                'M',      'Bege',            190.00,  3, 'Arara A2'), -- 4
(1, 'Fraque Clássico Cerimônia',          'G',      'Preto',           450.00,  1, 'Arara A3'), -- 5
(2, 'Vestido Longo Sereia Bordado',       'P',      'Vinho',           520.00,  2, 'Arara B1'), -- 6
(2, 'Vestido Midi Fluido Seda',           'M',      'Verde Esmeralda', 340.00,  4, 'Arara B1'), -- 7
(2, 'Vestido Plissado Um Ombro Só',       'G',      'Terracota',       360.00,  3, 'Arara B2'), -- 8
(2, 'Vestido Longo Fenda Lateral',        'PP',     'Azul Royal',      390.00,  0, 'Arara B2'), -- 9 (Estoque zerado)
(2, 'Vestido Madrinha Tule Francês',      'M',      'Lavanda',         410.00,  2, 'Arara B3'), -- 10
(3, 'Vestido Noiva Minimalista Cetim',    'P',      'Branco Off',     1250.00,  1, 'Cabideiro VIP 1'), -- 11
(3, 'Vestido Noiva Princesa Renda Guipir','M',      'Branco Puro',    1480.00,  1, 'Cabideiro VIP 2'), -- 12 (Nunca alugado)
(4, 'Vestido Debutante Baile Bordado',    'PP',     'Rosê',            680.00,  2, 'Arara C1'), -- 13
(4, 'Vestido Debutante Curto Recepção',   'P',      'Dourado Claro',   320.00,  3, 'Arara C1'), -- 14
(5, 'Conjunto Pajem Suspensório',         '6 anos', 'Caqui',           160.00,  6, 'Arara D1'), -- 15
(5, 'Terno Infantil Completo',            '8 anos', 'Preto',           185.00,  4, 'Arara D1'), -- 16
(5, 'Vestido Daminha Organza',            '4 anos', 'Branco e Rosê',   175.00,  5, 'Arara D2'), -- 17
(6, 'Sapato Oxford Couro Legítimo',       '41',     'Preto',            95.00,  7, 'Prateleira E1'), -- 18
(6, 'Sapato Derby Verniz',                '42',     'Marrom Café',     105.00,  3, 'Prateleira E1'), -- 19
(6, 'Sandália Salto Fino Metalizada',     '37',     'Dourado',         115.00,  0, 'Prateleira E2'), -- 20 (Estoque zerado)
(6, 'Scarpin Clássico Cetim',             '36',     'Nude',            110.00,  4, 'Prateleira E2'), -- 21
(7, 'Gravata Borboleta Seda',             'Único',  'Preto',            45.00, 12, 'Gaveta F1'), -- 22
(7, 'Clutch Festa Pedraria',              'Único',  'Prata',            75.00,  5, 'Gaveta F2'), -- 23
(7, 'Estola de Pele Sintética',           'Único',  'Off-White',        85.00,  2, 'Gaveta F2'), -- 24 (Nunca alugado)
(8, 'Traje Nordestino Gala Matuto Luxo',  'G',      'Xadrez Colorido', 220.00,  3, 'Arara G1'); -- 25 (Nunca alugado)

-- ============================================================================
-- 3. CLIENTES (15 registros -> IDs 1 a 15)
-- Clientes 14 e 15 ainda não possuem pedidos (útil para consultas LEFT JOIN)
-- ============================================================================
INSERT INTO Cliente (nome, cpf, email, telefone) VALUES
('Mariana Costa Silva',         '123.456.789-01', 'mariana.costa@email.com',    '(83) 99111-2233'), -- 1
('Rafael Mendes Oliveira',      '234.567.890-12', 'rafael.mendes@email.com',    '(83) 99222-3344'), -- 2
('Camila Souza Pereira',        '345.678.901-23', 'camila.pereira@email.com',   '(83) 99333-4455'), -- 3
('Lucas Andrade Santos',        '456.789.012-34', 'lucas.andrade@email.com',    '(83) 99444-5566'), -- 4
('Beatriz Lima Ferreira',       '567.890.123-45', 'beatriz.lima@email.com',     '(83) 99555-6677'), -- 5
('Thiago Nascimento Barbosa',   '678.901.234-56', 'thiago.barbosa@email.com',   '(83) 99666-7788'), -- 6
('Juliana Martins Cavalcanti',  '789.012.345-67', 'juliana.martins@email.com',  '(83) 99777-8899'), -- 7
('Gabriel Rocha Almeida',       '890.123.456-78', 'gabriel.rocha@email.com',    '(83) 99888-9900'), -- 8
('Larissa Dias Monteiro',       '901.234.567-89', 'larissa.monteiro@email.com', '(83) 98111-1212'), -- 9
('Rodrigo Cardoso Vieira',      '112.233.445-56', 'rodrigo.cardoso@email.com',  '(83) 98222-2323'), -- 10
('Amanda Ribeiro Teixeira',     '223.344.556-67', 'amanda.ribeiro@email.com',   '(83) 98333-3434'), -- 11
('Felipe Araújo Correia',       '334.455.667-78', 'felipe.araujo@email.com',    '(83) 98444-4545'), -- 12
('Patrícia Gomes Farias',       '445.566.778-89', 'patricia.farias@email.com',  '(83) 98555-5656'), -- 13
('Bruno Henrique Moura',        '556.677.889-90', 'bruno.moura@email.com',      '(83) 98666-6767'), -- 14 (Sem pedidos)
('Renata Vasconcelos Duarte',   '667.788.990-01', 'renata.duarte@email.com',    '(83) 98777-7878'); -- 15 (Sem pedidos)

-- ============================================================================
-- 4. FUNCIONÁRIOS (6 registros -> IDs 1 a 6)
-- Funcionário 6 é recém-contratado e ainda não fechou pedidos
-- ============================================================================
INSERT INTO Funcionario (nome, cpf, email, telefone) VALUES
('Ana Paula Nóbrega',    '987.654.321-01', 'ana.nobrega@locatraje.com',    '(83) 98811-0001'), -- 1
('Carlos Eduardo Alves', '876.543.210-12', 'carlos.alves@locatraje.com',   '(83) 98822-0002'), -- 2
('Fernanda Dias Rocha',  '765.432.109-23', 'fernanda.rocha@locatraje.com', '(83) 98833-0003'), -- 3
('Mateus Queiroz Lima',  '654.321.098-34', 'mateus.queiroz@locatraje.com', '(83) 98844-0004'), -- 4
('Sofia Barros Medeiros','543.210.987-45', 'sofia.medeiros@locatraje.com', '(83) 98855-0005'), -- 5
('Diego Tavares Pinto',  '432.109.876-56', 'diego.tavares@locatraje.com',  '(83) 98866-0006'); -- 6

-- ============================================================================
-- 5. PEGA (Relação N:M entre Produto e Funcionário - 15 vínculos)
-- ============================================================================
INSERT INTO pega (id_produto, id_funcionario) VALUES
(1, 1), (1, 2), (2, 2), (3, 4), (5, 2),
(6, 1), (7, 3), (8, 5), (10, 3), (11, 1),
(13, 5), (15, 4), (16, 4), (18, 2), (22, 3);

-- ============================================================================
-- 6. LAVANDERIA (8 registros -> IDs 1 a 8)
-- Lotes 1 a 6 já retornaram; lotes 7 e 8 ainda estão em lavagem (NULL)
-- ============================================================================
INSERT INTO Lavanderia (data_de_envio, data_de_retorno) VALUES
('2026-10-15 09:00:00', '2026-10-17 16:00:00'), -- 1
('2026-10-28 10:30:00', '2026-10-30 15:45:00'), -- 2
('2026-11-05 08:45:00', '2026-11-07 17:00:00'), -- 3
('2026-11-16 09:00:00', '2026-11-18 16:30:00'), -- 4
('2026-11-25 10:00:00', '2026-11-27 15:00:00'), -- 5
('2026-12-02 11:00:00', '2026-12-04 14:20:00'), -- 6
('2026-12-07 08:30:00', NULL),                  -- 7 (Em lavagem)
('2026-12-08 14:00:00', NULL);                  -- 8 (Em lavagem)

-- ============================================================================
-- 7. PEDIDOS (15 registros -> IDs 1 a 15)
-- foi_devolvido: 1 = Sim, 0 = Não
-- ============================================================================
INSERT INTO Pedido (id_cliente, id_funcionario, foi_devolvido, data_retirada, data_entrega) VALUES
(1,  1, 1, '2026-10-10 10:00:00', '2026-10-13 18:00:00'), -- 1: Concluído no prazo
(2,  2, 1, '2026-10-22 14:00:00', '2026-10-25 18:00:00'), -- 2: Concluído com atraso
(3,  3, 1, '2026-11-01 09:30:00', '2026-11-04 18:00:00'), -- 3: Concluído no prazo (casamento - vários itens)
(1,  1, 1, '2026-11-12 10:00:00', '2026-11-15 18:00:00'), -- 4: Cliente 1 recorrente - concluído
(4,  4, 1, '2026-11-18 15:00:00', '2026-11-21 18:00:00'), -- 5: Concluído no prazo
(2,  2, 1, '2026-11-20 14:00:00', '2026-11-23 18:00:00'), -- 6: Cliente 2 recorrente - atraso com juros
(5,  5, 1, '2026-11-27 11:00:00', '2026-11-30 18:00:00'), -- 7: Concluído no prazo
(6,  1, 1, '2026-11-28 16:00:00', '2026-12-01 18:00:00'), -- 8: Concluído no prazo
(7,  3, 0, '2026-12-01 11:00:00', '2026-12-04 18:00:00'), -- 9: EM ATRASO (não devolvido)
(8,  2, 0, '2026-12-02 10:30:00', '2026-12-06 18:00:00'), -- 10: EM ATRASO (não devolvido)
(9,  4, 0, '2026-12-04 14:00:00', '2026-12-07 18:00:00'), -- 11: EM ATRASO (não devolvido)
(10, 5, 0, '2026-12-07 09:30:00', '2026-12-12 18:00:00'), -- 12: Em andamento dentro do prazo
(11, 1, 0, '2026-12-08 13:00:00', '2026-12-13 18:00:00'), -- 13: Em andamento dentro do prazo
(12, 3, 0, '2026-12-15 10:00:00', '2026-12-18 18:00:00'), -- 14: Reserva futura
(13, 2, 0, '2026-12-20 11:00:00', '2026-12-23 18:00:00'); -- 15: Reserva futura

-- ============================================================================
-- 8. ITENS DE PEDIDO (28 registros -> IDs 1 a 28)
-- ============================================================================
INSERT INTO Item_pedido (id_produto, id_lavanderia, id_pedido, quantidade, medida, valor_unitario) VALUES
(6,  1,    1,  1, 1.68,  520.00), -- 1: Pedido 1 - Vestido Vinho
(23, NULL, 1,  1, 0.00,   75.00), -- 2: Pedido 1 - Clutch Prata
(1,  2,    2,  1, 1.78,  380.00), -- 3: Pedido 2 - Smoking Preto
(18, NULL, 2,  1, 41.0,   95.00), -- 4: Pedido 2 - Sapato Oxford
(22, NULL, 2,  1, 0.00,   45.00), -- 5: Pedido 2 - Gravata Borboleta
(11, 3,    3,  1, 1.64, 1250.00), -- 6: Pedido 3 - Vestido Noiva Minimalista
(15, 3,    3,  3, 1.20,  160.00), -- 7: Pedido 3 - 3x Conjunto Pajem
(17, 3,    3,  2, 1.05,  175.00), -- 8: Pedido 3 - 2x Vestido Daminha
(7,  4,    4,  1, 1.68,  340.00), -- 9: Pedido 4 - Vestido Verde Esmeralda
(21, NULL, 4,  1, 36.0,  110.00), -- 10: Pedido 4 - Scarpin Nude
(2,  5,    5,  1, 1.80,  310.00), -- 11: Pedido 5 - Terno Azul Marinho
(19, NULL, 5,  1, 42.0,  105.00), -- 12: Pedido 5 - Sapato Derby
(5,  5,    6,  1, 1.76,  450.00), -- 13: Pedido 6 - Fraque Clássico
(22, NULL, 6,  1, 0.00,   45.00), -- 14: Pedido 6 - Gravata Borboleta
(13, 6,    7,  1, 1.58,  680.00), -- 15: Pedido 7 - Vestido Debutante Baile
(14, 6,    7,  1, 1.58,  320.00), -- 16: Pedido 7 - Vestido Debutante Curto
(3,  6,    8,  1, 1.85,  295.00), -- 17: Pedido 8 - Terno Cinza Grafite
(8,  NULL, 9,  1, 1.65,  360.00), -- 18: Pedido 9 - Vestido Terracota (em atraso)
(23, NULL, 9,  1, 0.00,   75.00), -- 19: Pedido 9 - Clutch Prata (em atraso)
(4,  NULL, 10, 1, 1.75,  190.00), -- 20: Pedido 10 - Blazer Linho (em atraso)
(10, NULL, 11, 1, 1.62,  410.00), -- 21: Pedido 11 - Vestido Madrinha Lavanda (em atraso)
(1,  NULL, 12, 1, 1.81,  380.00), -- 22: Pedido 12 - Smoking Preto (em uso)
(18, NULL, 12, 1, 41.0,   95.00), -- 23: Pedido 12 - Sapato Oxford (em uso)
(16, NULL, 13, 2, 1.32,  185.00), -- 24: Pedido 13 - 2x Terno Infantil (em uso)
(9,  7,    14, 1, 1.60,  390.00), -- 25: Pedido 14 - Vestido Azul Royal (na lavanderia 7)
(20, NULL, 14, 1, 37.0,  115.00), -- 26: Pedido 14 - Sandália Dourada (reservada)
(2,  8,    15, 2, 1.79,  310.00), -- 27: Pedido 15 - 2x Terno Azul Marinho (na lavanderia 8)
(22, NULL, 15, 2, 0.00,   45.00); -- 28: Pedido 15 - 2x Gravata Borboleta (reservada)

-- ============================================================================
-- 9. COSTURA (8 registros -> vinculados a id_item_pedido únicos)
-- ============================================================================
INSERT INTO Costura (id_item_pedido, descricao, data_de_envio, custo) VALUES
(1,  'Ajuste de barra em 3 cm e aperto lateral no busto',       '2026-10-08 09:00:00', 45.00),
(3,  'Bainha simples na calça social e ajuste na manga',         '2026-10-20 14:00:00', 35.00),
(6,  'Ajuste fino no corpete, alças e revisão da cauda de cetim','2026-10-28 10:00:00', 120.00),
(11, 'Ajuste de cintura na calça e alinhamento de ombro',        '2026-11-16 11:30:00', 40.00),
(15, 'Aperto no espartilho e ajuste na barra do tule',           '2026-11-24 09:15:00', 65.00),
(21, 'Bainha provisória sem corte na saia de tule',              '2026-12-03 10:00:00', 30.00),
(22, 'Ajuste rápido na barra da calça social',                   '2026-12-06 15:00:00', 25.00),
(25, 'Ajuste na fenda lateral e alça regulável',                 '2026-12-11 09:00:00', 38.00);

-- ============================================================================
-- 10. PAGAMENTOS (22 registros)
-- status_pagamento: 1 = Pago, 0 = Pendente
-- ============================================================================
INSERT INTO Pagamento (id_pedido, valor, data_pagamento, forma_pagamento, status_pagamento, juros) VALUES
(1,   595.00, '2026-10-10 10:05:00', 'PIX',                    1,  0.00), -- Pedido 1 quitado
(2,   520.00, '2026-10-22 14:10:00', 'Cartão de Crédito',      1,  0.00), -- Pedido 2 aluguel pago
(2,    52.00, '2026-10-26 11:00:00', 'PIX',                    1, 52.00), -- Pedido 2 multa atraso paga
(3,  1040.00, '2026-10-25 16:00:00', 'Transferência Bancária', 1,  0.00), -- Pedido 3 sinal casamento (50%)
(3,  1040.00, '2026-11-01 09:35:00', 'Cartão de Crédito',      1,  0.00), -- Pedido 3 quitação na retirada
(4,   450.00, '2026-11-12 10:10:00', 'Cartão de Débito',       1,  0.00), -- Pedido 4 quitado
(5,   415.00, '2026-11-18 15:05:00', 'Dinheiro',               1,  0.00), -- Pedido 5 quitado
(6,   495.00, '2026-11-20 14:15:00', 'Cartão de Crédito',      1,  0.00), -- Pedido 6 aluguel pago
(6,    49.50, '2026-11-24 10:30:00', 'Dinheiro',               1, 49.50), -- Pedido 6 multa atraso paga
(7,   500.00, '2026-11-20 11:00:00', 'PIX',                    1,  0.00), -- Pedido 7 sinal debutante
(7,   500.00, '2026-11-27 11:05:00', 'Cartão de Débito',       1,  0.00), -- Pedido 7 quitação
(8,   295.00, '2026-11-28 16:05:00', 'PIX',                    1,  0.00), -- Pedido 8 quitado
(9,   217.50, '2026-12-01 11:05:00', 'Dinheiro',               1,  0.00), -- Pedido 9 entrada paga
(9,   217.50, NULL,                  'PIX',                    0, 43.50), -- Pedido 9 saldo pendente + juros atraso
(10,  190.00, NULL,                  'PIX',                    0, 28.50), -- Pedido 10 totalmente pendente + juros atraso
(11,  205.00, '2026-12-04 14:05:00', 'PIX',                    1,  0.00), -- Pedido 11 entrada paga
(11,  205.00, NULL,                  'Cartão de Crédito',      0, 20.50), -- Pedido 11 saldo pendente + juros atraso
(12,  475.00, '2026-12-07 09:35:00', 'Cartão de Crédito',      1,  0.00), -- Pedido 12 quitado
(13,  370.00, '2026-12-08 13:10:00', 'Cartão de Débito',       1,  0.00), -- Pedido 13 quitado
(14,  252.50, '2026-12-05 15:00:00', 'PIX',                    1,  0.00), -- Pedido 14 sinal reserva
(14,  252.50, NULL,                  'Cartão de Crédito',      0,  0.00), -- Pedido 14 restante a pagar na retirada
(15,  355.00, '2026-12-08 17:20:00', 'Transferência Bancária', 1,  0.00); -- Pedido 15 sinal reserva (restante será cobrado na retirada)

COMMIT;