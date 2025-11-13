#Tạo CSDL và Bảng (DDL):
#Viết lệnh CREATE DATABASE để tạo CSDL QuanLyNhanSu.
create database quanlynhansu;
use quanlynhansu;
#Viết lệnh CREATE TABLE để tạo bảng PhongBan. Chọn kiểu dữ liệu phù hợp và thiết lập id làm khóa chính, tự động tăng.
create table PhongBan(
	id int primary key auto_increment,
    ten_phong_ban varchar(20) not null unique
);
#Viết lệnh CREATE TABLE để tạo bảng NhanVien. Chọn kiểu dữ liệu phù hợp cho các cột. Thiết lập id làm khóa chính, tự động tăng và cột ho_ten không được để trống (NOT NULL).
create table NhanVien(
	id char(6) primary key,
    name varchar(30) not null,
    email varchar(30) not null unique,
    ngay_vao_lam date not null,
    phong_ban_id int not null
);

#Viết lệnh ALTER TABLE để thêm ràng buộc khóa ngoại (FOREIGN KEY) cho cột phong_ban_id của bảng NhanVien, tham chiếu đến cột id của bảng PhongBan.
ALTER table nhanvien 
ADD constraint fk_01 foreign key(phong_ban_id) references phongban(id);
#Chèn dữ liệu ban đầu (DML):
#Viết các lệnh INSERT để thêm 3 phòng ban vào bảng PhongBan: 'Nhân sự', 'Kế toán', 'IT'.
Insert into PhongBan(ten_phong_ban) 
values ('Nhân Sự'),('Kế toán'),('IT'); 
#Viết lệnh INSERT để thêm 2 nhân viên vào bảng NhanVien, mỗi người thuộc một phòng ban đã tạo ở trên.
Insert into Nhanvien (id, name, email, ngay_vao_lam, phong_ban_id)
values
('NV001','Nguyễn Nhật Vy','nvy@gmail.com' ,'2025-12-04', 1),
('NV002','Nguyễn Thành Đạt','ndat@gmail.com' ,'2026-01-29', 2);

#Truy vấn và Cập nhật dữ liệu (DML):
#Viết một câu lệnh SELECT để hiển thị tất cả nhân viên thuộc phòng ban 'IT'.
SELECT * FROM nhanvien WHERE phong_ban_id = 2;
#Viết một câu lệnh UPDATE để thay đổi phòng ban của nhân viên "Trần Văn An" sang phòng 'Nhân sự'.
Update nhanvien SET phong_ban_id = 1 WHERE name = 'NGUYễn Thành Đạt';
#Viết một câu lệnh DELETE để xóa nhân viên "Lê Thị Bích" khỏi hệ thống.
DELETE FROM NHanVien where name = 'Nguyễn Thành đạt';
