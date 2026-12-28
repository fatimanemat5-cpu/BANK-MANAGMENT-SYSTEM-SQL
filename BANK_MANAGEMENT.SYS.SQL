CREATE TABLE CUSTOMERS(
    CUST_ID INT PRIMARY KEY,
	NAME VARCHAR(100) NOT NULL,
	DOB DATE,
	PHONE VARCHAR(20),
	EMAIL VARCHAR(100) UNIQUE
);
INSERT INTO CUSTOMERS(CUST_ID,NAME,DOB,PHONE,EMAIL)
VALUES
(123,'NIMA','1-3-2001',3456123412,'AXC@123'),
(789,'RITA','2-4-2009','1234565432','QWER@432'),
(984,'ANSU','4-1-2034','4038193745','SONY@445'),
(513,'TINA','9-2-1003','9432987654','RIMA@564'),
(673,'KINA','2-2-2013','9431234654','MANI@564');

SELECT * FROM CUSTOMERS;


CREATE TABLE BRANCHES(
    BRANCH_ID INT PRIMARY KEY,
	NAME VARCHAR(100),
	ADDRESS VARCHAR(150),
	CITY VARCHAR(50)
);

INSERT INTO BRANCHES(BRANCH_ID,NAME,ADDRESS,CITY)
VALUES
(101,'MINA','JHARIYA','DHAN'),
(102,'RINA','DFARIYA','DJKHAN'),
(103,'GINA','RHARIYA','WDHAN'),
(104,'AINA','KIARIYA','DJHHAN'),
(105,'MJNA','JHAREDS','DHNHGAN');

SELECT * FROM BRANCHES

CREATE TABLE EMPLOYEE(
   EMP_ID INT PRIMARY KEY,
   BRANCH_ID INT,
   NAME VARCHAR(100),
   POSITION VARCHAR(50),
   SALARY DECIMAL(10,2),
   HIREDATE DATE,
   FOREIGN KEY (BRANCH_ID) REFERENCES  BRANCHES(BRANCH_ID)
);

INSERT INTO EMPLOYEE(EMP_ID,BRANCH_ID,NAME,POSITION,SALARY,HIREDATE)
VALUES
(201,101,'RAHUL','MANAGER',6500.00,'1-2-2005'),
(202,103,'PAHUL','CASHIER',69000.00,'11-2-2025'),
(204,102,'POOL','CLERK',7000.00,'1-12-2045'),
(203,105,'KUL','LOANOFFICER',65050.00,'1-5-2007'),
(206,104,'PUTUL','ACCOUNTANT',65400.00,'21-2-2665');

SELECT * FROM EMPLOYEE;

CREATE TABLE ACCOUNTS(
    ACC_NO INT PRIMARY KEY,
	CUST_ID INT,
	BRANCH_ID INT,
	TYPE VARCHAR(30),
	BALANCE DECIMAL(12,2),
	FOREIGN KEY (CUST_ID) REFERENCES CUSTOMERS(CUST_ID),
	FOREIGN KEY (BRANCH_ID) REFERENCES BRANCHES(BRANCH_ID)
);

INSERT INTO ACCOUNTS(ACC_NO,CUST_ID,BRANCH_ID,TYPE,BALANCE)
VALUES
(10001,123,101,'SAVINGS','2000.90'),
(10002,789,104,'SALARY','20220.00'),
(10003,123,101,'SAVINGS','5000.90'),
(10004,984,102,'CURRENT','25000.20'),
(10005,513,105,'SAVINGS','20000.90');

SELECT * FROM ACCOUNTS;

create table loan(
    loan_id int primary key,
	cust_id int,
	branch_id int,
	type varchar(30) not null,
	amount decimal(12,2)check (amount>0),
	intrest_rate decimal(5,2),
	foreign key (cust_id) references customers(cust_id),
	foreign key (branch_id) references branches(branch_id)
);
insert into loan(loan_id,cust_id,branch_id,type,amount,intrest_rate)
values
(300,123,103,'savings',2003.20,12.00),
(302,123,105,'current',5000.20,4.0),
(303,513,104,'fixed',6000.10,20.00),
(304,789,102,'savings',2000.30,5.0),
(305,123,103,'current',4000.20,2.0);

select * from loan;

create table transactions(
    transaction_id int primary key,
	acc_no int,
	type varchar(30) not null,
	amount decimal(12,2) check (amount>0),
	datetime timestamp default current_timestamp,
	foreign key (acc_no) references accounts(acc_no)
);

insert into transactions(transaction_id,acc_no,type,amount,datetime)
values
(401,10001,'savings',2000.00,'1-2-2026 10:15:00'),
(402,10002,'current',25000.00,'2-5-2025 10:00:00'),
(403,10001,'fixed',50000.00,'23-6-2028 4:15:00'),
(404,10005,'savings',1000.00,'12-2-2026 8:10:00'),
(405,10004,'current',8000.00,'9-7-2026 11:15:00');

select * from transactions;