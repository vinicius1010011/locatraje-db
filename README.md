# LocaTraje — Sistema de Locação de Roupas e Acessórios para Eventos

Projeto prático da disciplina de Banco de Dados desenvolvido para gerenciar o ciclo completo de uma locadora de trajes: atendimento, controle de estoque, ajustes sob medida na costura, higienização em lavanderia e controle financeiro parcelado.

**Integrantes:**
* Vinícius Gregório da Silva
* Guilherme Guedes Lisboa
* Luiz Augusto de Macedo Azevedo

---

## 1. Minimundo

O sistema **LocaTraje** gerencia as operações de uma locadora de roupas e acessórios para eventos. O fluxo inicia-se quando um **Cliente** realiza um **Pedido** de locação intermediado por um **Funcionário**, contendo datas de retirada, entrega prevista e controle de devolução.

Cada pedido é composto por um ou mais **Itens de Pedido**, vinculados aos **Produtos** cadastrados no catálogo (organizados por **Categoria**, tipo, cor, tamanho, preço, localização física e quantidade em estoque movimentada pelos funcionários). No ato do pedido, registra-se a quantidade, o valor unitário e as medidas específicas do cliente para cada item.

Peças que necessitam de adaptação são encaminhadas opcionalmente para a **Costura** (registrando descrição do ajuste, data de envio e custo) e, na sequência, para a **Lavanderia** (registrando datas de envio/retorno e custo de higienização) antes da retirada pelo cliente. No módulo financeiro, cada pedido pode gerar um ou mais registros de **Pagamento** (como entrada no ato da reserva e quitação na retirada), contemplando valor, data, forma de pagamento (Cartão, PIX, Dinheiro ou Boleto), status e eventuais juros por atraso.

---

## 2. Esquema Conceitual (DER)

* **Link público (brModelo Web):** https://app.brmodeloweb.com/publicview/6af48ae19650b05ddb7b7c22

![Esquema Conceitual LocaTraje](diagramas/conceitual.png)

---

## 3. Esquema Relacional

* **Link público:** https://app.brmodeloweb.com/publicview/6b0f802ea372ee41cec495ce

![Esquema Relacional LocaTraje](diagramas/relacional.png)

---

## 4. Conexão com o Banco de Dados

* **SGBD:** PostgreSQL (hospedado em nuvem)
* **URL de Conexão (mascarada):** `postgresql://usuario:********@host/locatraje?sslmode=require` *(ver `.env.example`; a credencial ativa é enviada diretamente na plataforma da disciplina)*

---

## 5. Estrutura dos Scripts SQL (`/sql`)

| Arquivo | Requisito Coberto | Responsável | Prazo |
| :--- | :--- | :--- | :---: |
| `sql/01_create_tables.sql` | Criação das tabelas, PKs, FKs e constraints (`CREATE TABLE`) | Luiz Augusto | 04/12 |
| `sql/02_insert_dados.sql` | Carga inicial de dados para testes (`INSERT`) | Vinícius | 05/12 |
| `sql/03_consultas_estoque.sql` | Consultas SQL 01 a 05 (Estoque, Categorias e Catálogo) | Vinícius | 08/12 |
| `sql/04_consultas_financeiro.sql` | Consultas SQL 06 a 10 (Pagamentos, Juros e Inadimplência) | Guilherme | 08/12 |
| `sql/05_consultas_operacional.sql` | Consultas SQL 11 a 15 (Costura, Lavanderia e Clientes) | Luiz Augusto | 08/12 |
| `sql/06_views.sql` | Criação de Views gerenciais (`CREATE VIEW`) | Guilherme | 08/12 |
| `sql/07_permissoes.sql` | Controle de acesso e papéis (`CREATE ROLE`, `GRANT`, `REVOKE`) | Guilherme | 08/12 |
| `sql/08_indexes.sql` | Índices de otimização de consultas (`CREATE INDEX`) | Vinícius | 08/12 |
| `sql/09_transacao_acid.sql` | Bloco transacional completo (`BEGIN`, `COMMIT`, `ROLLBACK`) | Luiz Augusto | 08/12 |
