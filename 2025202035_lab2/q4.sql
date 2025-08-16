DELIMITER $$

CREATE PROCEDURE SendWatchTimeReport()
BEGIN
    DECLARE done INT DEFAULT FALSE;
    DECLARE subId INT;

    DECLARE cur CURSOR FOR 
        SELECT SubscriberID FROM Subscribers;

    DECLARE CONTINUE HANDLER FOR NOT FOUND SET done = TRUE;

    OPEN cur;
    report_loop: LOOP
        FETCH cur INTO subId;
        IF done THEN
            LEAVE report_loop;
        END IF;

        -- Only call if subscriber has at least one watch record
        IF EXISTS (SELECT 1 FROM WatchHistory WHERE SubscriberID = subId) THEN
            CALL GetWatchHistoryBySubscriber(subId);
        END IF;
    END LOOP;
    CLOSE cur;
END$$

DELIMITER ;
