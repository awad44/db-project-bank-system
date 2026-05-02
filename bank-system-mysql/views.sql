/****************/
/***** Views*****/
/****************/


/*****View: All Clients and Their Accounts*****/

-- 1. View: Show all account details with their client names
CREATE OR REPLACE VIEW v_AccountClients
AS
SELECT c.clientID,c.cname,a.accID,a.balance,a.dateCreation
FROM Clients c, ClientAccounts ca, Accounts a
WHERE c.clientID = ca.clientID
  AND ca.accID = a.accID;

-- 2. View:All bank operations with account + client information
CREATE OR REPLACE VIEW v_OperationsDetails
AS
SELECT bo.opID,bo.dateOp,bo.amount,bo.typeOp,a.accID,a.balance,c.clientID,c.cname
FROM BankOperations bo, Accounts a, Clients c
WHERE bo.accID = a.accID
  AND bo.clientID = c.clientID;

-- 3. View: Transfers with full details (from account → to account)
CREATE OR REPLACE VIEW v_TransfersDetails
AS
SELECT t.transferID,t.amount,t.dateTr,t.fromAccID,a1.balance AS fromBalance, t.toAccID, a2.balance AS toBalance
FROM Transfers t, Accounts a1, Accounts a2
WHERE t.fromAccID = a1.accID
  AND t.toAccID = a2.accID;

-- 4. View: Clients and the number of accounts they own
CREATE OR REPLACE VIEW v_ClientAccountCount
AS
SELECT c.clientID,c.cname,COUNT(ca.accID) AS numberOfAccounts
FROM Clients c, ClientAccounts ca
WHERE c.clientID = ca.clientID
GROUP BY c.clientID, c.cname;