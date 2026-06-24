# Food Ordering System API

Backend application for a food ordering and restaurant management system developed using Spring Boot.

## Technologies

* Java 21
* Spring Boot 3
* Spring Security
* Spring Data JPA
* MySQL
* JWT Authentication
* Maven
* Lombok

## Features

### Authentication

* User registration
* User login
* JWT token generation
* Secure API endpoints

### Restaurant Management

* Create and manage restaurants
* Retrieve restaurant information

### Menu Management

* Create menus
* Assign menus to restaurants
* Manage menu categories

### Categories

* Create food categories
* Assign categories to menu items

### User Management

* User roles
* Protected endpoints with Spring Security

## Project Structure

```text
controllers/
entities/
repositories/
services/
security/
filters/
configuration/
exceptions/
mappers/
```

## Database

The application uses MySQL.

Example configuration:

```properties
spring.datasource.url=jdbc:mysql://localhost:3306/food_system
spring.datasource.username=root
spring.datasource.password=your_password
```

## Running the Application

1. Clone the repository

```bash
git clone <repository-url>
```

2. Configure MySQL database

3. Run the application

```bash
mvn spring-boot:run
```

or

```bash
mvn clean install
```

## Future Improvements

* Order management
* Delivery tracking
* Admin dashboard
* Reviews and ratings
* Frontend integration

## Author

Dušan Milošević
