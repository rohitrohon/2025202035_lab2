DELIMITER $$

CREATE PROCEDURE ListAllSubscribers()
BEGIN
    DECLARE done INT DEFAULT FALSE;
    DECLARE subName VARCHAR(100);

    DECLARE cur CURSOR FOR 
        SELECT SubscriberName FROM Subscribers;

    DECLARE CONTINUE HANDLER FOR NOT FOUND SET done = TRUE;

    -- create a temporary table to hold names
    CREATE TEMPORARY TABLE IF NOT EXISTS TempSubs (Name VARCHAR(100));
    TRUNCATE TempSubs;

    OPEN cur;
    read_loop: LOOP
        FETCH cur INTO subName;
        IF done THEN
            LEAVE read_loop;
        END IF;
        INSERT INTO TempSubs VALUES (subName);
    END LOOP;
    CLOSE cur;

    -- return all collected rows at once
    SELECT Name AS Subscriber FROM TempSubs;

END$$

DELIMITER ;