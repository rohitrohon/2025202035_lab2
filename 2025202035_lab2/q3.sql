CREATE PROCEDURE AddSubscriberIfNotExists(IN subName VARCHAR(100))
BEGIN
    DECLARE countSub INT;
    DECLARE newId INT;

    -- check if subscriber already exists
    SELECT COUNT(*) INTO countSub
    FROM Subscribers
    WHERE SubscriberName = subName;

    IF countSub = 0 THEN
        -- get the last SubscriberID (or start from 1 if none exist)
        SELECT IFNULL(MAX(SubscriberID), 0) + 1 INTO newId
        FROM Subscribers;

        -- insert with generated ID
        INSERT INTO Subscribers(SubscriberID, SubscriberName, SubscriptionDate)
        VALUES (newId, subName, CURDATE());

        SELECT newId AS NewSubscriberID, subName AS NameAdded;
    ELSE
        SELECT CONCAT(subName, ' already exists.') AS Message;
    END IF;
END$$

DELIMITER ;