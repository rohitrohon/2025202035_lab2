Lab 2 – SQL Stored Procedures and Cursors
Course: CS6.302 – Software System Development

🔧 Steps to Execute the Scripts

Open MySQL Workbench (or any MySQL client).

Create the database schema and insert sample data from the given PDF:

CREATE TABLE Shows (
    ShowID INT PRIMARY KEY,
    Title VARCHAR(100),
    Genre VARCHAR(50),
    ReleaseYear INT
);

CREATE TABLE Subscribers (
    SubscriberID INT PRIMARY KEY AUTO_INCREMENT,
    SubscriberName VARCHAR(100),
    SubscriptionDate DATE
);

CREATE TABLE WatchHistory (
    HistoryID INT PRIMARY KEY AUTO_INCREMENT,
    ShowID INT,
    SubscriberID INT,
    WatchTime INT,
    FOREIGN KEY (ShowID) REFERENCES Shows(ShowID),
    FOREIGN KEY (SubscriberID) REFERENCES Subscribers(SubscriberID)
);


(Insert the sample tuples provided in the assignment or any additional ones you like.)

Run each SQL file one by one in order:

q1.sql → Creates ListAllSubscribers() procedure.

q2.sql → Creates GetWatchHistoryBySubscriber() procedure.

q3.sql → Creates AddSubscriberIfNotExists() procedure.

q4.sql → Creates SendWatchTimeReport() procedure.

q5.sql → Creates PrintWatchHistoryAll() procedure.

How to call the procedures

To list subscribers:

CALL ListAllSubscribers();


To get watch history of subscriber with ID 2:

CALL GetWatchHistoryBySubscriber(2);


To add a new subscriber named "Alex":

CALL AddSubscriberIfNotExists('Alex');


To generate full watch time report:

CALL SendWatchTimeReport();


To print every subscriber’s watch history:

CALL PrintWatchHistoryAll();

📂 Submission Package Structure
<rollnumber>_lab2.zip
│
├── q1.sql   -- ListAllSubscribers()
├── q2.sql   -- GetWatchHistoryBySubscriber()
├── q3.sql   -- AddSubscriberIfNotExists()
├── q4.sql   -- SendWatchTimeReport()
├── q5.sql   -- PrintWatchHistoryAll()
└── README.TXT

🔗 Git Repository Link

(Add your GitHub/GitLab/Bitbucket repo link here after pushing all scripts.)