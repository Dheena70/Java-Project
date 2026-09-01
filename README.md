# 🎓 Student Management & Performance Analytics Portal

[![Java](https://img.shields.io/badge/Java-17%2B-ED8B00?style=for-the-badge&logo=openjdk&logoColor=white)](https://www.oracle.com/java/)
[![Jakarta EE](https://img.shields.io/badge/Jakarta%20EE-10-F05032?style=for-the-badge&logo=eclipse&logoColor=white)](https://jakarta.ee/)
[![Apache Tomcat](https://img.shields.io/badge/Apache%20Tomcat-10.1.36-F8DC75?style=for-the-badge&logo=apachetomcat&logoColor=black)](https://tomcat.apache.org/)
[![MySQL](https://img.shields.io/badge/MySQL-8.0%2B-4479A1?style=for-the-badge&logo=mysql&logoColor=white)](https://www.mysql.com/)
[![JSP](https://img.shields.io/badge/JSP%20%26%20JSTL-3.0-blue?style=for-the-badge)](https://jakarta.ee/specifications/pages/)

A modern, full-stack Java Web Application built with **Jakarta Servlets**, **JSP (JavaServer Pages)**, **JSTL**, and **MySQL**, featuring a modern UI/UX dashboard, real-time multi-criteria live search, student performance analytics, and database CRUD operations.

---

## 🌟 Key Features

### 1. 🚀 Modern Control Center Dashboard (`/home`)
* **Live Stats Counters**: Instant counts for *Total Enrolled Students*, *Female Students*, *Male Students*, and *High Achievers (CGPA &ge; 9.0)*.
* **Student Registration Form**: Modern 2-column responsive form with 9 validated fields (Register Number, Name, Email, Gender, Department, CGPA, Phone, and Date of Birth).
* **Live Type-to-Search**: Filter and choose students for update by typing **Name**, **Student ID**, or **Department**.
* **Interactive Profile Updates**: Toggleable field-level checkboxes with visual editing feedback.
* **Safe Profile Deletion**: Review profile information before confirming deletion.

### 2. 📊 Student Directory & Analytics Viewport (`/select`)
* **Real-time Filtering**: Search instantly across all columns as you type.
* **Quick Filters**: Filter by Gender (*Female Only* / *Male Only*) and Department.
* **Avatar Badges**: Dynamic colorful initials avatar for every student profile.
* **Department Badges**: Color-coded badges for all 10 engineering and science departments.
* **Performance Rating Pills**: High-contrast CGPA rating badges with ⭐ Gold Star indicators for top achievers.

### 3. 🛡️ Robust Architecture & Security
* **MVC Pattern**: Strict separation of Model (`Student`), View (JSP), and Controller (`HttpServlet`).
* **DAO Layer (`StudentDAO`)**: Clean data access layer handling parameterized SQL queries.
* **Zero-Leak JDBC (`DBUtil`)**: Safe connection management compatible with MySQL 8 `caching_sha2_password` authentication (`allowPublicKeyRetrieval=true`).
* **Input Validation & CSRF Protection**: Server-side and client-side validation rules.

---

## 🛠️ Technology Stack

| Layer | Technology |
|---|---|
| **Backend / Framework** | Java 17+, Jakarta Servlets 6.0 |
| **Server** | Apache Tomcat 10.1+ |
| **Database** | MySQL Server 8.0+ |
| **View Engine** | JSP (JavaServer Pages) 3.0, JSTL Core Tags |
| **Frontend Styling** | Modern CSS3 (CSS Grid, Flexbox, Glassmorphism, CSS Variables) |
| **Typography & Icons** | Google Fonts (*Poppins*), FontAwesome 6.5 |
| **Database Connectivity** | MySQL Connector/J 8.0+ |

---

## 🗄️ Database Setup

### 1. Create MySQL Database & Table
Run the following SQL commands in your MySQL CLI or MySQL Workbench:

```sql
CREATE DATABASE IF NOT EXISTS studentjsp;
USE studentjsp;

CREATE TABLE IF NOT EXISTS student (
    id INT AUTO_INCREMENT PRIMARY KEY,
    register_number VARCHAR(50) NOT NULL,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) NOT NULL,
    gender VARCHAR(10) NOT NULL,
    department VARCHAR(100) NOT NULL,
    cgpa DECIMAL(3,2) NOT NULL,
    phone_number VARCHAR(10) NOT NULL,
    date_of_birth DATE NOT NULL,
    UNIQUE KEY uq_register_number (register_number),
    UNIQUE KEY uq_email (email)
);
```

### 2. Configure Database Credentials
Edit `src/main/resources/db.properties`:

```properties
db.driver=com.mysql.cj.jdbc.Driver
db.url=jdbc:mysql://localhost:3306/studentjsp?useSSL=false&allowPublicKeyRetrieval=true&serverTimezone=UTC
db.user=your_mysql_username
db.password=your_mysql_password
```

---

## 🚀 How to Run the Project

### Prerequisites:
1. **JDK 17** or higher installed.
2. **Eclipse IDE for Enterprise Java and Web Developers**.
3. **Apache Tomcat 10.1+** configured in Eclipse.
4. **MySQL Server 8.0+** running locally.

### Steps:
1. **Clone the Repository**:
   ```bash
   git clone https://github.com/Dheena70/Java-Project.git
   ```
2. **Import into Eclipse**:
   * Open Eclipse &rarr; `File` &rarr; `Open Projects from File System...`
   * Select the cloned folder and click **Finish**.
3. **Deploy on Tomcat 10**:
   * Right-click on the project &rarr; `Run As` &rarr; `Run on Server` &rarr; Choose **Apache Tomcat v10.1**.
4. **Access the Application**:
   * Open your browser and navigate to:
     ```text
     http://localhost:8080/JSP.Project/home
     ```

---

## 📁 Project Structure

```text
Java-Project/
└── JSP.Project/
    ├── src/
    │   └── main/
    │       ├── java/
    │       │   ├── myStudent/
    │       │   │   ├── Student.java          # Java Bean Model
    │       │   │   └── StudentDAO.java       # Database Access Object
    │       │   ├── servlet/
    │       │   │   ├── HomeServlet.java      # Dashboard Controller (/home)
    │       │   │   ├── InsertServlet.java    # Student Registration (/insert)
    │       │   │   ├── SelectServlet.java    # Directory View (/select)
    │       │   │   ├── UpdateProcessServlet.java # Profile Updater (/updateProcess)
    │       │   │   ├── DeleteConfirmServlet.java # Delete Review (/deleteConfirm)
    │       │   │   └── DeleteServlet.java    # Delete Controller (/delete)
    │       │   └── util/
    │       │       ├── DBUtil.java           # Safe MySQL Connection Manager
    │       │       ├── CsrfUtil.java         # CSRF Security Utilities
    │       │       └── ValidationUtil.java   # Input Validation Helper
    │       ├── resources/
    │       │   ├── db.properties             # Database Config
    │       │   └── schema.sql.txt            # DB Creation Script
    │       └── webapp/
    │           ├── WEB-INF/
    │           │   ├── web.xml               # Deployment Descriptor
    │           │   └── views/
    │           │       ├── index.jsp         # Modern Home Dashboard
    │           │       ├── select.jsp        # Modern Student Directory
    │           │       ├── confirmDelete.jsp # Delete Review Modal
    │           │       └── deleteResult.jsp  # Status Feedback Card
    │           ├── index.jsp                 # Direct Webapp Dashboard
    │           ├── select.jsp                # Direct Webapp Directory
    │           ├── insert.jsp                # Direct Insert Processor
    │           ├── ConfirmDelete.jsp         # Direct Delete Confirmation
    │           ├── Delete.jsp                # Direct Delete Processor
    │           ├── Update.jsp                # Direct Update View
    │           └── Updateprocess.jsp         # Direct Update Processor
    └── README.md
```

---

## 👨‍💻 Author

* **Dheena Dhayalan** - [GitHub: @Dheena70](https://github.com/Dheena70)

---

## 📄 License

This project is licensed under the MIT License.
