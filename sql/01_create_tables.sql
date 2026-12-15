CREATE TABLE Categoria (
    id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    nome         VARCHAR(100) NOT NULL
);

CREATE TABLE Cliente (
    id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    nome       VARCHAR(150) NOT NULL,
    cpf        VARCHAR(14)  NOT NULL UNIQUE,
    email      VARCHAR(150) UNIQUE,
    telefone   VARCHAR(20)
);

CREATE TABLE Funcionario (
    id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    nome           VARCHAR(150) NOT NULL,
    cpf            VARCHAR(14)  NOT NULL UNIQUE,
    email          VARCHAR(150) UNIQUE,
    telefone       VARCHAR(20)
);

CREATE TABLE Lavanderia (
    id   INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    data_de_retorno TIMESTAMP,
    data_de_envio   TIMESTAMP
);

CREATE TABLE Pedido (
    id      INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    id_cliente     INTEGER NOT NULL REFERENCES Cliente (id),
    id_funcionario INTEGER NOT NULL REFERENCES Funcionario (id),
    foi_devolvido  BOOLEAN,
    data_retirada  TIMESTAMP,
    data_entrega   TIMESTAMP
);

CREATE TABLE Produto (
    id         INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    id_categoria       INTEGER NOT NULL REFERENCES Categoria (id),
    tipo               VARCHAR(50),
    tamanho            VARCHAR(20),
    cor                VARCHAR(30),
    preco              NUMERIC(10, 2),
    quantidade_estoque INTEGER DEFAULT 0,
    localizacao        VARCHAR(100)
);

CREATE TABLE Item_pedido (
    id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    id_produto     INTEGER NOT NULL REFERENCES Produto (id),
    id_lavanderia  INTEGER REFERENCES Lavanderia (id),
    id_pedido      INTEGER NOT NULL REFERENCES Pedido (id),
    quantidade     INTEGER NOT NULL,
    medida         DOUBLE PRECISION,
    valor NUMERIC(10, 2)
);

CREATE TABLE pega (
    id_produto     INTEGER NOT NULL REFERENCES Produto (id),
    id_funcionario INTEGER NOT NULL REFERENCES Funcionario (id),
    PRIMARY KEY (id_produto, id_funcionario)
);

CREATE TABLE Costura (
    id     INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    id_item_pedido INTEGER NOT NULL UNIQUE REFERENCES Item_pedido (id),
    descricao      VARCHAR(255),
    data_de_envio  TIMESTAMP,
    custo          NUMERIC(10, 2)
);

CREATE TABLE Pagamento (
    id_pagamento     INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    id_pedido        INTEGER NOT NULL REFERENCES Pedido (id),
    valor            NUMERIC(10, 2) NOT NULL,
    data_pagamento   TIMESTAMP,
    forma_pagamento  VARCHAR(50),
    status_pagamento BOOLEAN,
    juros            NUMERIC(10,2)
);