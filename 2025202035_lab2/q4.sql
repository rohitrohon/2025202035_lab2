DELIMITER $$

CREATE PROCEDURE SendWatchTimeReport()
BEGIN
    SET @rownum := 0;

    SELECT 
        (@rownum := @rownum + 1) AS RowNo,
        s.Title AS ShowTitle,
        SUM(w.WatchTime) AS TotalWatchTime
    FROM WatchHistory w
    JOIN Shows s ON w.ShowID = s.ShowID
    WHERE w.WatchTime > 0
    GROUP BY s.Title
    ORDER BY s.Title;
END$$

DELIMITER ;