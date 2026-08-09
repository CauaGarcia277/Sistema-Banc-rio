##Trigger que irá atualizar a conta após um insert na tabela de transação,
##subtraindo da conta de origem e somando na conta de destino

DELIMITER //
CREATE TRIGGER movimentacao_conta
AFTER INSERT ON transacao
FOR EACH ROW
BEGIN

UPDATE conta 
SET saldo = saldo + NEW.valor
WHERE idconta = NEW.idContaDestino;

UPDATE conta
SET saldo = saldo - NEW.valor
WHERE idconta = NEW.idContaOrigem;

END//
DELIMITER ;

##Teste
INSERT INTO Transacao (idContaOrigem,idContaDestino,idCategoria,valor,data_realizada)
VALUES(1,2,1,200.00,'2026-07-02');

##Melhor vizualizacao
SELECT co.idConta AS idConta, c.nome_cliente as nome_cliente, co.saldo AS saldo FROM conta AS co
INNER JOIN cliente AS c ON c.idCliente = co.idCliente;


##Trigger para somar o valor inserido a mais no investimento e dar baixa na conta

DELIMITER //
CREATE TRIGGER somar_investimento
AFTER INSERT ON hist_soma_invest
FOR EACH ROW
BEGIN

	UPDATE investimento
	SET valor = valor + NEW.valor
    WHERE idInvestimento = NEW.idInvestimento;
    
    UPDATE conta
    SET saldo = saldo - NEW.valor
    WHERE idConta = NEW.idConta;
    
END //
DELIMITER ;

