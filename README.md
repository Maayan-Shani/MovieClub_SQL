# 🎬 Movie Club Management System (SQL)

## 📌 Overview
This project implements a **Movie Club Management System** using **SQL**.

The system manages movies, screenings, users, reviews, and ticket orders for a movie club.  
Users can browse screenings, purchase tickets, and write reviews.  
Club members receive benefits such as discounts and reward points.

---

## 👥 Users

The system supports three types of users:

- **Guest Users** – can view screenings and purchase tickets.
- **Club Members** – can watch screenings, write reviews, collect points and receive benefits.
- **Managers** – responsible for managing movies, screenings, and club members.

---

## 🗄 Main Tables

The database includes several entities:

- `MovieClub`
- `Movie`
- `Screening`
- `User`
- `Guest`
- `ClubMember`
- `Manager`
- `Order`
- `Reviews`
- `Benefits`

Additional relationship tables manage connections between movies, users, orders, and screenings.

---

## ▶ Running the Database

To run the project:

1. Open **PostgreSQL / pgAdmin** or another SQL environment.
2. Create a new database.
3. Run the SQL script file that contains the tables, inserts, queries, triggers and procedures.

Example:

```sql
CREATE DATABASE MovieClubManagementSystem;
```

Then execute the SQL file:

```sql
\i movie_club_database.sql
```

This will create all tables, insert sample data, and add queries, triggers, procedures and views.

---

## 📊 Example Queries

The system includes SQL queries such as:

- Movies longer than 2 hours
- Club member with the lowest points
- Users with the highest or lowest order amount
- Number of screenings per movie
- Number of orders per movie
- Screenings of a specific movie
- Reviews written by a specific user
- Total income per movie

---

## 👁 View

A view was created to calculate the **average rating of each movie**.

```sql
CREATE VIEW MovieRatings AS
SELECT 
    m.movieID,
    m.name AS movie_name,
    ROUND(AVG(r.rating),2) AS average_rating
FROM MovieTable m
LEFT JOIN ReviewsTable r
ON m.movieID = r.movieID
GROUP BY m.movieID;
```

---

## ⚙ Procedure

A stored procedure was implemented to **add a new screening** only if the movie exists in the database.

---

## ⚡ Triggers

The project includes triggers for:

- Automatic password update
- Updating club member points after writing a review
- Preventing negative order amounts

---

## 🛠 Technologies Used

- **SQL**
- **PostgreSQL**
- Relational Database Design
- Views
- Stored Procedures
- Triggers

---
