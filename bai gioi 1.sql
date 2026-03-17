-- Tạo bảng 
create table students( 
	id serial primary key, 
	full_name varchar(50), 
	gender varchar(10), 
	birth_year int , 
	major varchar(50), 
	gpa decimal (10, 2) 
);
-- Bảng mẫu
insert into students(full_name, gender, birth_year, major, gpa) values
('Nguyễn Văn A','Nam','2002','CNTT','3.6'),
('Trần Thị Bích Ngọc','Nữ','2001','Kinh tế','3.2'),
('Lê Quốc Cường','Nam','2003','CNTT','2.7'),
('Phạm Minh Anh','Nữ','2000','Luật','3.9'),
('Nguyễn Văn A','Nam','2002','CNTT','3.6'),
('Lưu Đức Tài','Nam','2004','Cơ khí',null),
('Võ Thị Thu Hằng','Nữ','2001','CNTT','3.0');

-- Thêm sinh viên
insert into students(full_name, gender, birth_year, major, gpa) values
('Phan Hoàng Nam','Nam','2003','CNTT','3.8');

-- Cập nhật
update students
set gpa = 3.4
where full_name = 'Lê Quốc Cường';

-- Xóa dữ liệu
delete from students
where gpa is null;

-- Truy vấn cơ bản
select *
from students
where major = 'CNTT' and GPA >= 3.0
limit 3;

-- Loại bỏ trùng lặp
select distinct major
from students;

-- Sắp xếp
select *
from students
where major = 'CNTT'
order by GPA desc, full_name asc;

-- Tìm kiếm
select *
from students
where full_name like ('Nguyễn%');

-- Khoảng giá trị
select *
from students 
where birth_year between 2001 and 2003;

