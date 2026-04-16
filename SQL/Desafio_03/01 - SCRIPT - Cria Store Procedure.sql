CREATE PROCEDURE sp_ExcluirItensPedido
    @IDPedido INT
AS
BEGIN
    SET NOCOUNT ON;

    DECLARE @Mensagem VARCHAR(500);

    IF NOT EXISTS (SELECT 1 FROM Pedidos WHERE IDPedido = @IDPedido)
    BEGIN
        RAISERROR('Pedido não encontrado.', 16, 1);
        RETURN;
    END

    IF NOT EXISTS (SELECT 1 FROM ItensPedido WHERE IDPedido = @IDPedido)
    BEGIN
        RAISERROR('Nenhum lancamento encontrado para o pedido informado.', 16, 1);
        RETURN;
    END

    BEGIN TRY
        BEGIN TRANSACTION;

            DELETE FROM ItensPedido
            WHERE IDPedido = @IDPedido;

        COMMIT TRANSACTION;

        SELECT 'Lancamentos removidos com sucesso.' AS Mensagem;

    END TRY
    BEGIN CATCH
        ROLLBACK TRANSACTION;

        SET @Mensagem = ERROR_MESSAGE();
        RAISERROR(@Mensagem, 16, 1);

    END CATCH;
END;