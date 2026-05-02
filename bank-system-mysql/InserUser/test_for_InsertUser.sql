USE banksystem;
-- Can insert
INSERT INTO Clients (clientID, cname, numTel) VALUES ('C009', 'John Doe', '123456789');


-- Cannot view Accounts
SELECT * FROM Accounts;   -- ERROR: permission denied

-- Cannot update or delete
UPDATE Accounts SET balance = 1000 WHERE accId = 'A001';  -- ERROR