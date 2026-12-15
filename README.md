# LocaTraje — Sistema de Locação de Roupas e Acessórios para Eventos

Projeto prático da disciplina de Banco de Dados desenvolvido para gerenciar o ciclo completo de uma locadora de trajes: atendimento, controle de estoque, ajustes sob medida na costura, higienização em lavanderia e controle financeiro parcelado.

**Integrantes:**
- Vinícius Gregório da Silva
- Guilherme Guedes Lisboa
- Luiz Augusto de Macedo Azevedo

---

## 1. Minimundo

O sistema **LocaTraje** gerencia as operações de uma locadora de roupas e acessórios para eventos. O fluxo inicia-se quando um **Cliente** realiza um **Pedido** de locação intermediado por um **Funcionário**, contendo datas de retirada, entrega prevista e controle de devolução.

Cada pedido é composto por um ou mais **Itens de Pedido**, vinculados aos **Produtos** cadastrados no catálogo (organizados por **Categoria**, tipo, cor, tamanho, preço, localização física e quantidade em estoque movimentada pelos funcionários). No ato do pedido, registra-se a quantidade, o valor unitário e as medidas específicas do cliente para cada item.

Peças que necessitam de adaptação são encaminhadas opcionalmente para a **Costura** (registrando descrição do ajuste, data de envio e custo) e passam pelo controle de higienização na **Lavanderia** (registrando datas de envio e retorno). No módulo financeiro, cada pedido pode gerar um ou mais registros de **Pagamento** (como entrada no ato da reserva e quitação na retirada), contemplando valor, data, forma de pagamento (Cartão de Crédito, Cartão de Débito, PIX, Transferência Bancária ou Dinheiro), status e eventuais juros por atraso.

---

## 2. Esquema Conceitual (DER)

- **Link público (brModelo Web):** https://app.brmodeloweb.com/publicview/6af48ae19650b05ddb7b7c22

![Esquema Conceitual LocaTraje](diagramas/conceitual.png)

---

## 3. Esquema Relacional

- **Link público:** https://app.brmodeloweb.com/publicview/6b0f802ea372ee41cec495ce

![Esquema Relacional LocaTraje](diagramas/relacional.png)

---

## 4. Conexão com o Banco de Dados

- **SGBD:** PostgreSQL 16 (hospedado em nuvem via Neon)
- **URL de Conexão (mascarada):** `postgresql://usuario:********@host/neondb?sslmode=require` *(ver `.env.example`; a credencial ativa é enviada diretamente na plataforma da disciplina)*

---

## 5. Estrutura dos Scripts SQL (`/sql`)

| Arquivo | Requisito Coberto | Responsável | Status |
| :--- | :--- | :--- | :---: |
| `sql/01_create_tables.sql` | Criação das tabelas, PKs, FKs e constraints (`CREATE TABLE`) | Luiz Augusto | Concluído |
| `sql/02_insert_dados.sql` | Carga inicial de dados para testes (`INSERT`) | Vinícius | Concluído |
| `sql/03_consultas_estoque.sql` | Consultas analíticas de estoque, categorias e catálogo | Vinícius | Concluído |
| `sql/04_consultas_financeiro.sql` | Consultas analíticas de pagamentos, juros e inadimplência | Guilherme | Concluído |
| `sql/05_consultas_operacional.sql` | Consultas analíticas de devoluções, lavanderia, costura e equipe | Luiz Augusto | Concluído |
| `sql/06_views.sql` | Criação de Views gerenciais (`CREATE VIEW`) | Guilherme | Concluído |
| `sql/07_permissoes.sql` | Controle de acesso e papéis (`CREATE ROLE`, `GRANT`, `REVOKE`) | Guilherme | Concluído |
| `sql/08_indexes.sql` | Índices de otimização de consultas (`CREATE INDEX`) | Vinícius | Concluído |
| `sql/09_transacao_acid.sql` | Bloco transacional completo (`BEGIN`, `COMMIT`, `ROLLBACK`) | Vinícius | Concluído |

---

## 6. Ordem de Execução dos Scripts

Para reproduzir o banco de dados do zero em uma instância PostgreSQL, execute os arquivos na ordem numérica de `01` a `09` (garantindo que `06_views.sql` seja executado antes de `07_permissoes.sql` devido às dependências de `GRANT`):

```bash
psql "$DATABASE_URL" -f sql/01_create_tables.sql
psql "$DATABASE_URL" -f sql/02_insert_dados.sql
psql "$DATABASE_URL" -f sql/03_consultas_estoque.sql
psql "$DATABASE_URL" -f sql/04_consultas_financeiro.sql
psql "$DATABASE_URL" -f sql/05_consultas_operacional.sql
psql "$DATABASE_URL" -f sql/06_views.sql
psql "$DATABASE_URL" -f sql/07_permissoes.sql
psql "$DATABASE_URL" -f sql/08_indexes.sql
psql "$DATABASE_URL" -f sql/09_transacao_acid.sql