create database onThi;
use onThi;

create table Members(
member_id varchar(5) primary key,
full_name varchar(100) not null,
email varchar(100) not null unique,
phone varchar(15) not null unique,
membership_type varchar(50) not null,
join_date date not null
);

create table Trainers (
trainer_id varchar(5) primary key,
full_name varchar(100) not null,
specialty varchar(100) not null ,
experience int not null ,
salary decimal(12,2) not null 
);

create table Classes (
class_id varchar(5) primary key,
class_name varchar(100) unique not null,
trainer_id varchar(5) not null ,
schedule_time datetime not null ,
max_capacity int not null,
fee decimal(10,2) not null, 
foreign key (trainer_id) references Trainers(trainer_id)
);

create table Enrollments (
enrollment_id int primary key auto_increment,
class_id varchar(5) not null ,
member_id varchar(5) not null ,
status varchar(20) not null ,
enroll_date date not null,
foreign key (class_id) references Classes(class_id),
foreign key (member_id) references Members(member_id)
);

-- chèn dữ liệu
insert into Members (member_id, full_name, email, phone, membership_type, join_date)
values
('M01', 'Nguyễn Văn An', 'an.nguyen@gmail.com', '0912345678', 'Premium', '2025-01-15'),
('M02', 'Trần Thị Bình', 'binh.tran@gmail.com', '0987654321', 'VIP', '2025-02-20'),
('M03', 'Lê Hoàng Cường', 'cuong.le@gmail.com', '0978123456', 'Basic', '2025-03-10'),
('M04', 'Phạm Minh Dũng', 'dung.pham@gmail.com', '0909876543', 'Premium', '2025-04-05');

insert into Trainers (trainer_id, full_name, specialty,experience, salary)
values
('T01', 'Coach Alex', 'Strength Training' , '8', 25000000.00),
('T02', 'Huấn luyện viên Lan', 'Yoga & Pilates', '6', 18000000.00),
('T03', 'Coach Minh', 'Functional Fitness', '10', 30000000.00);

insert into Classes (class_id, class_name, trainer_id, schedule_time, max_capacity, fee)
values
('C01', 'Morning Strength', 'T01' , '2025-11-10 06:30:00', '20', 150000.00),
('C02', 'Yoga Flow', 'T02' , '2025-11-10 17:30:00', '15', 120000.00),
('C03', 'HIIT Burn', 'T03' , '2025-11-11 18:00:00', '18', 180000.00),
('C04', 'Power Lifting', 'T01' , '2025-11-10 07:00:00', '12', 200000.00);

insert into Enrollments(enrollment_id, class_id, member_id, status, enroll_date )
values
('1', 'C01', 'M01' , 'Confirmed', '2025-11-01'),
('2', 'C02', 'M02' , 'Confirmed', '2025-11-02'),
('3', 'C03', 'M03' , 'Canceled', '2025-11-03'),
('4', 'C04', 'M04' , 'Confirmed', '2025-11-04'),
('5', 'C03', 'M03' , 'Pending', '2025-11-06');

-- 4
update Classes
set fee = fee * 1.2
where class_id = 'C03';

-- 5
update Members
set membership_type = 'VIP Elite'
where member_id = 'M02 ';

-- 6
delete from Enrollments
where status = 'Canceled';

-- 7 Thêm ràng buộc cho cột fee trong bảng Classes: học phí phải >= 0
alter table classes
add constraint check_fee check(fee >= 0);

-- 8 Thiết lập giá trị mặc định cho cột status trong bảng Enrollments là 'Pending'.

-- 9 Thêm cột gender (VARCHAR(10)) vào bảng Members sau khi tạo bảng (giá trị có thể là 'Male', 'Female', 'Other')
alter table Members
add gender varchar(10);

-- 10 Liệt kê tất cả các lớp học có chuyên môn liên quan đến "Strength" hoặc "Fitness".
select c.class_id, c.class_name, t.specialty
from Classes c
join Trainers t on c.class_id = t.trainer_id
where t.specialty like '%Strength%' or t.specialty like 'Fitness';

-- 11
select full_name, email
from Members 
where full_name like '%n%';

-- 12 tăng dần
select class_id, class_name, schedule_time
from classes 
order by schedule_time ASC;

-- 13 
select *
from classes
order by fee asc
limit 3;

-- 14 
select c.class_name, t.specialty 
from classes c
join Trainers t on c.class_id = t.trainer_id
limit 2 offset 1;

-- 15 Giảm 15% học phí cho tất cả các lớp học diễn ra vào buổi sáng (trước 12:00).
update classes
set fee = fee * 0.85
where hour(schedule_time) < 12;

-- 16
update Members 
set full_name = upper(full_name);

-- 19
select c.class_name, c.schedule_time
from classes c
left join Enrollments e ON c.class_id = e.class_id;

-- 20 
select status, count(*) as total
from Enrollments  
group by status;

-- 22
select *
from classes
where fee < (select avg(fee) from classes);










