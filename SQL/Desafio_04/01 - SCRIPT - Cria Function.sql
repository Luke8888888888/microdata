CREATE FUNCTION fn_PedidosCliente
(
    @IDCliente INT
)
RETURNS TABLE
AS
RETURN
(
    SELECT
        p.IDPedido,
        p.DataPedido,
        i.Produto,
        i.Quantidade,
        i.PrecoUnitario,
        i.Quantidade * i.PrecoUnitario AS Subtotal
    FROM Pedidos p
    INNER JOIN ItensPedido i ON i.IDPedido = p.IDPedido
    WHERE p.IDCliente = @IDCliente
);

