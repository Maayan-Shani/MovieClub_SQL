CREATE TABLE movieClubTable
(clubID INT NOT NULL,
name VARCHAR(50),
address VARCHAR(50),
webSite VARCHAR(50),
PRIMARY KEY (clubID));

CREATE TABLE MovieTable
(movieID INT NOT NULL,
name VARCHAR(50),
time VARCHAR(50),
PRIMARY KEY (movieID));

CREATE TABLE ScreeningTable
(screeningID INT NOT NULL,
date VARCHAR(50),
startTime VARCHAR(50),
endTime VARCHAR(50),
numberOfCinemaHall INT,
movieID INT NOT NULL,
PRIMARY KEY (screeningID));

CREATE TABLE UserTable
(userID INT NOT NULL,
name VARCHAR(50),
password VARCHAR(50),
clubID INT,
PRIMARY KEY (userID),
FOREIGN KEY(clubID) REFERENCES movieClubTable(clubID)
ON UPDATE CASCADE 
ON DELETE NO ACTION);

CREATE TABLE GuestTable (
limitOfMovies INT)
INHERITS (UserTable);

CREATE TABLE ClubMemberTable (
joinDate VARCHAR(50),
points INT)
INHERITS (UserTable);

CREATE TABLE ManagerTable (
phoneNumber VARCHAR(15),
role VARCHAR(50),
startDate DATE,
FOREIGN KEY (clubID) REFERENCES movieClubTable(clubID)
ON UPDATE CASCADE 
ON DELETE NO ACTION)
INHERITS (UserTable);

ALTER TABLE GuestTable
ADD PRIMARY KEY(userID)

ALTER TABLE ClubMemberTable
ADD PRIMARY KEY(userID)

ALTER TABLE ManagerTable
ADD PRIMARY KEY(userID)

CREATE TABLE OrderTable
(orderID INT NOT NULL,
amount INT,
userID INT,
ScreeningID INT,
date VARCHAR(50),
PRIMARY KEY (orderID));

CREATE TABLE ReviewsTable
(reviewID INT NOT NULL,
movieID INT,
userID INT,
rating INT,
comment VARCHAR(100),
PRIMARY KEY (reviewID));

CREATE TABLE BenefitsTable
(benefitID INT NOT NULL,
description VARCHAR(100),
discountRate INT,
userID INT,
gift VARCHAR(50),
PRIMARY KEY (benefitID));

CREATE TABLE UserMovieTable
(UID INT NOT NULL,
MID INT NOT NULL,
PRIMARY KEY (UID, MID),
FOREIGN KEY (UID) REFERENCES UserTable(userID),
FOREIGN KEY (MID) REFERENCES MovieTable(movieID));

CREATE TABLE MovieClubScreeningTable
(CID INT NOT NULL,
SID INT NOT NULL,
PRIMARY KEY (CID, SID),
FOREIGN KEY (CID) REFERENCES MovieClubTable(clubID),
FOREIGN KEY (SID) REFERENCES ScreeningTable(screeningID));

CREATE TABLE ScreeningMovieTable
(SID INT NOT NULL,
MID INT NOT NULL,
PRIMARY KEY (SID, MID),
FOREIGN KEY (SID) REFERENCES ScreeningTable(screeningID),
FOREIGN KEY (MID) REFERENCES MovieTable(movieID));

CREATE TABLE GuestOrderTable
(UID INT NOT NULL,
OID INT NOT NULL,
PRIMARY KEY (UID, OID),
FOREIGN KEY (UID) REFERENCES UserTable(userID),
FOREIGN KEY (OID) REFERENCES OrderTable(orderID));

CREATE TABLE ClubMemberOrderTable
(UID INT NOT NULL,
OID INT NOT NULL,
PRIMARY KEY (UID, OID),
FOREIGN KEY (UID) REFERENCES UserTable(userID),
FOREIGN KEY (OID) REFERENCES OrderTable(orderID));

CREATE TABLE GuestReviewsTable
(UID INT NOT NULL,
RID INT NOT NULL,
PRIMARY KEY (UID, RID),
FOREIGN KEY (UID) REFERENCES UserTable(userID),
FOREIGN KEY (RID) REFERENCES ReviewsTable(reviewID));

CREATE TABLE ClubMemberReviewTable
(UID INT NOT NULL,
RID INT NOT NULL,
PRIMARY KEY (UID, RID),
FOREIGN KEY (UID) REFERENCES UserTable(userID),
FOREIGN KEY (RID) REFERENCES ReviewsTable(reviewID));

CREATE TABLE ClubMemberBenefitsTable
(UID INT NOT NULL,
BID INT NOT NULL,
PRIMARY KEY (UID, BID),
FOREIGN KEY (UID) REFERENCES UserTable(userID),
FOREIGN KEY (BID) REFERENCES BenefitsTable(benefitID));


-- Insert data into the movieClub table

INSERT INTO movieClubTable (clubID, name, address, webSite)
VALUES (1, 'Cinema Club', '123 Main St', 'www.cinemaclub.com');

-- Insert data into the Movie table

INSERT INTO MovieTable (movieID, name, time)
VALUES (100, 'Toy Story', '02:30:00');

INSERT INTO MovieTable (movieID, name, time)
VALUES (102, 'Titanic', '04:00:00');

INSERT INTO MovieTable (movieID, name, time)
VALUES (103, 'Pirates of the Caribbean', '04:00:00');

INSERT INTO MovieTable (movieID, name, time)
VALUES (104, 'The Hunger Games', '02:00:00');

INSERT INTO MovieTable (movieID, name, time)
VALUES (105, 'The Neighbors Window', '01:30:00');

INSERT INTO MovieTable (movieID, name, time)
VALUES (107, 'Harry Potter', '04:30:00');

-- Insert data into the Screening table

INSERT INTO ScreeningTable (screeningID, date, startTime, endTime, numberOfCinemaHall, movieID)
VALUES (201, '18-09-2024', '18:00', '19:30', 1, 105);

INSERT INTO ScreeningTable (screeningID, date, startTime, endTime, numberOfCinemaHall, movieID)
VALUES (202, '18-09-2024', '19:00', '21:00', 2, 104);

INSERT INTO ScreeningTable (screeningID, date, startTime, endTime, numberOfCinemaHall, movieID)
VALUES (203, '19-09-2024', '18:00', '22:30', 3, 107);

INSERT INTO ScreeningTable (screeningID, date, startTime, endTime, numberOfCinemaHall, movieID)
VALUES (204, '10-10-2024', '19:00', '21:30', 1, 100);

INSERT INTO ScreeningTable (screeningID, date, startTime, endTime, numberOfCinemaHall, movieID)
VALUES (205, '10-10-2024', '17:00', '19:30', 1, 100);

INSERT INTO ScreeningTable (screeningID, date, startTime, endTime, numberOfCinemaHall, movieID)
VALUES (206, '15-10-2024', '19:00', '21:30', 4, 100);

INSERT INTO ScreeningTable (screeningID, date, startTime, endTime, numberOfCinemaHall, movieID)
VALUES (207, '20-09-2024', '19:00', '21:00', 2, 104);

-- Insert data into the User table

INSERT INTO UserTable (userID,name, password, clubID)
VALUES (300,'John Doe', 'password123', 1);

INSERT INTO UserTable (userID ,name, password, clubID)
VALUES (301,'Maayan Shani', '1234', 1);

INSERT INTO UserTable (userID ,name, password, clubID)
VALUES (302,'Rotem Gilboa', '102030', 1);

INSERT INTO UserTable (userID ,name, password, clubID)
VALUES (303,'Josh Bo', 'jhdbjd', 1);

INSERT INTO UserTable (userID ,name, password, clubID)
VALUES (304,'Guy Kolm', 'lolo123', 1);

INSERT INTO UserTable (userID ,name, password, clubID)
VALUES (305,'Dan Jim', 'koko52', 1);

INSERT INTO UserTable (userID ,name, password, clubID)
VALUES (306,'Idan Amagniv', 'magnivani', 1);

INSERT INTO UserTable (userID ,name, password, clubID)
VALUES (307,'Dana Shem Tov', 'ghsgdh56', 1);

INSERT INTO UserTable (userID ,name, password, clubID)
VALUES (308,'Roni Dalomi', '%$25', 1);

INSERT INTO UserTable (userID ,name, password, clubID)
VALUES (309,'Idan Ophman', 'dsf', 1);

-- Insert data into the Guest table

INSERT INTO GuestTable (userID,limitOfMovies, name, password, clubID)
VALUES (306, 5,'Idan Amagniv','magnivani', 1);

INSERT INTO GuestTable (userID, limitOfMovies, name, password, clubID)
VALUES (304, 5, 'Guy Kolm', 'lolo123', 1);

INSERT INTO GuestTable (userID,limitOfMovies, name, password, clubID)
VALUES (305, 5, 'Dan Jim', 'koko52', 1);

-- Insert data into the MemberClub table

INSERT INTO ClubMemberTable (userID, joinDate, points, name, password, clubID)
VALUES (303 ,'01-01-2023',100,'Josh Bo', 'jhdbjd', 1);

INSERT INTO ClubMemberTable (userID ,joinDate, points, name, password, clubID)
VALUES (300,'01-02-2023', 500,'John Doe', 'password123', 1);

INSERT INTO ClubMemberTable (userID ,joinDate, points, name, password, clubID)
VALUES (307,'10-10-2022', 50,'Dana Shem Tov', 'ghsgdh56', 1);

INSERT INTO ClubMemberTable (userID ,joinDate, points, name, password, clubID)
VALUES (308, '10-09-2022', 1000,'Roni Dalomi', '%$25', 1);

INSERT INTO ClubMemberTable (userID ,joinDate, points, name, password, clubID)
VALUES (309,'10-05-2023', 60, 'Idan Ophman', 'dsf', 1);


-- Insert data into the Manager table

INSERT INTO ManagerTable (userID, phoneNumber, role, startDate, name, password, clubID)
VALUES (301,'053-594-6669', 'Operations Manager', '2020-06-01', 'Maayan Shani', '1234', 1);

INSERT INTO ManagerTable (userID, phoneNumber, role, startDate, name, password, clubID)
VALUES (302,'053-123-8869', 'Operations Manager', '2020-05-01', 'Rotem Gilboa', '102030', 1);


-- Insert data into the Order table

INSERT INTO OrderTable (orderID, amount, userID, ScreeningID, date)
VALUES (400, 100, 303, 201, '01-09-2024');

INSERT INTO OrderTable (orderID, amount, userID, ScreeningID, date)
VALUES (401, 500, 306, 204, '01-09-2024');

INSERT INTO OrderTable (orderID, amount, userID, ScreeningID, date)
VALUES (402, 50, 304, 203, '01-09-2024');

INSERT INTO OrderTable (orderID, amount, userID, ScreeningID, date)
VALUES (403, 357, 309, 201, '01-09-2024');


-- Insert data into the Review table

INSERT INTO ReviewsTable (reviewID, movieID, userID, rating, comment)
VALUES (500, 107, 300, 10, 'Amazing movie with great visuals!');

INSERT INTO ReviewsTable (reviewID, movieID, userID, rating, comment)
VALUES (501, 106, 309, 10, 'Amazing movie.');


INSERT INTO ReviewsTable (reviewID, movieID, userID, rating, comment)
VALUES (502, 105, 309, 10, 'Amazing movie.');

INSERT INTO ReviewsTable (reviewID, movieID, userID, rating, comment)
VALUES (503, 106, 300, 10, 'Amazing movie with great visuals!');

INSERT INTO ReviewsTable (reviewID, movieID, userID, rating, comment)
VALUES (504, 103, 300, 10, 'Amazing movie.');

INSERT INTO ReviewsTable (reviewID, movieID, userID, rating, comment)
VALUES (505, 102, 300, 10, 'Amazing.');

INSERT INTO ReviewsTable (reviewID, movieID, userID, rating, comment)
VALUES (506, 102, 300, 10, 'Amazing.');

INSERT INTO ReviewsTable (reviewID, movieID, userID, rating, comment)
VALUES (506, 105, 300, 10, 'Amazing movie.');

INSERT INTO ReviewsTable (reviewID, movieID, userID, rating, comment)
VALUES (507, 105, 300, 10, 'Great movie.');

INSERT INTO ReviewsTable (reviewID, movieID, userID, rating, comment)
VALUES (508, 107,309 , 3, 'The quality of the film was not good.');

-- Insert data into the Benefits table

INSERT INTO BenefitsTable (benefitID, description, discountRate, userID, gift)
VALUES (600, '10₪ discount on popcorn on Fridays', 10, 303, 'Popcorn');


INSERT INTO BenefitsTable (benefitID, description, discountRate, userID, gift)
VALUES (601, '1 + 1 ticket movie', 50, 302, 'ticket movie');


------------ queries ------------------

SELECT * FROM MovieTable WHERE time > '02:00:00';  

SELECT CM.*
FROM ClubMemberTable CM
WHERE CM.points = (SELECT MIN(points) FROM ClubMemberTable);

SELECT DISTINCT u.userID, u.name, r.rating, r.comment
FROM ReviewsTable r
JOIN UserTable u ON r.userID = u.userID
WHERE r.rating = (SELECT MIN(rating) FROM ReviewsTable);

SELECT DISTINCT u.userID, u.name, o.amount
FROM OrderTable o
JOIN UserTable u ON o.userID = u.userID
WHERE o.amount = (SELECT MAX(amount) FROM OrderTable);

SELECT DISTINCT u.userID, u.name, o.amount
FROM OrderTable o
JOIN UserTable u ON o.userID = u.userID
WHERE o.amount = (SELECT MIN(amount) FROM OrderTable);


SELECT m.name, COUNT(s.screeningID) AS screening_count
FROM MovieTable m
JOIN ScreeningTable s ON m.movieID = s.movieID
GROUP BY m.name


SELECT s.screeningID, m.name AS movie_name, COUNT(o.orderID) AS count_order
FROM ScreeningTable s
JOIN OrderTable o ON s.screeningID = o.ScreeningID
JOIN MovieTable m ON s.movieID = m.movieID
GROUP BY s.screeningID, m.name;

SELECT COUNT(*) AS total_members FROM ClubMemberTable WHERE points > 100;

SELECT s.date, s.startTime, s.endTime, m.name 
FROM ScreeningTable s
JOIN MovieTable m ON s.movieID = m.movieID
WHERE m.name = 'Toy Story';

SELECT m.name AS MovieName, s.date, s.startTime, s.endTime 
FROM ScreeningTable s
JOIN MovieTable m ON s.movieID = m.movieID
WHERE s.date = '18-09-2024';

SELECT m.name AS movie_name, r.comment AS review_comment
FROM ReviewsTable r
JOIN MovieTable m ON r.movieID = m.movieID
WHERE r.userID = 300;

SELECT m.name AS MovieName, s.date, s.startTime, s.endTime 
FROM ScreeningTable s
JOIN MovieTable m ON s.movieID = m.movieID
ORDER BY m.name;

SELECT COUNT(*) AS total_members FROM ClubMemberTable;

SELECT m.name AS Movie, r.rating, r.comment 
FROM MovieTable m
INNER JOIN ReviewsTable r ON m.movieID = r.movieID
ORDER BY m.name, r.rating DESC;

SELECT m.name AS movie_name, SUM(o.amount) AS total_income
FROM MovieTable m
JOIN ScreeningTable s ON m.movieID = s.movieID
JOIN OrderTable o ON s.screeningID = o.ScreeningID
GROUP BY m.name;

----------------VIEW--------------------

---View with movie ratings---

CREATE VIEW MovieRatings AS
SELECT 
    m.movieID,
    m.name AS movie_name,
    ROUND(AVG(r.rating), 2) AS average_rating  
FROM 
    MovieTable m
LEFT JOIN 
    ReviewsTable r ON m.movieID = r.movieID
GROUP BY 
    m.movieID;

SELECT * FROM MovieRatings

----------------PROCEDURE--------------------

CREATE OR REPLACE PROCEDURE add_movie_screening(
    p_date VARCHAR(50),
    p_startTime VARCHAR(50),
    p_endTime VARCHAR(50),
    p_numberOfCinemaHall INT,
    p_movieID INT
)
LANGUAGE plpgsql
AS $$
BEGIN
    -- Check if the movie exists
    IF NOT EXISTS (SELECT 1 FROM MovieTable WHERE movieID = p_movieID) THEN
        RAISE EXCEPTION 'Movie ID % does not exist', p_movieID;
    END IF;

    -- Insert the new screening
    INSERT INTO ScreeningTable (date, startTime, endTime, numberOfCinemaHall, movieID)
    VALUES (p_date, p_startTime, p_endTime, p_numberOfCinemaHall, p_movieID);
END;
$$;


INSERT INTO ScreeningTable (screeningID, date, startTime, endTime, numberOfCinemaHall, movieID)
VALUES (208, '10-10-2024', '19:00', '21:30', 1, 1000);


CALL add_movie_screening('10-10-2024', '19:00', '21:30', 1, 1000);

----------------Triggers--------------------

---1- Update password auto ----

CREATE OR REPLACE FUNCTION update_password_trigger()
RETURNS TRIGGER AS $$
BEGIN
    
    IF TG_TABLE_NAME <> 'UserTable' THEN
        
        RETURN NEW;
    END IF;

   
    UPDATE "UserTable"
    SET password = NEW.password
    WHERE "userID" = NEW.userID AND password IS DISTINCT FROM NEW.password;

    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

-- DROP TRIGGER IF EXISTS update_password_trigger_clubmember ON "ClubMemberTable";

CREATE TRIGGER update_password_trigger_clubmember
AFTER UPDATE OF password ON "ClubMemberTable"
FOR EACH ROW
EXECUTE FUNCTION update_password_trigger();



UPDATE ClubMemberTable
SET password = 'newpassword123'
WHERE userID=303;

UPDATE UserTable
SET password = 'lolo1234'
WHERE userID=304;

---2- Update Points for Club Members After a Review with date and time ----

CREATE OR REPLACE FUNCTION update_points_after_review()
RETURNS TRIGGER AS $$
BEGIN
    
    IF EXISTS (SELECT 1 FROM ClubMemberTable WHERE userID = NEW.userID) THEN
     
        UPDATE ClubMemberTable
        SET points = points + 10,
            last_updated = NOW()
        WHERE userID = NEW.userID;
    END IF;
    
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;


-- DROP TRIGGER IF EXISTS update_points_trigger ON ReviewsTable;

CREATE TRIGGER update_points_trigger
AFTER INSERT ON ReviewsTable
FOR EACH ROW
EXECUTE FUNCTION update_points_after_review();


ALTER TABLE ClubMemberTable
ADD COLUMN last_updated TIMESTAMP NOT NULL DEFAULT NOW();


SELECT* FROM ClubMemberTable

SELECT* FROM ReviewsTable


---3- prevent negative order amount  ----

CREATE OR REPLACE FUNCTION prevent_negative_order_amount()
RETURNS TRIGGER AS $$
BEGIN
    IF NEW.amount < 0 THEN
        RAISE EXCEPTION 'Amount cannot be negative';
    END IF;
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;


CREATE TRIGGER check_order_amount
BEFORE INSERT OR UPDATE ON OrderTable
FOR EACH ROW
EXECUTE FUNCTION prevent_negative_order_amount();

INSERT INTO OrderTable (orderID, amount, userID, ScreeningID, date)
VALUES (405, -50, 301, 202, '01-09-2024');
