-- Tóm tắt bài toán
-- Đầu vào: Thông tin tra cứu (ID, Phone).
-- Đầu ra: Trả về "Tổng nợ" và một "Thông báo trạng thái" cho Frontend hiển thị.

-- kb 1: chauw điền thông tin đã bấm nút tra cứu
-- kb2: ID, Phone không tồn tại => phải xử lý trả về 0 và thông báo không tìm thấy

-- yêu cầu đầu ra 
-- Phần A:
-- input: IN ID(varchar(20)), IN Phone(varchar(15)
-- output: OUT p_tong_no, message 

-- Giải pháp 1: sử dụng câu lệnh if
-- nếu mà id được truyền vào thì sẽ kiểm tra còn nếu trống thì nó sẽ kiểm tra tiếp tục phone
-- Giải pháp 2: sủ dụng where
-- dùng cau select và thêm câu điều kiện where

-- ưu nhược điêm:
-- giải pháp 1 thì hiệu năng cao tận dụng đc tối đa in đẽ của từng cột, nhưng code dài 
-- giải pháp 2 thì code ngắn gọn hơn vì chỉ dùng 1 câu truy vấn, nhưng hiệu năng kém hơn nếu dữ liệu lớn

create table BenhNhan(
	id varchar(20),
    phone varchar(255),
    tong_no decimal(10,2)
);

INSERT INTO BenhNhan (id, phone, tong_no) VALUES 
('BN001', '0901234567', 500000.00), 
('BN002', '0911222333', 0.00),   
('BN003', '0888999111', 1250000.50), 
('VIP01', '0777666555', 2000.00);
DELIMITER //
create procedure GetPatientDebt (
	IN p_ID varchar(20),
    IN p_Phone varchar(15),
    OUT p_tong_no decimal(10,2),
    OUT p_message varchar(255)
)
begin
	if (p_ID is null or p_ID = '') and (p_Phone is null or p_Phone ='') then
		set p_message = 'Lỗi Hãy Nhập ID Hoặc Số điện thoại';
	else 
		select tong_no into p_tong_no
        from BenhNhan
        where (p_ID is not null and id = p_ID)
			or (p_ID is not null and p_Phone is not null and phone = p_Phone)
		limit 1;
        if p_tong_no is not null then
			set p_message = 'Tra cứu thành công';
		else
			set p_tong_no = 0;
            set p_message = 'Khong tìm thấy bệnh nhân';
		end if;
	end if;
end //
DELIMITER ;


set @tong_no = 0;
set @message = '';

-- ví dụ nhân viên không nhập j cả
call GetPatientDebt(null, null, @tong_no, @message);
select @message as 'Nợ', @message as ThongBao;

-- Tra cứu theo ID
CALL GetPatientDebt('BN001', NULL, @tong_no, @message);
SELECT @tong_no AS No, @message AS ThongBao;

-- Tra cứu theo Số điện thoại
CALL GetPatientDebt(NULL, '0901234567', @tong_no, @message);
SELECT @tong_no AS No, @message AS ThongBao;

-- Nhập thông tin hợp lệ 
CALL GetPatientDebt('BN003', '000000', @tong_no, @message);
SELECT @tong_no AS No, @message AS ThongBao;