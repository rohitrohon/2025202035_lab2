DELIMITER $$

CREATE PROCEDURE GetWatchHistoryBySubscriber(IN sub_id INT)
BEGIN
    -- reset row counter for each call
    SET @rownum := 0;

    SELECT 
        (@rownum := @rownum + 1) AS RowNo,
        s.Title,
        s.Genre,
        w.WatchTime
    FROM WatchHistory w
    JOIN Shows s ON w.ShowID = s.ShowID
    WHERE w.SubscriberID = sub_id;
END$$

DELIMITER ;
