/*
1. phân tích tham số
+ Đầu vào : p_total_cost ( tổng chi phí gốc ) , p_patient_type(Danh sách bệnh nhân )
+ Đầu ra : p_final_amount (tiền cuối cùng bệnh nhân phải đóng) , p_message (Thông báo trạng thái),
- đề xuất tha số 
+ dùng in cho đầu vào và dùng out cho đầu ra 
2. giải pháp thực hiện 
- kiểm tra xem p_total_cost lớn hơn 0 chưa , nếu đúng thì phân loại bệnh nhân , nếu sai thì thông báo lỗi 
- phân loại bệnh nhân 
+ sử dụng cấu trúc case  
BHYT: Amount = Total*times 0.2
VIP: Amount = Total*times 0.9
THUONG: Amount = Total*times 1.0
*/

-- code 
USE RikkeiClinicDB;

delimiter //
drop procedure if exists CalculatePatientFee ;
create procedure CalculatePatientFee (
	in p_total_cost decimal(18,2),
    in p_patient_type varchar(20),
    out p_final_amount decimal(18,2),
    out p_message varchar(1000)
	)
    begin
	if p_total_cost < 0 then 
		set p_final_amount = 0;
        set p_message = 'Lỗi: Chi phí không hợp lệ';
    else 
		case p_patient_type
			when 'BHYT' then 
				set p_final_amount = p_total_cost*0.2;
			when 'VIP' then
				set p_final_amount = p_total_cost*0.9;
			when 'THUONG' then 
				set p_final_amount = p_total_cost;
			else 
				set p_final_amount = p_total_cost;
		end case;
		set p_message = 'Đã tính xong';
	end if ;
end//
delimiter ;

-- 1. Khai báo các biến để nhận kết quả đầu ra
SET @ket_qua = 0;
SET @thong_bao = '';

-- 2. Gọi procedure với đầy đủ 4 tham số
CALL CalculatePatientFee(1000000, 'BHYT', @ket_qua, @thong_bao);

-- 3. Xem kết quả
SELECT @ket_qua AS So_Tien_Phai_Dong, @thong_bao AS Trang_Thai;
