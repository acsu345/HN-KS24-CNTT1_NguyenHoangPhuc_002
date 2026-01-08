drop database if exists hackathon;
create database hackathon;
use hackathon;

create table Customers (
	customer_id varchar(10) primary key ,
    full_name varchar(100) not null,
    phone varchar(15) not null unique,
    address varchar(200) not null
);

create table InsuranceAgents (
	agent_id varchar(10) primary key,
    full_name varchar(100) not null,
    region varchar(50) not null,
    years_of_experience int check( years_of_experience >= 0 ),
    commission_rate decimal(5,2) check( commission_rate >= 0 )
); 

create table Policies (
	policy_id int primary key auto_increment,
    customer_id varchar(10),
    agent_id varchar(10),
    start_date timestamp not null,
    end_date timestamp not null,
    status enum ('Active', 'Expired', 'Cancelled'),
    foreign key(customer_id) references Customers(customer_id),
    foreign key(agent_id) references InsuranceAgents(agent_id)
);

create table ClaimPayments (
	payment_id int primary key auto_increment,
    policy_id int,
    payment_method varchar(50) not null,
    payment_date timestamp default current_timestamp,
    amount decimal(15,2)  check( amount >= 0),
    foreign key (policy_id) references Policies(policy_id)
);

insert into Customers values
('C001', 'Nguyen Van An', '0912345678', 'Hanoi, Vietnam'),
('C002','Tran Thi Binh','0923456789','Ho Chi Minh,Vietnam'),
('C003', 'Le Minh Chau', '0934567890','Da Nang,Vietnam'),
('C004', 'Pham Hoang Duc',' 0945678901', 'Can Tho, Vietnam'),
('C005','Vu Thi Hoa', '0956789012','Hai Phong,Vietnam');

insert into InsuranceAgents values 
('A001',' Nguyen Van Minh', 'Mien Bac', 10, 5.50),
('A002' ,'Tran Thi Lan', 'Mien Nam', 15, 7.00),
('A003', 'Le Hoang Nam', 'Mien Trung' ,8 ,4.50),
('A004', 'Pham Quang Huy', 'Mien Tay' ,20, 8.00),
('A005', 'Vu Thi Mai' ,'Mien Bac', 5 ,3.50);

insert into Policies (customer_id, agent_id, start_date, end_date, status ) values
('C001', 'A001', '2024-01-01 08:00:00', '2025-01-01 08:00:00', 'Active'),
('C002', 'A002', '2024-02-01 09:30:00', '2025-02-01 09:30:00', 'Active'),
('C003', 'A003', '2023-03-02 10:00:00', '2024-03-02 10:00:00', 'Expired'),
('C004', 'A004', '2024-05-02 14:00:00', '2025-05-02 14:00:00', 'Active'),
('C005', 'A004', '2024-06-03 15:30:00', '2025-06-03 15:30:00', 'Cancelled');

insert into ClaimPayments(policy_id, payment_method, payment_date, amount) values
(1, 'Bank Transfer', '2024-05-01 08:45:00', '5000000.00'),
(2, 'Bank Transfer', '2024-06-01 10:00:00', '7500000.00'),
(4, 'Cash', '2024-08-02 15:00:00', '2000000.00'),
(1, 'Bank Transfer', '2024-09-04 11:00:00', '3000000.00'),
(3, 'Credit Card', '2023-10-05 14:00:00', '1500000.00');
-- Thay đổi dữ liệu trong bảng 
update Customers set address = 'District1, Ho Chi Minh City' where customer_id = 'C002';
update InsuranceAgents set years_of_experience = 12, commission_rate = '7.00' where agent_id = 'A001';

-- Truy vấn cơ bản
select agent_id,
		full_name,
        region
from InsuranceAgents where years_of_experience > 8;

select customer_id,
		full_name,
        phone 
from Customers where full_name like 'Nguyen%';

select policy_id,
		start_date,
        status
from Policies order by start_date desc;

select * from ClaimPayments where payment_method = 'Bank Transfer'  limit 3 offset 0;

select agent_id,
		full_name
from InsuranceAgents limit 3 offset 2;

-- Truy vấn nâng cao

select 
    p.policy_id,
    c.full_name as customer_name,
    i.full_name as agent_name
from Policies p
join Customers c on p.customer_id = c.customer_id
join InsuranceAgents i on p.agent_id = i.agent_id
where p.status = 'Active';

select i.agent_id,
		i.full_name,
        p.policy_id,
        count(p.policy_id) as total_policy
from Policies p 
left join InsuranceAgents i 
on i.agent_id = p.agent_id
group by p.policy_id
having count(p.policy_id) >= 0;
 
select payment_method,sum(amount) as total_payout
from Claimpayments
group by payment_method;

select i.agent_id, i.full_name, count(p.policy_id) as total_policies
from Insuranceagents i
join Policies p on p.agent_id = i.agent_id
group by i.agent_id, i.full_name
having count(p.policy_id) >= 1
order by total_policies desc, i.agent_id;