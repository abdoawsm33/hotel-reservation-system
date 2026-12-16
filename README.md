# Hotel Reservation System

A MySQL database for a small hotel. It stores rooms, guests, bookings, and payments. The SQL examples show how to view booking details, find available rooms for a date range, and calculate the total amount paid for each booking.

## Database design

| Table | What it stores |
| --- | --- |
| `rooms` | Room number, room type, and nightly price |
| `guests` | Guest name and email address |
| `bookings` | The guest, room, check-in date, and check-out date for each booking |
| `payments` | The booking, amount, and date of each payment |

Each booking belongs to one guest and one room. A guest or room can have multiple bookings over time. A booking can have zero or more payments. The database requires unique room numbers, a check-out date later than the check-in date, and positive payment amounts.

[View the ER diagram](hotel_reservation_erd.png).

## How to run

Open the SQL files in MySQL Workbench and connect to a MySQL 8.0.16 or later server. Use a fresh project database when loading the sample data for the first time.

1. Run the statements that create and select the `hotel_reservation` database.
2. Run the `CREATE TABLE` statements in this order: `rooms`, `guests`, `bookings`, then `payments`.
3. Run the sample `INSERT` statements in the same order so each booking and payment can reference existing records. If a file contains both table creation and sample data, run each section at the corresponding step.
4. Run the example queries. These show booking details using joins, available rooms for a date range, and total payments per booking.
5. For the CRUD demo, insert the temporary guest, check their generated `guest_id`, then use that ID in the `UPDATE` and `DELETE` statements.

Run the negative-payment test on its own. MySQL should reject it with error 3819 because it violates the payment amount constraint.
