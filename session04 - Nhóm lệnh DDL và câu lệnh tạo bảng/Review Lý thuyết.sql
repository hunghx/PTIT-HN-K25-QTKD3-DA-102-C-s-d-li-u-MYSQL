-- Viết các câu lệnh SQL ở đây
# Viết chú thích để giải thích cú pháp 

-- Nhóm lệnh DDL - nhóm lệnh tạo cấu trúc dữ liệu
-- CREATE, ALTER, DROP
-- cú pháp : CREATE <objectNameKEY> [IF NOT EXISTS] <name>;

-- Ví dụ :
# tạo CSDL : schema / database 
CREATE DATABASE IF NOT EXISTS csdl_demo;
# Xóa CSDL
DROP DATABASE IF EXISTS csdl_demo;
# Chọn CSDL cần tạo bảng
USE csdl_demo;

-- Cú pháp tạo bảng : 

# create table <table name> (
# 	column_name1 datatype1 [constraint],
# 	column_name2 datatype2 [constraint],
# 	...
# );

-- Datatype : Kiểu dữ liệu
# Số nguyên, số thực : INT, FLOAT
# Chuỗi, văn bản : CHAR(N) , VARCHAR(N)
# Thời gian : DATE, TIME, DATETIME 

-- Constraint : ràng buộc : PRIMARY KEY
# Ví dụ: Bảng đồ uống 
CREATE TABLE drink(
	-- LIỆT KÊ CÁC THUỘC TÍNH CỦA MỖI ĐỒ UỐNG
    drink_id INT PRIMARY KEY,
    drink_name VARCHAR(100),
    ...
);

-- Chèn dữ liệu vào bảng bằng lệnh (nghiêm cứu)
-- bonus chèn 10 dữ liệu mẫu vào bảng khách hàng









