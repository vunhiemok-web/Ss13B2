UPDATE Appointments
SET status = 'Complete'
WHERE appointment_id = 104;

-- Để kiểm tra xem một lịch khám trong quá khứ đã hoàn thành hay chưa, phải dùng đối tượng OLD 
-- Vì trên trigger dùng BEFORE(trước khi cập nhật) nên khi dùng NEW thì hệ thống sẽ chặn trạng thái mới, gây lỗi
 
DROP TRIGGER PreventStatusRevert
DELIMITER //

CREATE TRIGGER PreventStatusRevert
BEFORE UPDATE ON Appointments
FOR EACH ROW
BEGIN
    -- Check if the CURRENT status is already 'Completed'
    IF OLD.status = 'Completed' THEN
        SIGNAL SQLSTATE '45000' 
        SET MESSAGE_TEXT = 'Lỗi: Không được phép thao tác trên lịch khám đã hoàn thành!';
    END IF;
END //

DELIMITER ;
