create database Bankingsystem;
use Bankingsystem;

create table clients (
	client_id int auto_increment primary key,
    client_name varchar(50),
    email varchar(100),
    phone int(20));
    
create table accounts (
	account_id int auto_increment primary key,
    client_id int not null,
    account_number varchar(20) unique not null,
    balance decimal (15, 2) not null,
    foreign key (client_id) references clients(client_id));
    
create table transactions (
	transaction_id int auto_increment primary key,
    account_id int not null,
    amount decimal (15, 2) not null,
    foreign key (account_id) references accounts (account_id));

alter table transactions
add transaction_type varchar(20) not Null;
    
create table loans (
	loan_id int auto_increment primary key,
    client_id int not null,
    loan_amount decimal(15,2),
    interest_rate decimal(5,2),
    foreign key (client_id) references clients (client_id));
    
insert into clients (client_name, email, phone)
values ('B.Bat', 'bat@gmail.com', '99115678'),
		('S.Saraa', 'sar@gmail.com', '99193456');
        
insert into accounts (client_id, account_number, balance)
values (1, 'MN870005005040444748', 15000000.00),
(2, 'MN870005005017239692', 5000000.00);

insert into transactions (account_id, amount, transaction_type)
values (1, 100000, 'deposit'),
(1, 1000000, 'withdraw'),
(2, 500000, 'deposit');

insert into loans (client_id, loan_amount, interest_rate)
values (1, 200000, 2.9),
(2, 500000, 2.98);

select c.client_name, a.account_number, t.amount, t.transaction_type
from clients c
join accounts a on c.client_id = a.client_id
join transactions t on a.account_id = t.account_id;

select account_id, count(*) as transaction_count
from transactions
group by account_id;

select account_id, count(*) as total_transactions
from transactions
group by account_id
order by total_transactions desc
limit 1;

select c.client_id, c.client_name, count(t.transaction_id) as txn_count
from clients c
join accounts a on c.client_id = a.client_id
join transactions t on a.account_id = t.account_id
group by c.client_id, c.client_name
having count(t.transaction_id) >= 2;
