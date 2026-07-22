show databases;
create database BankingDB;
use BankingDB;

CREATE TABLE Customers
(
    CustomerID INT,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    Email VARCHAR(100),
    Phone VARCHAR(15)
);

CREATE TABLE Customers (
    CustomerID INT PRIMARY KEY,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    Email VARCHAR(100),
    Phone VARCHAR(15),
    AccountCreationDate DATE
);

CREATE TABLE Accounts (
    AccountID INT,
    AccountType VARCHAR(20),
    Balance DECIMAL(10,2)
);

CREATE TABLE Transactions (
    TransactionID INT,
    TransactionDate DATE,
    Amount DECIMAL(10,2),
    TransactionType VARCHAR(20)
);
insert into Transactions(TransactionID, TransactionDate, Amount, TransactionType)
values (1, "2020-08-03", 10000000.23, "Debit");
insert into Transactions(TransactionID, TransactionDate, Amount, TransactionType)
values (2, "2025-08-03", 1000000.023, "Credit");
select * from Transactions;

CREATE TABLE Branches (
    BranchID INT,
    BranchName VARCHAR(100),
    BranchAddress VARCHAR(200),
    BranchPhone VARCHAR(15)
);

CREATE TABLE AccountBranches ( 
		AssignmentDate DATE
);

CREATE TABLE Loans (
    LoanID INT,
    LoanAmount DECIMAL(10,2),
    InterestRate DECIMAL(5,2),
    StartDate DATE,
    EndDate DATE
);

ALTER TABLE Customers
ADD DateOfBirth DATE;
ALTER TABLE Customers
MODIFY Phone VARCHAR(20);
ALTER TABLE Accounts
ADD CONSTRAINT chk_MinBalance
CHECK (Balance >= 1000);
DROP TABLE AccountBranches;
ALTER TABLE Customers
ADD PRIMARY KEY (CustomerID);
ALTER TABLE Accounts
ADD CustomerID INT;

ALTER TABLE Accounts
ADD CustomerID INT;

ALTER TABLE Accounts
ADD CONSTRAINT FK_Accounts_Customers
FOREIGN KEY (CustomerID)
REFERENCES Customers(CustomerID);
ALTER TABLE Customers
MODIFY FirstName VARCHAR(50) NOT NULL;
ALTER TABLE Customers
ADD CONSTRAINT uq_Email UNIQUE (Email);
select * from Customers;
select * from Customers order by accountcreation_date;
select * from Customers order by accountcreation_date limit 1 offset 1;
select * from accounts;
select max(balance) from accounts group by AccountType;

#to find the unique accounttype
select distinct(AccountType) from accounts;
#group  by
select min(balance), AccountType from accounts group by AccountType;
select max(balance), AccountType from accounts group by AccountType;
select sum(balance), AccountType from accounts group by AccountType;
select count(balance), AccountType from accounts group by AccountType;
select avg(balance), AccountType from accounts group by AccountType;
select min(balance) as minimum_amount, max(balance), sum(balance),
count(balance), avg(balance), AccountType
from accounts group by AccountType;
#NUll handing
select * from customers;
select * from customers where email IS NULL;
select * from customers where lastname is null;
select * from customers where email is not null;
insert into loans (LoanID, LoanAmount, InterestRate, StartDate, EndDate)
values (21, 40000000, 5.6, "2025-07-23", "2028-07-20");
insert into loans (LoanID, LoanAmount, StartDate, EndDate)
values (22, 45000000, "2024-08-20", "2029-07-23");
insert into loans (LoanID, LoanAmount,InterestRate, StartDate, EndDate)
values (23, 50000000,12.5, "2023-06-03", "2028-07-20"), 
(24, 60000000,17.6, "2024-09-13", "2027-07-20"),
(25, 55000000, 15.5,"2025-10-12", "2029-12-13");
select * from loans;
select * from loans where StartDate>"2024-10-12";
select max(InterestRate) from loans;
select InterestRate from loans order by InterestRate desc limit 1;
--- Cases
select LoanID, LoanAmount, case
    when LoanAmount>58000000 then "Premium Loan"
     when LoanAmount>54000000 then "Standard Loan"
     else "Basic Loan"
     end as loan_type 
from loans;
USE bankingdb;
#rank without partition
select AccountID, Balance, rank() over (order by Balance desc) from accounts;
select AccountID, Balance ,dense_rank() over (order by Balance desc) from accounts;
update accounts set Balance= 80000 where AccountID=105;
#rank with partition
select AccountID, Balance,AccountType, rank() over 
(partition by AccountType Order by Balance desc) as 
typewise_ranking from accounts;
select AccountID, Balance,AccountType, dense_rank() over
 (partition by AccountType Order by Balance desc) as 
typewise_ranking from accounts;
update accounts set Balance=80000 where AccountID=103;
#lead and lag
select AccountID, Balance, lead(Balance) over (order by Balance desc) as lead_balance
from accounts;
select AccountID, Balance, lag(Balance) over (order by Balance desc) as lead_balance
from accounts;

select AccountID, AccountType, Balance from accounts where AccountType= "Savings" or 
AccountType= "Current";
select * from accounts;
#Membership
select AccountID, AccountType, Balance from accounts where AccountType 
in ("Savings", "Current");
#having clause 
select min(Balance), AccountType from accounts group by AccountType;
select min(Balance), AccountType from accounts group by AccountType order by min(Balance);

select min(Balance), AccountType from accounts group by AccountType
having (min(Balance)>9000) order by min(Balance);
select AccountType from accounts group by AccountType;
select distinct AccountType from accounts;
use dr320;
select * from dsda320;
select now();
select current_date();
select sysdate();











select AccountID, Balance, rank() over (partition by AccountType order by Balance) from accounts;
select AccountID, Balance ,rank() over (partition by AccountType order by balance desc) 
as ranking from accounts;
select AccountID, Balance ,dense_rank() over (partition by AccountType order by balance desc) 
as ranking from accounts;
select AccountID, Balance ,percent_rank() over (partition by AccountType order by balance desc) 
as ranking from accounts;
select AccountID, Balance ,lead(Balance) over (partition by AccountType order by balance desc) 
as ranking from accounts;
select AccountID, Balance ,lag(Balance) over (partition by AccountType order by balance desc) 
as ranking from accounts;
select * from accounts;