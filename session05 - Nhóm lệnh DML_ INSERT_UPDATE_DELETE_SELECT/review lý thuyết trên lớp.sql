-- 1 tạo bảng
Create database bth_qlsv;
use bth_qlsv;

create table SinhVien(
	ma_sv char(5) primary key,
    ho_ten varchar(20) not null,
    ngay_sinh date not null,
    gioi_tinh enum('Nam', 'Nữ', 'Khác') not null,
    so_dien_thoai char(10) not null unique 
);
-- Chèn ít nhất 5 bản ghi vào bảng
insert into sinhvien(ma_sv,ho_ten,ngay_sinh,gioi_tinh,so_dien_thoai)
values ('SV001','Nguyễn Văn A','2007-10-10','Nam','0934873346'),
		('SV002','Nguyễn Văn B','2007-06-06','Nam','0933545346'),
        ('SV003','Nguyễn Văn C','2007-05-05','Nam','0935675646'),
        ('SV004','Nguyễn Văn D','2007-04-04','Nam','0934877846'),
        ('SV005','Nguyễn Văn E','2007-11-11','Nữ','0934875646');
-- Cập nhật tất cả sv có ngày sinh > 5-5 2007 => nữ
update sinhvien 
SET gioi_tinh = 'Nữ' 
WHERE ngay_sinh > '2007-05-05';     
-- Xoa tat ca sinh viên Nam
DELETE FROM sinhvien
WHERE gioi_tinh = 'Nam';  

select * from sinhvien 							
where ngay_sinh = '2007-06-06' and gioi_tinh = 'nữ';
-- truy vấn cơ bản 
-- các thao tác nâng cao : 
-- Lọc dữ liệu(WHERE) : = , >, <, >=,<= , <>, AND, OR
-- Sắp xếp dữ liệu (ORDER By)
-- Nhóm dữ liệu (GROUP BY - HAVING)
-- Phân trang dữ liệu (LIMIT OFFSET)
-- Ghép dữ liệu của các bảng quan hệ (JOIN)        
