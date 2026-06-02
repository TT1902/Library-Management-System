

--------------------------------------------------
-- TRIGGER 1 : AUTO FINE CALCULATION
--------------------------------------------------

DELIMITER $$

CREATE TRIGGER calculate_fine
AFTER UPDATE ON TRANSACTION
FOR EACH ROW
BEGIN
    IF NEW.return_date IS NOT NULL
       AND NEW.return_date > NEW.due_date THEN

        INSERT INTO FINE(
            transaction_id,
            amount,
            payment_status
        )
        VALUES (
            NEW.transaction_id,
            DATEDIFF(
                NEW.return_date,
                NEW.due_date
            ) * 10,
            'UNPAID'
        );

    END IF;
END$$

DELIMITER ;

--------------------------------------------------
-- TRIGGER 2 : ACTIVITY LOG WHEN USER ADDED
--------------------------------------------------

DELIMITER $$

CREATE TRIGGER user_activity_log
AFTER INSERT ON USER
FOR EACH ROW
BEGIN
    INSERT INTO ACTIVITY_LOG(
        user_id,
        action
    )
    VALUES(
        NEW.user_id,
        'New user registered'
    );
END$$

DELIMITER ;
