DELIMITER $$

CREATE TRIGGER trg_UpdateClientAccount_AfterInsert
AFTER INSERT ON BankOperations
FOR EACH ROW
BEGIN
    -- Update Accounts balance based on typeOp
    IF NEW.typeOp = 'D' THEN
        UPDATE Accounts
        SET balance = balance + NEW.amount,
            nbrBOp = nbrBOp + 1
        WHERE accId = NEW.accId;
    ELSEIF NEW.typeOp = 'W' THEN
        UPDATE Accounts
        SET balance = balance - NEW.amount,
            nbrBOp = nbrBOp + 1
        WHERE accId = NEW.accId;
    ELSE
        -- If typeOp is neither 'D' nor 'W', just increment nbrBOp
        UPDATE Accounts
        SET nbrBOp = nbrBOp + 1
        WHERE accId = NEW.accId;
    END IF;

    -- Update Clients: increment number of bank operations
    UPDATE Clients
    SET nbrBOp = nbrBOp + 1
    WHERE clientID = NEW.clientId;
END$$

DELIMITER ;