##TRIGGERS com BEFORE
##
##

##Caso o usuario tente fazer uma transacao e não tenha saldo o suficiente na conta
DELIMITER //

CREATE TRIGGER verifica_saldo
BEFORE INSERT ON Transacao
FOR EACH ROW
BEGIN

    DECLARE saldo_atual DECIMAL(12,2);

    SELECT saldo INTO saldo_atual 
    FROM Conta
    WHERE idConta = NEW.idContaOrigem;

    IF saldo_atual < NEW.valor THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Saldo insuficiente.';
    END IF;

END//
DELIMITER ;


## Trigger que irá verificar se o dia de inicio do investimento é igual ao dia da inserção de valor
DELIMITER //
CREATE TRIGGER verificar_dia
BEFORE INSERT ON hist_soma_invest
FOR EACH ROW
BEGIN

    DECLARE dia_investimento DATE;
    
    SELECT data_inicio INTO dia_investimento
    FROM investimento
    WHERE idInvestimento = NEW.idInvestimento;
      
    IF NEW.dia_realizado <> dia_investimento THEN
		SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT =  'O dia atual não é referente ao dia de início.';
	END IF;

END //
DELIMITER ;

##Teste
INSERT INTO hist_soma_invest (idInvestimento, idConta, valor, dia_realizado)
VALUES (1, 1,  400, '2025-01-11');

##
SELECT idinvestimento, valor FROM investimento
WHERE idInvestimento = 1;