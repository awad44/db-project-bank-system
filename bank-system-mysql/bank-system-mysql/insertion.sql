/***************/
/*****Insert****/
/****************/

-- Clients
INSERT INTO clients (clientID, cname, numTel, nbrBOp) 
VALUES 
('C0001', 'Tania Mkanna', '123456789', 2),
('C0002', 'Mohammad Moussa', '987654321', 1);

-- Accounts
INSERT INTO accounts (accId, balance, dateCreation, nbrBOp)
VALUES
('A0001', 5000.00, '2024-01-01', 2),
('A0002', 3000.00, '2024-02-01', 1);

-- Client-Account
INSERT INTO clientaccounts (clientId, accId, branch)
VALUES
('C0001', 'A0001', 'Main'),
('C0001', 'A0002', 'Main'),
('C0002', 'A0001', 'Main');

-- BankOperations
INSERT INTO bankoperations (opId, accId, clientId, dateOp, amount, typeOp)
VALUES
(1, 'A0001', 'C0001', '2024-03-01', 1000.00, '+'),
(2, 'A0002', 'C0002', '2024-03-02', 500.00, '-'),
(3, 'A0002', 'C0002', '2024-03-02', 500.00, '-');



-- Transfers
INSERT INTO Transfers (transferId, fromAccId, toAccId, fromOpId, toOpId, amount, dateTr)
VALUES
(1, 'A0001', 'A0008', 1, 3, 200.00, '2024-03-05');

