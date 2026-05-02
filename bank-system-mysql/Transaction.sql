
-- 1- -
-- Bank operation----
DELIMITER $$

CREATE PROCEDURE BankOperation(
    IN p_accId CHAR(10),
    IN p_clientId CHAR(10),
    IN p_amount DECIMAL(18,2),
    IN p_typeOp CHAR(1)
)
BEGIN
    DECLARE current_balance DECIMAL(18,2);
    DECLARE next_opId INT;
    DECLARE can_continue BOOLEAN DEFAULT TRUE;

    START TRANSACTION;

    -- 1. Check if client owns the account
    IF NOT EXISTS (
        SELECT 1 FROM ClientAccounts
        WHERE accId = p_accId AND clientId = p_clientId
    ) THEN
        SET can_continue = FALSE;
        SELECT 'Error: This client does NOT own this account' AS Message;
    END IF;

    -- 2. Check if account exists
    IF can_continue THEN
        SELECT balance INTO current_balance
        FROM Accounts
        WHERE accId = p_accId;

        IF current_balance IS NULL THEN
            SET can_continue = FALSE;
            SELECT 'Error: Account does not exist' AS Message;
        END IF;
    END IF;

    -- 3. Check withdrawal
    IF can_continue AND p_typeOp = 'W' AND current_balance < p_amount THEN
        SET can_continue = FALSE;
        SELECT 'Error: Insufficient balance' AS Message;
    END IF;

    -- 4. Proceed only if all checks passed
    IF can_continue THEN
        -- Generate next operation ID
        SELECT COALESCE(MAX(opId),0) + 1 INTO next_opId
        FROM BankOperations;

        -- Insert the operation
        INSERT INTO BankOperations(opId, accId, clientId, dateOp, amount, typeOp)
        VALUES(next_opId, p_accId, p_clientId, NOW(), p_amount, p_typeOp);


        COMMIT;
        SELECT 'Operation completed successfully' AS Message;
    ELSE
        ROLLBACK;
    END IF;

END$$

DELIMITER ;


-- 2-- ---------------------
-- PerformMoneyTransfer--
-- ---------------------
DELIMITER $$

CREATE PROCEDURE PerformMoneyTransfer (
    IN p_fromAcc CHAR(10),
    IN p_toAcc CHAR(10),
    IN p_amount DECIMAL(18,2)
)
BEGIN
    DECLARE from_balance DECIMAL(18,2);
    DECLARE to_balance DECIMAL(18,2);
    DECLARE transfer_id INT;
    DECLARE op_id_from INT;
    DECLARE op_id_to INT;
    DECLARE can_continue BOOLEAN DEFAULT TRUE;

    START TRANSACTION;

    -- 1. Check if source account exists
    SELECT balance INTO from_balance
    FROM Accounts
    WHERE accId = p_fromAcc;

    IF from_balance IS NULL THEN
        SET can_continue = FALSE;
        SELECT 'Error: Source account not found' AS Message;
    END IF;

    -- 2. Check if destination account exists
    IF can_continue THEN
        SELECT balance INTO to_balance
        FROM Accounts
        WHERE accId = p_toAcc;

        IF to_balance IS NULL THEN
            SET can_continue = FALSE;
            SELECT 'Error: Destination account not found' AS Message;
        END IF;
    END IF;

    -- 3. Check sufficient balance
    IF can_continue AND from_balance < p_amount THEN
        SET can_continue = FALSE;
        SELECT 'Error: Insufficient balance' AS Message;
    END IF;

    -- 4. Perform transfer
    IF can_continue THEN
        -- Generate next transfer ID
        SELECT COALESCE(MAX(transferId),0) + 1 INTO transfer_id
        FROM Transfers;

        -- Generate next operation IDs
        SELECT COALESCE(MAX(opId),0) + 1 INTO op_id_from
        FROM BankOperations;

        SET op_id_to = op_id_from + 1;

        -- Insert withdrawal operation (from source)
        INSERT INTO BankOperations(opId, accId, clientId, dateOp, amount, typeOp)
        SELECT op_id_from, accId, clientId, NOW(), p_amount, 'W'
        FROM ClientAccounts
        WHERE accId = p_fromAcc;

        -- Insert deposit operation (to destination)
        INSERT INTO BankOperations(opId, accId, clientId, dateOp, amount, typeOp)
        SELECT op_id_to, accId, clientId, NOW(), p_amount, 'D'
        FROM ClientAccounts
        WHERE accId = p_toAcc;

        -- Insert transfer with correct foreign keys
        INSERT INTO Transfers(transferId, fromAccId, toAccId, fromOpId, toOpId, amount, dateTr)
        VALUES (transfer_id, p_fromAcc, p_toAcc, op_id_from, op_id_to, p_amount, NOW());

       

        COMMIT;
        SELECT 'Transfer completed successfully' AS Message;
    ELSE
        ROLLBACK;
    END IF;

END$$

DELIMITER ;

