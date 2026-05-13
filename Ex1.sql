DROP PROCEDURE IF EXISTS CancelAppointment;
DELIMITER //

CREATE PROCEDURE CancelAppointment(IN p_appointment_id INT)
BEGIN

    -- Chỉ cho phép hủy lịch đang ở trạng thái Pending
    UPDATE Appointments
    SET status = 'Cancelled'
    WHERE appointment_id = p_appointment_id
      AND status = 'Pending';

END //

DELIMITER ;

CALL CancelAppointment(104);

SELECT * 
FROM Appointments
WHERE appointment_id = 104;
