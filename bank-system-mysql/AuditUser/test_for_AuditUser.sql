USE banksystem;
SHOW TABLES;
-- can view 
SELECT * FROM Accounts;

-- connot insert
INSERT INTO clients (clientID, cname, numTel, nbrBOp) 
VALUES 
('C1', 'Tania Mkanna', '123456789', 2);