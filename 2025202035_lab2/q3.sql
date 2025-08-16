DELIMITER $$

CREATE PROCEDURE AddSubscriberIfNotExists(IN subName VARCHAR(100))
BEGIN
    DECLARE countSub INT;

    SELECT COUNT(*) INTO countSub
    FROM Subscribers
    WHERE SubscriberName = subName;

    IF countSub = 0 THEN
        INSERT INTO Subscribers(SubscriberName, SubscriptionDate)
        VALUES (subName, CURDATE());
    ELSE
        SELECT CONCAT(subName, ' already exists.') AS Message;
    END IF;
END$$

DELIMITER ;
