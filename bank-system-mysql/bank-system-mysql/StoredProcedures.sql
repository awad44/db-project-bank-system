/***********************/
/****Stored Procedure***/
/***********************/

-- 1--
DELIMITER $$
CREATE PROCEDURE ClientToClient (
    IN p_client1 CHAR(10),
    IN p_client2 CHAR(10)
)
BEGIN
    START TRANSACTION;

    -- 1. Move all accounts from client1 to client2
    UPDATE ClientAccounts
    SET clientId = p_client2
    WHERE clientId = p_client1;

    -- 2. Move all bank operations to client2
    UPDATE BankOperations
    SET clientId = p_client2
    WHERE clientId = p_client1;

    -- 3. Delete client1
    DELETE FROM Clients
    WHERE clientID = p_client1;

    COMMIT;
END$$

DELIMITER ;


-- ---------------------
-- delete a client --
-- --------------------
CREATE PROCEDURE DeleteClient(IN p_clientId CHAR(10))
BEGIN
    START TRANSACTION;

    -- 1. Delete transfers (fromOpId)
    DELETE t
    FROM Transfers t, BankOperations bo_from
    WHERE t.fromOpId = bo_from.opId
      AND bo_from.clientId = p_clientId;

    -- 2. Delete transfers (toOpId)
    DELETE t
    FROM Transfers t, BankOperations bo_to
    WHERE t.toOpId = bo_to.opId
      AND bo_to.clientId = p_clientId;

    -- 3. Delete bank operations
    DELETE FROM BankOperations
    WHERE clientId = p_clientId;

    -- 4. Delete ClientAccounts relationships
    DELETE FROM ClientAccounts
    WHERE clientId = p_clientId;

    -- 5. Delete client
    DELETE FROM Clients
    WHERE clientId = p_clientId;

    COMMIT;

    SELECT CONCAT('Client ', p_clientId, ' deleted successfully') AS Message;
END$$

DELIMITER ;

-- --------------------
-- Add Account --------
-- --------------------
DELIMITER $$

CREATE PROCEDURE AddAccountForClient(
    IN p_clientId CHAR(10),
    IN p_accId CHAR(10),
    IN p_balance DECIMAL(10,2),
    IN p_branch VARCHAR(50)
)
BEGIN
    START TRANSACTION;

    -- Insert account
    INSERT INTO Accounts(accId, balance, dateCreation, nbrBOp)
    VALUES (p_accId, p_balance, NOW(), 0);

    -- Link account to client
    INSERT INTO ClientAccounts(clientId, accId, branch)
    VALUES (p_clientId, p_accId, p_branch);

    COMMIT;
END$$

DELIMITER ;

-- --------------------
-- Delete Account --------
-- --------------------

DELIMITER $$

CREATE PROCEDURE DeleteAccount(IN p_accId CHAR(10))
BEGIN
    START TRANSACTION;

    -- Delete related transfers 
    DELETE t
    FROM Transfers t, BankOperations bo
    WHERE (t.fromOpId = bo.opId OR t.toOpId = bo.opId)
      AND bo.accId = p_accId;

    -- Delete bank operations of this account
    DELETE FROM BankOperations
    WHERE accId = p_accId;

    -- Delete from ClientAccounts
    DELETE FROM ClientAccounts
    WHERE accId = p_accId;

    -- Delete the account itself
    DELETE FROM Accounts
    WHERE accId = p_accId;

    COMMIT;
END$$

DELIMITER ;