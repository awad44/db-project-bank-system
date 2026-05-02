
-- 1 --
DELIMITER $$

CREATE PROCEDURE ShowAccountsAndTransfers()
BEGIN
    -- 1. Variable declarations must come first
    DECLARE done INT DEFAULT 0;
    DECLARE accId CHAR(10);
    DECLARE balance DECIMAL(10,2);
    DECLARE nbrBOp INT;

    -- 2. Cursor declaration
    DECLARE account_cursor CURSOR FOR
        SELECT accId, balance, nbrBOp FROM Accounts;

    -- 3. Handler for end of cursor
    DECLARE CONTINUE HANDLER FOR NOT FOUND SET done = 1;

    -- 4. Open the cursor
    OPEN account_cursor;

    -- 5. Loop through the cursor rows
    WHILE done = 0 DO
        FETCH account_cursor INTO accId, balance, nbrBOp;

        IF done = 0 THEN
            -- Display account info
            SELECT '================================' AS Message;
            SELECT CONCAT('Account ID: ', accId) AS Message;
            SELECT CONCAT('Balance: ', balance) AS Message;
            SELECT CONCAT('Number of Operations: ', nbrBOp) AS Message;
            SELECT 'Transfers involving this account:' AS Message;

            -- Show transfers
            SELECT t.*
            FROM Transfers t, Accounts a
            WHERE (t.fromAccId = a.accId OR t.toAccId = a.accId)
              AND a.accId = accId;
        END IF;
    END WHILE;

    -- 6. Close the cursor
    CLOSE account_cursor;
END$$

DELIMITER ;


-- 2
DELIMITER $$

CREATE PROCEDURE ShowClientsAndAccounts()
BEGIN
    DECLARE done INT DEFAULT 0;
    DECLARE clientId CHAR(10);
    DECLARE cname VARCHAR(100);
    DECLARE numTel VARCHAR(20);

    -- Declare cursor
    DECLARE client_cursor CURSOR FOR
        SELECT clientId, cname, numTel
        FROM Clients;

    -- Handler for end of cursor
    DECLARE CONTINUE HANDLER FOR NOT FOUND SET done = 1;

    OPEN client_cursor;

    -- Loop through the cursor rows
    WHILE done = 0 DO
        FETCH client_cursor INTO clientId, cname, numTel;

        IF done = 0 THEN
            -- Display client info
            SELECT CONCAT('Client ID: ', clientId) AS Message;
            SELECT CONCAT('Name: ', cname) AS Message;
            SELECT CONCAT('Phone: ', numTel) AS Message;
            SELECT 'Accounts:' AS Message;

            -- Display accounts for this client
            SELECT ca.accId, a.balance, a.nbrBOp
            FROM ClientAccounts ca, Accounts a
            WHERE ca.accId = a.accId
              AND ca.clientId = clientId;

            -- Display bank operations for each account of this client
            SELECT b.opId, b.accId, b.dateOp, b.amount, b.typeOp
            FROM BankOperations b, ClientAccounts ca
            WHERE b.accId = ca.accId
              AND b.clientId = clientId;
        END IF;
    END WHILE;

    CLOSE client_cursor;
END$$

DELIMITER ;

-- 3--
DELIMITER $$

CREATE PROCEDURE ShowOperationsTransfers()
BEGIN
    DECLARE done INT DEFAULT 0;
    DECLARE opId INT;
    DECLARE accId CHAR(10);
    DECLARE clientId CHAR(10);

    -- Declare cursor
    DECLARE op_cursor CURSOR FOR
        SELECT opId, accId, clientId
        FROM BankOperations;

    -- Handler for end of cursor
    DECLARE CONTINUE HANDLER FOR NOT FOUND SET done = 1;

    OPEN op_cursor;

    -- Loop through the cursor rows
    WHILE done = 0 DO
        FETCH op_cursor INTO opId, accId, clientId;

        IF done = 0 THEN
            -- Display operation ID
            SELECT CONCAT('--- Operation ID: ', opId) AS Message;

            -- Show transfers that include this operation
            SELECT *
            FROM Transfers
            WHERE fromOpId = opId OR toOpId = opId;
        END IF;
    END WHILE;

    CLOSE op_cursor;
END$$
DELIMITER ;

CALL ShowAccountsAndTransfers();
