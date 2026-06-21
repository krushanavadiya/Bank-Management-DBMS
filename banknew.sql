create table BankDetail(
    branchID integer primary key,
    branchName varchar(50),
    branchCity varchar(50)
)

insert into BankDetail values
(1,'Katargam','Surat'),
(2,'Alkapuri','Surat'),
(3,'Sarthana','Surat'),
(4,'RTO Circle','Bhavnagar'),
(5,'Waghawadi','Bhavnagar');

select * from BankDetail;

create table employees(
    empID int primary key,
    EmpName varchar(50),
    branchID int,
    salary int,
    city varchar(50),
    dateOFJoining date ,
    foreign key(branchID) references BankDetail(branchID)
);

insert into employees values
(101,'Krusha',1,100000,'Surat','2024-06-11'),
(102,'Aum',3,100000,'VAdodara','2025-06-30'),
(103,'Tanmay',4,100000,'Surat','2024-10-01'),
(104,'Ansh',2,100000,'Surat','2025-08-01');

select * from employees;

create table Customer
(accNo int ,
 custID INT primary key, 
 HolderName varchar(50),
 branchID int,
 city varchar(50),
 foreign key (branchID) references BankDetail(branchID)
);

insert into Customer values
(12375,11,'KN',5,'Surat'),
(12347,12,'VD',3,'Surat'),
(12363,13,'AD',4,'Bhavnagar'),
(12678,14,'VN',2,'Mumbai');

select * from Customer;

create table loan(
    loanID integer primary key ,
    custID int,
    interestRate decimal(6,2),
    amount double, 
    loanDate date,
    termYears int,
    repayDate date,
    interestAmt double,
    repayAmt Double,
    foreign key (custID) references Customer(custID)
);

insert into loan values
(1,11,10,100000,'2023-12-29',2,'2025-12-29',20000,120000),
(2,11,10,100000,'2024-2-29',1,'2025-2-28',10000,110000),
(3,12,10,100000,'2023-1-9',1,'2024-1-9',10000,110000),
(4,13,10,100000,'2025-12-29',2,'2027-12-29',20000,120000),
(5,14,10,100000,'2023-2-2',3,'2026-2-2',30000,130000),
(6,13,10,100000,'2023-12-29',2,'2025-12-29',10000,110000);

select * from loan;

create table Deposit(
    depositID integer primary key ,
    custID int,
    amount double, 
    depoDate date,
    termYears int,
    maturityDate date,
    interestRate decimal(6,2),
    interestAmt double,
    maturityAmt Double,
    foreign key (custID) references Customer(custID)
);

insert into Deposit values
(1,11,100000,'2023-12-29',2,'2025-12-29',10,20000,120000),
(2,11,100000,'2024-2-29',1,'2025-2-28',10,10000,110000),
(3,12,100000,'2023-1-9',1,'2024-1-9',10,10000,110000),
(4,13,100000,'2025-12-29',2,'2027-12-29',10,20000,120000),
(5,14,100000,'2023-2-2',3,'2026-2-2',10,30000,130000),
(6,13,100000,'2023-12-29',2,'2025-12-29',10,10000,110000);

select * from Deposit;

select current_date(),date_add(current_date(),interval 5 day);
