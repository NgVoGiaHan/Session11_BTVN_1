DROP PROCEDURE IF EXISTS CancelAppointment;

DELIMITER $$

CREATE PROCEDURE CancelAppointment(IN p_appointment_id INT)
BEGIN
    UPDATE Appointments
    SET status = 'Cancelled'
    WHERE appointment_id = p_appointment_id 
      AND status = 'Pending';

    IF ROW_COUNT() = 0 THEN
        SIGNAL SQLSTATE '45000' 
        SET MESSAGE_TEXT = 'Error: Only appointments with Pending status can be cancelled.';
    END IF;
END $$

DELIMITER ;