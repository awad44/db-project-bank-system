-- Read-only user
CREATE USER 'auditUser'@'localhost' IDENTIFIED BY 'AuditPass123!';
GRANT SELECT ON banksystem.* TO 'auditUser'@'localhost';

-- Insert user
CREATE USER 'insertUser'@'localhost' IDENTIFIED BY 'InsertPass123!';

GRANT INSERT ON banksystem.Accounts TO 'insertUser'@'localhost';
GRANT INSERT ON banksystem.Clients TO 'insertUser'@'localhost';
GRANT INSERT ON banksystem.BankOperations TO 'insertUser'@'localhost';
GRANT INSERT ON banksystem.Transfers TO 'insertUser'@'localhost';
GRANT INSERT ON banksystem.ClientAccounts TO 'insertUser'@'localhost';

-- Read only BankOperations
GRANT SELECT ON banksystem.BankOperations TO 'insertUser'@'localhost';

FLUSH PRIVILEGES;

