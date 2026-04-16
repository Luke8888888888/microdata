INSERT INTO Clientes (IDCliente, Nome, Email) VALUES
(1, 'Ana Silva',       'ana.silva@email.com'),
(2, 'Bruno Costa',     'bruno.costa@email.com'),
(3, 'Carla Mendes',    'carla.mendes@email.com'),
(4, 'Diego Ferreira',  'diego.ferreira@email.com'),
(5, 'Elena Rodrigues', 'elena.rodrigues@email.com');

INSERT INTO Pedidos (IDPedido, IDCliente, DataPedido, ValorTotal) VALUES
(1,  1, '2025-01-10', 349.80),
(2,  1, '2025-02-03', 129.90),
(3,  2, '2025-01-15', 899.50),
(4,  2, '2025-03-22', 210.00),
(5,  3, '2025-02-28', 74.70),
(6,  4, '2025-03-05', 1250.00),
(7,  4, '2025-03-18', 540.30),
(8,  5, '2025-04-01', 89.90);

INSERT INTO ItensPedido (IDItem, IDPedido, Produto, Quantidade, PrecoUnitario) VALUES
(1,  1, 'Teclado Mecânico',      1, 249.90),
(2,  1, 'Mouse Gamer',           2,  49.95),

(3,  2, 'Mousepad XL',           1,  79.90),
(4,  2, 'Hub USB 7 portas',      1,  50.00),

(5,  3, 'Monitor 24" Full HD',   1, 799.00),
(6,  3, 'Cabo HDMI 2m',          2,  50.25),

(7,  4, 'Webcam HD',             1, 150.00),
(8,  4, 'Suporte para Monitor',  1,  60.00),

(9,  5, 'Carregador USB-C',      3,  24.90),

(10, 6, 'Notebook Stand',        1, 189.90),
(11, 6, 'SSD Externo 1TB',       1, 459.90),

(13, 7, 'Headset Bluetooth',     1, 320.00),
(14, 7, 'Cabo USB-C 2m',         3,  40.10),

(15, 8, 'Película para Tablet',  1,  29.90),
(16, 8, 'Capa para Notebook',    1,  60.00);