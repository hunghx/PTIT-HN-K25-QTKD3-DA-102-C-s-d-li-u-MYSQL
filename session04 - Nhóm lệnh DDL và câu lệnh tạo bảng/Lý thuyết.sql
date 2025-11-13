# Cú pháp tạo bảng 
# CREATE TABLE tableName(
	-- Cú pháp định nghĩa cột: columnName datatype [constraint]
    -- Các ràng buộc gồm : PRIMARY KEY, NOT NULL, UNIQUE, FOREIGN KEY, CHECK, DEFAULT
    -- Cu pháp định nghĩa ràng buộc 
    -- CONSTRAINT <tên ràng buộc> LOẠI RÀNG BUỘC 
#);
CREATE database session04;
use session04;
DROP TABLE IF EXISTS EMployees;
CREATE TABLE Employees(
	employee_id char(6) PRIMARY KEY, -- NV0001
    employee_name varchar(30) NOT NULL,
    date_of_birth date NOT NULL,  -- định dạng 'yyyy/MM/dd' hoặc 'yyyy-MM-dd'
    phone char(10) unique NOT NULL,
    email varchar(30) unique,
    salary INT CHECK(salary > 0),
    sex enum('NAM', 'NU', 'KHAC') default('KHAC'),
    constraint `lương tâm không cho phép âm` check(salary > 0)
);

-- Khóa ngoại - tạo mối hệ trong sơ đồ quan hệ thực thể 
-- Mói quan hệ 1 (PK) - nhiều (FK) 
-- Ví dụ : Sinh viên N (Khóa ngoại) - 1 Lớp
create table classes(
	maLop char(5) primary key,
    tenLop varchar(20) not null unique
); 

create table students(
	maSv char(10) primary key ,
    tenSv varchar(25) not null,
    maLop char(5) NOT NULL,
    foreign key(maLop) references classes(maLop)
);

-- Bổ sung : DDL : CREATE, DROP , ALTER(sưa bang)alter
ALTER TABLE employees 
ADD Column ny_name varchar(25) unique ;
ALTER TABLE employees 
MODIFY Column ny_name char(25) unique ;
ALTER TABLE employees 
drop Column ny_name ;

