DELIMITER $$

CREATE PROCEDURE PrintWatchHistoryAll()
BEGIN
    DECLARE done INT DEFAULT 0;
    DECLARE subId INT;
    DECLARE subName VARCHAR(100);

    -- Cursor for all subscribers
    DECLARE cur CURSOR FOR 
        SELECT SubscriberID, SubscriberName FROM Subscribers;

    DECLARE CONTINUE HANDLER FOR NOT FOUND SET done = 1;

    -- Temporary table to hold final result
    CREATE TEMPORARY TABLE IF NOT EXISTS TempHistory (
        SubscriberID INT,
        SubscriberName VARCHAR(100),
        RowNo INT,
        ShowTitle VARCHAR(100),
        Genre VARCHAR(50),
        WatchTime INT
    );
    TRUNCATE TempHistory;

    OPEN cur;

    subscriber_loop: LOOP
        FETCH cur INTO subId, subName;
        IF done = 1 THEN
            LEAVE subscriber_loop;
        END IF;

        -- Insert subscriber’s watch history into the temp table
        SET @rownum := 0;
        INSERT INTO TempHistory (SubscriberID, SubscriberName, RowNo, ShowTitle, Genre, WatchTime)
        SELECT 
            subId,
            subName,
            (@rownum := @rownum + 1) AS RowNo,
            s.Title,
            s.Genre,
            w.WatchTime
        FROM WatchHistory w
        JOIN Shows s ON w.ShowID = s.ShowID
        WHERE w.SubscriberID = subId
          AND w.WatchTime > 0;
    END LOOP;

    CLOSE cur;

    -- Final output after loop
    SELECT * FROM TempHistory ORDER BY SubscriberID, RowNo;
END$$

DELIMITER ;
