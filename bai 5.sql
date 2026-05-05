create database task5;
use task5;
create table records_north (
    record_id int primary key,
    patient_name varchar(100),
    diagnosis text,
    record_date date
);
create table records_south (
    record_id int primary key,
    patient_name varchar(100),
    diagnosis text,
    record_date date
);
insert into records_north values (1, 'nguyen van a', 'flu', '2026-04-28');
insert into records_south values (1, 'le thi b', 'cold', '2026-04-28');
-- em tạo view này để gộp chung dữ liệu hai miền bằng union all cơ chế này sẽ lấy toàn bộ các dòng của hai bảng nối thẳng vào nhau mà không lọc bỏ các dòng trùng lặp 
-- dù id số 1 có bị trùng ở cả hai chi nhánh thì hệ thống vẫn giữ lại đầy đủ cả hai bản ghi không bị mất dữ liệu
-- em cũng chèn thêm một chuỗi văn bản tĩnh ở mỗi câu select để tạo thành cột ảo phân biệt chi nhánh cho dễ nhìn
create view national_record_view as
select record_id, patient_name, diagnosis, record_date, 'north' as branch_name
from records_north
union all
select record_id, patient_name, diagnosis, record_date, 'south' as branch_name
from records_south;
--  khi mình truy xuất từ view này sẽ thấy một bảng tổng hợp thống nhất hiển thị cả 2 bản ghi trùng id kèm theo tên chi nhánh rõ ràng 
select * from national_record_view;