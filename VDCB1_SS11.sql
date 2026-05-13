/* Phần A: Phân tích lỗi
1. Câu lệnh CALL để tái hiện lỗi hệ thống

Dữ liệu mẫu có lịch khám appointment_id = 105 đang ở trạng thái Completed.

CALL CancelAppointment(105);

Kiểm tra lại dữ liệu:
*/
SELECT * 
FROM Appointments
WHERE appointment_id = 105;
/* 2. Giải thích lỗi
Stored Procedure hiện tại cập nhật trạng thái sang 'Cancelled' mà không kiểm tra
 trạng thái hiện tại của lịch khám. Vì vậy, ngay cả lịch đã Completed vẫn bị hủy, 
làm sai lệch dữ liệu nghiệp vụ và ảnh hưởng đến báo cáo kế toán.*/

/*Phần B: Sửa chữa mã nguồn
1. Xóa Stored Procedure cũ bị lỗi*/
DROP PROCEDURE IF EXISTS CancelAppointment;
-- 2. Tạo lại Stored Procedure đã sửa logic
DELIMITER //

CREATE PROCEDURE CancelAppointment(IN p_appointment_id INT)
BEGIN

    UPDATE Appointments
    SET status = 'Cancelled'
    WHERE appointment_id = p_appointment_id
      AND status = 'Pending';

END //

DELIMITER ;
/*Kiểm thử sau khi sửa
Trường hợp hợp lệ (Pending → Cancelled)
CALL CancelAppointment(104);*/

SELECT *
FROM Appointments
WHERE appointment_id = 104;

/*Kết quả: trạng thái đổi thành Cancelled.
Trường hợp không hợp lệ (Completed không được hủy)
CALL CancelAppointment(105);
*/
SELECT *
FROM Appointments
WHERE appointment_id = 105;

-- Kết quả: trạng thái vẫn là Completed.