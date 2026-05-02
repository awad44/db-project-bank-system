/***********************/
/****Functions*********/
/***********************/

-- 1--
DELIMITER $$

CREATE FUNCTION GetTotalBalance(p_clientId CHAR(10))
RETURNS DECIMAL(18,2)
DETERMINISTIC
BEGIN
    DECLARE total DECIMAL(18,2);

    SELECT SUM(a.balance) INTO total
    FROM Accounts a, ClientAccounts ca
    WHERE a.accId = ca.accId
      AND ca.clientId = p_clientId;

    RETURN IFNULL(total, 0);
END$$

DELIMITER ;

-- 3--
DELIMITER $$

CREATE FUNCTION GetClientAccountCount(p_clientId CHAR(10))
RETURNS INT
DETERMINISTIC
BEGIN
    DECLARE count_accounts INT;

    SELECT COUNT(*) INTO count_accounts
    FROM ClientAccounts
    WHERE clientId = p_clientId;

    RETURN IFNULL(count_accounts, 0);
END$$

DELIMITER ;