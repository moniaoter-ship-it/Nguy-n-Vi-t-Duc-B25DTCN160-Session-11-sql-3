DROP PROCEDURE IF EXISTS CalculateBill;

DELIMITER //

CREATE PROCEDURE CalculateBill(
    IN p_total_cost DECIMAL(10,2),
    IN p_type VARCHAR(20),
    OUT p_final_amount DECIMAL(10,2),
    OUT p_message VARCHAR(100)
)
BEGIN
    IF p_total_cost < 0 THEN
        SET p_final_amount = 0;
        SET p_message = 'Lỗi: Chi phí không hợp lệ';
    ELSE
        IF p_type = 'BHYT' THEN
            SET p_final_amount = p_total_cost * 0.2;
        ELSEIF p_type = 'VIP' THEN
            SET p_final_amount = p_total_cost * 0.9;
        ELSE
            SET p_final_amount = p_total_cost;
        END IF;

        SET p_message = 'Đã tính toán xong';
    END IF;
END //

DELIMITER ;

CALL CalculateBill(1000000, 'BHYT', @amount, @msg);
SELECT @amount, @msg;

CALL CalculateBill(1000000, 'VIP', @amount, @msg);
SELECT @amount, @msg;

CALL CalculateBill(1000000, 'THUONG', @amount, @msg);
SELECT @amount, @msg;

CALL CalculateBill(-500000, 'VIP', @amount, @msg);
SELECT @amount, @msg;