Overview
This is a Java-based Hotel Management System that allows both administrators and customers to interact with the system for various hotel operations. The system uses MySQL for database management and provides functionalities like room management, customer registration, room booking, and more.

Features
Admin Portal
Insert Room Details: Add new rooms to the system with details like room number, type, availability, and price.

Update Room Details: Modify existing room information.

Delete Room Details: Remove rooms from the system.

Display Room Details: View all available rooms and their details.

Display Customer Details: View all registered customers and their booking information.

Update Customer Details: Modify customer booking information.

Customer Portal
View Available Rooms: See a list of all available rooms.

View Facilities: Check out the facilities provided in different room types (Normal, Medium, Executive).

Book Rooms: Make a booking by providing personal details and selecting an available room.

Technologies Used
Java: Core programming language.

MySQL: Database management system.

JDBC: Java Database Connectivity for database operations.

Java Time API: For date calculations in bookings.

Database Schema
The system uses the following tables:

room: Stores room details (room_no, room_type, room_available, room_price).

customer: Stores customer booking information (customer_name, room_no, customer_roomType, check-in/out dates, total payment).

customer_registration: Stores customer registration details (name, gender, birthdate, contact, email, address).

Setup Instructions
Prerequisites
Java Development Kit (JDK) 8 or later

MySQL Server

MySQL Connector/J (JDBC driver)

Installation Steps
Database Setup:

Create a MySQL database named hotelmanagement.

Execute the SQL scripts to create the required tables.

Configuration:

Update the database connection details in the code:

java
String dbUrl = "jdbc:mysql://localhost:3306/hotelmanagement";
String dbUser = "root";
String dbPass = ""; // your MySQL password
Run the Application:

Compile and run the HotelManagementSystem class.

Usage
Admin Access:

Use the admin portal to manage rooms and view customer details.

Admin options are displayed in a menu-driven interface.

Customer Access:

Customers can register, view available rooms, check facilities, and book rooms.

The system validates inputs like email format, phone number, etc.

Code Structure
Main Class: HotelManagementSystem - Entry point with main menu.

Admin Class: Handles all admin operations.

Customer Class: Handles all customer operations.

Room Class: Model class for room details.

Hotel1 Class: Linked list implementation for room management.

Validation Checks
Room type validation (normal/medium/executive)

Email format validation (must end with @gmail.com)

Phone number validation (10 digits)

Date format validation for bookings

Name validation (alphabets only)

Future Enhancements
Add payment gateway integration

Implement user authentication

Add more room categories and facilities

Implement reporting features

Note
Make sure to properly configure the MySQL connection details before running the application. The system currently uses a root user with no password for demonstration purposes - in a production environment, proper security measures should be implemented.