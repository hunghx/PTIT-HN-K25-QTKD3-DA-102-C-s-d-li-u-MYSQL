-- Nhóm lệnh DML : INSERT, UPDATE, DELTE , SELECT 
-- Chèn dữ liệu trong bảng : INSERT
-- INSERT INTO [tên bảng] [(danh sách các cột cần truyền giá trị)]
-- VALUE/VALUES 
-- (danh sách giá trị 1),
-- (danh sách giá trị 2);

INSERT INTO employees(employee_id,employee_name,date_of_birth,phone,email,salary,sex)
Values 
		('NV010','Nguyễn Thành Đạt','2007-09-02', '0987238635','datnt@gmail.com',2000,'NAM'),
        ('NV011','Bùi Hà Uyên','2007-04-30', '0987238623','uyen@gmail.com',1500,'NU');
-- Cập nhật dữ liệu trong bảng 
-- UPDATE [tên bảng] 
-- SET [tên cột 1] = [giá trị mới 1], [tên cột 2] = [giá trị mới 2], ... 
-- WHERE <điều kiện cập nhật
UPDATE employees 
SET date_of_birth = '2007-09-01'
WHERE employee_name = 'Nguyễn Thành Đạt';

UPDATE employees 
SET date_of_birth = '2007-09-10'
WHERE employee_id= 'NV010';

-- Xóa dữ liệu : DELETE
-- DELETE FROM [tên bảng]
-- WHERE [điều kiện xóa];

DELETE FROM employees WHERE employee_id = 'NV010';
-- Mệnh đề select
-- SELECT (danh sách các cột) from [tên bảng];


