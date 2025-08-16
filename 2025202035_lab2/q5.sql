DELIMITER $$

CREATE PROCEDURE PrintWatchHistoryAll()
BEGIN
    DECLARE done INT DEFAULT FALSE;
    DECLARE subId INT;

    DECLARE cur CURSOR FOR 
        SELECT SubscriberID FROM Subscribers;

    DECLARE CONTINUE HANDLER FOR NOT FOUND SET done = TRUE;

    OPEN cur;
    all_loop: LOOP
        FETCH cur INTO subId;
        IF done THEN
            LEAVE all_loop;
        END IF;

        -- Print header per subscriber
        SELECT CONCAT('--- Watch history for Subscriber ID: ', subId, ' ---') AS Info;

        CALL GetWatchHistoryBySubscriber(subId);
    END LOOP;
    CLOSE cur;
END$$

DELIMITER ;
