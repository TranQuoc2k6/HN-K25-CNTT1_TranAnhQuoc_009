create database hackathon;
use hackathon;

-- 1.  Tạo 4 bảng Passengers, Airlines, Flights, Bookings với cấu trúc và kiểu dữ liệu hợp lý. Đảm bảo có các khóa chính (PK) và khóa ngoại (FK) để liên kết các bảng.
create table passengers (
	passenger_id varchar(5) primary key,
    full_name varchar(100) not null,
    email varchar(100) unique,
    phone varchar(100) unique
);

create table airlines (
	airline_id varchar(5) primary key,
    airline_name varchar(100) unique not null
);

create table flights (
	flight_id varchar(5) primary key,
	route_name varchar(100) not null,
    airline_id varchar(5) not null,
	foreign key (airline_id) references airlines (airline_id),
    ticket_price decimal(10,2) not null,
    available_seats int not null
);

create table bookings (
	booking_id int primary key auto_increment,
    passenger_id varchar(5) not null,
    foreign key (passenger_id) references passengers (passenger_id),
    flight_id varchar(5) not null,
    foreign key (flight_id) references flights (flight_id),
    status varchar (20),
    booking_date date not null
);

-- 2. Thêm dữ liệu vào 4 bảng đã tạo:
insert into passengers (passenger_id, full_name, email, phone)
values 
	('P01', 'Trần Văn Bình', 'binh.tv@gmail.com', '0981111111'),
	('P02', 'Lê Thị Hoa', 'hoa.lt@gmail.com', '0982222222'),
	('P03', 'Nguyễn Trọng Tuấn', 'tuan.nt@gmail.com', '0983333333'),
	('P04', 'Hoàng Minh Châu', 'chau.hm@gmail.com', '0984444444'),
	('P05', 'Đinh Kiều Oanh', 'oanh.dk@gmail.com', '0985555555');
    
insert into airlines (airline_id, airline_name)
values
	('A01', 'Vietnam Airlines'),
	('A02', 'VietJet Air'),
	('A03', 'Bamboo Airways'),
	('A04', 'Pacific Airlines');
    
insert into flights (flight_id, route_name, airline_id, ticket_price, available_seats)
values 
	('F01', 'HN-HCM', 'A01', 2500000, 50),
	('F02', 'HN-DN', 'A01', 1500000, 30),
	('F03', 'HN-DN', 'A02', 1200000, 40),
	('F04', 'HN-PQ', 'A03', 3000000, 20),
	('F05', 'HN-DL', 'A04', 1000000, 15);
    
insert into bookings (passenger_id, flight_id, status, booking_date)
values 
	('P01', 'F01', 'Booked', '2025-10-01'),
	('P02', 'F03', 'Boarded', '2025-10-02'),
	('P01', 'F02', 'Boarded', '2025-10-03'),
	('P04', 'F05', 'Cancelled', '2025-10-04'),
	('P05', 'F01', 'Booked', '2025-10-05');
    
select * from passengers;
select * from airlines;
select * from flights;
select * from bookings;
    
-- 3. Chuyến bay 'HN-PQ' vừa được tăng cường tàu bay lớn hơn, hãy tăng available_seats thêm 10 ghế và tăng ticket_price lên 5%.
update flights
set available_seats = 10, ticket_price = ticket_price * 1.05
where route_name = 'HN-PQ';

-- 4. Cập nhật số điện thoại của hành khách có passenger_id = 'P03' thành '0999999999'.
update passengers
set phone = '0999999999'
where passenger_id = 'P03';

-- 5. Xóa tất cả các bản ghi đặt vé trong bảng Bookings có trạng thái là 'Cancelled' và được đặt trước ngày '2025-10-03'.
delete from bookings 
where status = 'Cancelled' and booking_data < '2025-10-03';

-- 6. Liệt kê các chuyến bay gồm flight_id, route_name, ticket_price có giá vé từ 1,200,000 đến 2,500,000 và đang có available_seats > 0. 
select flight_id, route_name, ticket_price 
from flights
where ticket_price between 1200000 and 2500000 and available_seats > 0;

-- 7. Lấy thông tin full_name, email của những hành khách có họ là 'Trần'.
select full_name, email
from passengers
where full_name like 'Trần%';

-- 8. Hiển thị danh sách các vé đã đặt gồm booking_id, passenger_id, booking_date. Sắp xếp theo booking_date giảm dần.
select booking_id, passenger_id, booking_date
from bookings
order by booking_date desc;

-- 9. Lấy ra 3 chuyến bay có giá vé (ticket_price) đắt nhất trong hệ thống.
select *
from flights
order by ticket_price desc
limit 3;

-- 10. Hiển thị danh sách route_name, available_seats từ bảng Flights, bỏ qua 2 chuyến bay đầu tiên và lấy 2 chuyến bay tiếp theo (Phân trang).
select *
from flights
limit 2 offset 2;

-- 11. Hiển thị danh sách gồm: booking_id, full_name (của hành khách), route_name (của chuyến bay) và booking_date. Chỉ lấy những vé đang có trạng thái 'Booked'.
select booking_id, full_name, route_name, booking_date
from bookings as b
join flights as f
on b.flight_id = f.flight_id
join passengers as p
on p.passenger_id = b.passenger_id;

-- 12. Liệt kê tất cả các Hãng hàng không (Airlines) và tên chặng bay (route_name) thuộc hãng đó. Hiển thị cả những hãng chưa có chuyến bay nào khai thác.
select f.airline_id, route_name
from airlines as a
left join flights as f
on a.airline_id = f.airline_id;

-- 13. Tính tổng số lượt đặt vé theo từng trạng thái (status). Kết quả gồm hai cột: status và Total_Bookings.
select status,  count(booking_id) as total_bookings
from bookings
group by status;

-- 14. Thống kê số lượng vé mà mỗi hành khách đã đặt. Chỉ hiển thị tên hành khách (full_name) có từ 2 lượt đặt vé trở lên
select full_name, sum(booking_id) as total_passenger
from bookings as b
join passengers as p
on b.passenger_id = p.passenger_id
group by full_name
having total_passenger >= 2;

-- 15. Lấy thông tin chi tiết các chuyến bay (flight_id, route_name, ticket_price) có giá vé nhỏ hơn giá vé trung bình của tất cả các chuyến bay.
select f.flight_id, route_name, ticket_price
from bookings as b
join flights as f
on f.flight_id = b.flight_id
where ticket_price < (
	select avg(ticket_price)
    from flights
);

-- 16. Hiển thị full_name và phone của những hành khách đã từng đặt vé cho chuyến bay có tên chặng là 'HN-HCM'.
select full_name
from bookings as b
join flights as f
on b.flight_id = f.flight_id
join passengers as p
on p.passenger_id = b.passenger_id
where route_name = 'HN-HCM';