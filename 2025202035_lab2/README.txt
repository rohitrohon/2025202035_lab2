Lab 2 – SQL Stored Procedures and Cursors
Course: CS6.302 – Software System Development

🔧 Steps to Execute the Scripts

Create the base schema and load data
Use the table definitions given in the lab PDF (no changes to DDL). Example:

CREATE TABLE Shows (
    ShowID INT PRIMARY KEY,
    Title VARCHAR(100),
    Genre VARCHAR(50),
    ReleaseYear INT
);

CREATE TABLE Subscribers (
    SubscriberID INT PRIMARY KEY,
    SubscriberName VARCHAR(100),
    SubscriptionDate DATE
);

CREATE TABLE WatchHistory (
    HistoryID INT PRIMARY KEY,
    ShowID INT,
    SubscriberID INT,
    WatchTime INT,
    FOREIGN KEY (ShowID) REFERENCES Shows(ShowID),
    FOREIGN KEY (SubscriberID) REFERENCES Subscribers(SubscriberID)
);


Insert sample data provided in the assignment PDF (or your own test data).

Run each SQL script one by one in MySQL Workbench (or CLI):

q1.sql → ListAllSubscribers()

Uses a cursor and temporary table to output all subscribers.

Example run:

CALL ListAllSubscribers();


q2.sql → GetWatchHistoryBySubscriber(IN sub_id INT)

Displays all shows watched by a given subscriber with row numbers.

Example run:

CALL GetWatchHistoryBySubscriber(2);


q3.sql → AddSubscriberIfNotExists_AutoID(IN subName VARCHAR(100))

Checks if subscriber exists. If not, auto-generates SubscriberID (MAX(ID)+1) and inserts.

Example run:

CALL AddSubscriberIfNotExists_AutoID('Alex');


q4.sql → SendWatchTimeReport()

Aggregates watch time per show across all subscribers.

Adds row numbers for readability.

Example run:

CALL SendWatchTimeReport();


q5.sql → PrintWatchHistoryAll()

Uses a cursor to loop through each subscriber.

Collects their watch history into a temporary table with row numbers.

Returns one consolidated result table.

Example run:

CALL PrintWatchHistoryAll();

📂 Submission Package Structure
<rollnumber>_lab2.zip
│
├── q1.sql   -- ListAllSubscribers()
├── q2.sql   -- GetWatchHistoryBySubscriber()
├── q3.sql   -- AddSubscriberIfNotExists_AutoID()
├── q4.sql   -- SendWatchTimeReport()
├── q5.sql   -- PrintWatchHistoryAll()
└── README.TXT

📊 Example Outputs
Q1 → ListAllSubscribers()
CALL ListAllSubscribers();


Output:

+----------------+
| Subscriber     |
+----------------+
| Emily Clark    |
| Chris Adams    |
| Jordan Smith   |

Q2 → GetWatchHistoryBySubscriber(2)
CALL GetWatchHistoryBySubscriber(2);


Output:

+-------+------------------+---------+-----------+
| RowNo | Title            | Genre   | WatchTime |
+-------+------------------+---------+-----------+
| 1     | Stranger Things  | Sci-Fi  | 20        |
| 2     | The Crown        | Drama   | 40        |
| 3     | The Witcher      | Fantasy | 10        |

Q3 → AddSubscriberIfNotExists_AutoID('Alex')
CALL AddSubscriberIfNotExists_AutoID('Alex');


Output when new subscriber is added:

+----------------+-----------+
| NewSubscriberID| NameAdded |
+----------------+-----------+
| 4              | Alex      |


Output when subscriber already exists:

+----------------------+
| Message              |
+----------------------+
| Alex already exists. |

Q4 → SendWatchTimeReport()
CALL SendWatchTimeReport();


Output:

+-------+------------------+----------------+
| RowNo | ShowTitle        | TotalWatchTime |
+-------+------------------+----------------+
| 1     | Stranger Things  | 130            |
| 2     | The Crown        |  60            |
| 3     | The Witcher      |  10            |

Q5 → PrintWatchHistoryAll()
CALL PrintWatchHistoryAll();


Output:

+--------------+----------------+-------+------------------+---------+-----------+
| SubscriberID | SubscriberName | RowNo | ShowTitle        | Genre   | WatchTime |
+--------------+----------------+-------+------------------+---------+-----------+
| 1            | Emily Clark    | 1     | Stranger Things  | Sci-Fi  | 100       |
| 1            | Emily Clark    | 2     | The Crown        | Drama   | 10        |
| 2            | Chris Adams    | 1     | Stranger Things  | Sci-Fi  | 20        |
| 2            | Chris Adams    | 2     | The Crown        | Drama   | 40        |
| 2            | Chris Adams    | 3     | The Witcher      | Fantasy | 10        |
| 3            | Jordan Smith   | 1     | Stranger Things  | Sci-Fi  | 10        |
| 3            | Jordan Smith   | 2     | The Crown        | Drama   | 10        |

🔗 Git Repository Link

(Insert your GitHub/GitLab repo link here after uploading all scripts)

🔗 Git Repository Link

https://github.com/rohitrohon/2025202035_lab2/tree/main/2025202035_lab2