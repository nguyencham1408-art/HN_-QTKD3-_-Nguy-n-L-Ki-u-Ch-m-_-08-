-- Phần 1: Câu 1
create database HotelManagement;
use HotelManagement;

create table Customers (
CustomerId varchar(10) primary key,
FullName varchar (100) not null,
IdentityCard varchar(20) unique,
PhoneNumber varchar(15) 
);

create table Rooms (
RoomId varchar(10) primary key,
RoomType enum('Standard', 'VIP', 'Suite'),
Price  decimal(10, 2),
Capacity int
);

create table Bookings (
CustomerId varchar(10), 
foreign key (CustomerId) references Customers(CustomerId),
RoomId varchar(10), 
foreign key (RoomId) references Rooms(RoomId),
primary key (CustomerId, RoomId),
Checkindate date,
CheckOutDate date,
Deposit decimal(10,2)
);

 drop table bookings
 -- Phần 2: Câu
insert into Customers (CustomerId,FullName,IdentityCard,PhoneNumber) values
('KH001', 'Nguyen Van Hung', '123456789', '0901111111'),
('KH002', 'Tran Thi Mai', '987654321', '0902222222'),
('KH003', 'Le Van Long', '111222333', '0903333333'),
('KH004', 'Pham Thi Lan', '444555666', '0904444444'),
('KH005', 'Hoang Van Dat', '777888999', '0905555555');

insert into Rooms(RoomId,RoomType,Price,Capacity) values
('P101', 'Standard', 500.00, 2),
('P102', 'Standard', 500.00, 2),
('P201', 'VIP', 1000.00, 4);

insert into Bookings(CustomerId,RoomId,CheckInDate,CheckOutDate,Deposit) values
('KH001', 'P101', '2023-12-01', '2023-12-05', 200.00),
('KH001', 'P201', '2023-12-10', '2023-12-12', 500.00),
('KH002', 'P102', '2023-12-05', '2023-12-08', 200.00),
('KH003', 'P201', '2023-12-15', '2023-12-20', 500.00),
('KH004', 'P101', '2023-12-20', '2023-12-25', 100.00),
('KH004', 'P102', '2023-12-25', '2023-12-28', 100.00),
('KH005', 'P201', '2023-12-28', '2024-01-02', 600.00);

-- Câu 3
update Rooms
set Price = '1200.00'
where RoomId = 'P201';

update Bookings
set CheckOutDate = '2023-12-06'
where CustomerId = 'KH001' and RoomId = 'P101';

-- Phần 3: Câu 4
select RoomId, Price, Capacity
from Rooms
where RoomType = 'Standard';

select FullName, PhoneNumber
from Customers
where PhoneNumber like '090%';

select CustomerId, RoomId, Deposit
from Bookings 
where Deposit > 400;

select FullName
from Customers
where FullName like '%Van%';

select CustomerId,RoomId,CheckInDate
from Bookings
order by CheckInDate asc;

select RoomId,RoomType,Price,Capacity
from Rooms 
order by Price desc
limit 1;

-- Câu 5
select RoomId, sum(Deposit) as Totalmoney
from Bookings
group by RoomId;

select CustomerId, count(*) as NumberOfBookings
from Bookings
group by CustomerId;


















