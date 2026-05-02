USE banksystem;
/*==============================================================*/
/* DBMS name:      Microsoft SQL Server 2017                    */
/* Created on:     11/23/2025 12:20:50 AM                       */
/*==============================================================*/




/*==============================================================*/
/* Table: accounts                                              */
/*==============================================================*/
create table Accounts (
	accId CHAR(10) NOT NULL,
	balance DECIMAL(10,2),
	dateCreation DATETIME,
	nbrBOp INT,
	PRIMARY KEY (accId)
)


/*==============================================================*/
/* Table: clients                                               */
/*==============================================================*/
create table Clients (
   clientID CHAR(10) NOT NULL,
    cname VARCHAR(100),
    numTel VARCHAR(20),
    nbrBOp INT,
    PRIMARY KEY (clientID)
)

/*==============================================================*/
/* Table: bankoperations                                        */
/*==============================================================*/
create table BankOperations (
   opId INT NOT NULL,
    accId CHAR(10) NOT NULL,
    clientId CHAR(10) NOT NULL,
    dateOp DATETIME,
    amount DECIMAL(10,2),
    typeOp CHAR(1),
    PRIMARY KEY (opId),
    FOREIGN KEY (clientId) REFERENCES clients(clientID),
    FOREIGN KEY (accId) REFERENCES accounts(accId)
)

/*==============================================================*/
/* Table: clientaccounts                                        */
/*==============================================================*/
create table ClientAccounts (
   clientId CHAR(10) NOT NULL,
    accId CHAR(10) NOT NULL,
    branch VARCHAR(50),
    PRIMARY KEY (clientId, accId),
    FOREIGN KEY (clientId) REFERENCES clients(clientID),
    FOREIGN KEY (accId) REFERENCES accounts(accId)
)


/*==============================================================*/
/* Table: transfers                                             */
/*==============================================================*/
create table Transfers (
   transferId INT NOT NULL,
    fromAccId CHAR(10) NOT NULL,
    toAccId CHAR(10) NOT NULL,
    fromOpId INT NOT NULL,
    toOpId INT NOT NULL,
    amount DECIMAL(10,2),
    dateTr DATETIME,
    PRIMARY KEY (transferId),
    FOREIGN KEY (fromAccId) REFERENCES accounts(accId),
    FOREIGN KEY (toAccId) REFERENCES accounts(accId),
    FOREIGN KEY (fromOpId) REFERENCES bankoperations(opId),
    FOREIGN KEY (toOpId) REFERENCES bankoperations(opId)
)










 