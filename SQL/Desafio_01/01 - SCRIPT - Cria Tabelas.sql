CREATE TABLE Clientes (
    IDCliente    INT           NOT NULL,
    Nome         VARCHAR(100)  NOT NULL,
    Email        VARCHAR(150)  NOT NULL,
    CONSTRAINT pk_clientes PRIMARY KEY (IDCliente)
);

CREATE TABLE Pedidos (
    IDPedido    INT            NOT NULL,
    IDCliente   INT            NOT NULL,
    DataPedido  DATE           NOT NULL,
    ValorTotal  DECIMAL(10,2)  NOT NULL,
    CONSTRAINT pk_pedidos     PRIMARY KEY (IDPedido),
    CONSTRAINT fk_pedidos_cliente
        FOREIGN KEY (IDCliente)
        REFERENCES Clientes (IDCliente)
        ON DELETE CASCADE
);

CREATE TABLE ItensPedido (
    IDItem          INT            NOT NULL,
    IDPedido        INT            NOT NULL,
    Produto         VARCHAR(200)   NOT NULL,
    Quantidade      INT            NOT NULL,
    PrecoUnitario   DECIMAL(10,2)  NOT NULL,
    CONSTRAINT pk_itenspedido   PRIMARY KEY (IDItem),
    CONSTRAINT fk_itens_pedido
        FOREIGN KEY (IDPedido)
        REFERENCES Pedidos (IDPedido)
        ON DELETE CASCADE
);