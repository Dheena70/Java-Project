# Student Management System

A JSP and Servlet based Student Management System built using:

- Java
- JSP
- Servlets
- JSTL
- MySQL
- Maven
- Apache Tomcat
- JDBC
- Apache Commons DBCP2

## Features

- Add Student
- View Students
- Update Student
- Delete Student
- Server-side validation
- CSRF protection
- Prepared Statements
- Connection pooling
- MVC architecture

## Technologies

| Technology | Version |
|---|---|
| Java | 17+ |
| Tomcat | 10.1.x |
| Servlet | 6.0 |
| JSP | Jakarta |
| JSTL | 3.0 |
| MySQL | 8+ |
| Maven | 3+ |

## Architecture

Browser
→ Servlet
→ DAO
→ DBUtil
→ MySQL

## Run

1. Create the MySQL database.
2. Execute `schema.sql`.
3. Configure `db.properties`.
4. Update Maven dependencies.
5. Deploy the WAR to Tomcat.
6. Open the application in the browser.