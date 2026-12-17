# Hotel Reservation System

## Project Overview

This project is a relational database system designed to
manage hotel guests, rooms, room types, reservations and
payments.

The system was developed using MariaDB, SQL and DBeaver
as part of the B103 university assessment.

## Technologies Used

- MariaDB
- SQL
- DBeaver
- GitHub

## Features

- Guest information management
- Room and room type management
- Hotel reservation management
- Payment recording
- Revenue calculation
- Primary and foreign key relationships
- Data validation using database constraints
- Reservation details view
- Database backup

## Database Structure

The database consists of five tables:

1. guests
2. rooms
3. room_types
4. reservations
5. payments

It also includes a reservation_details view.

## Entity Relationship Diagram

![Hotel Reservation ERD](hotel_reservation.png)

## Project Files

- SQL backup: Contains the exported database structure
  and sample data.
- queries.sql: Contains SQL statements and testing queries.
- hotel_reservation.png: Entity Relationship Diagram.
- README.md: Project documentation.

## Database Testing

The following results were obtained during testing:

| Test | Result |
|---|---|
| Database tables | 5 tables |
| Database views | 1 view |
| Sample records | 18 records |
| Database constraints | 18 constraints |
| Invalid reservation relationships | 0 |
| Invalid reservation dates | 0 |
| Completed payments | 1 |
| Total completed payment amount | 150 |

## How to Run

1. Install MariaDB and DBeaver.
2. Connect DBeaver to MariaDB.
3. Create a database named hotel_reservation.
4. Import the SQL backup into the database.
5. Review and execute the relevant SQL statements
   from queries.sql.

## Future Improvements

- Prevention of overlapping room reservations
- Improved database security
- Additional sample data and testing
- Development of a user-friendly booking interface

## Author

Tahasin Ahamad

GISMA University of Applied Sciences
