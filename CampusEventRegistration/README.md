# Campus Event Registration System

A complete, fully functional Campus Event Registration System built with Java Servlets, JSP, JDBC, MySQL, and Apache Tomcat 9.

## Features

### Admin Dashboard
- Create new campus events
- View all events created
- View list of students registered for each event

### Student Dashboard
- Register for an account
- Login to the system
- View all available events
- Register/Apply for events
- View personal event registrations

### Security Features
- Role-based access control (Admin/Student)
- Session-based authentication
- SQL injection prevention (Prepared Statements)
- Password protection
- Duplicate email validation
- Duplicate event registration prevention

## Technology Stack

- **Java**: JDK 8 or higher
- **Web Framework**: Servlets (no annotations, XML config only)
- **View Layer**: JSP (Java Server Pages)
- **Database**: MySQL 5.7+
- **JDBC Driver**: MySQL Connector/J
- **Web Server**: Apache Tomcat 9.0
- **Frontend**: HTML5 + CSS3 (No frameworks)

## Project Structure

```
CampusEventRegistration/
├── src/
│   └── com/
│       └── campusevent/
│           ├── models/
│           │   ├── User.java
│           │   ├── Event.java
│           │   └── Registration.java
│           ├── dao/
│           │   ├── UserDAO.java
│           │   ├── EventDAO.java
│           │   └── RegistrationDAO.java
│           ├── servlets/
│           │   ├── LoginServlet.java
│           │   ├── RegisterServlet.java
│           │   ├── CreateEventServlet.java
│           │   ├── ViewEventsServlet.java
│           │   ├── ApplyEventServlet.java
│           │   ├── ViewRegistrationsServlet.java
│           │   └── LogoutServlet.java
│           └── util/
│               └── DBConnection.java
├── WebContent/
│   ├── login.jsp
│   ├── register.jsp
│   ├── adminDashboard.jsp
│   ├── createEvent.jsp
│   ├── studentDashboard.jsp
│   ├── viewEvents.jsp
│   ├── viewRegistrations.jsp
│   ├── css/
│   │   └── style.css
│   └── WEB-INF/
│       └── web.xml
└── database_setup.sql
```

## Database Schema

### Users Table
```sql
CREATE TABLE users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    password VARCHAR(100) NOT NULL,
    role VARCHAR(20) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
```

### Events Table
```sql
CREATE TABLE events (
    event_id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    description TEXT NOT NULL,
    date DATE NOT NULL,
    created_by INT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (created_by) REFERENCES users(id)
);
```

### Registrations Table
```sql
CREATE TABLE registrations (
    id INT AUTO_INCREMENT PRIMARY KEY,
    student_id INT NOT NULL,
    event_id INT NOT NULL,
    registered_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (student_id) REFERENCES users(id),
    FOREIGN KEY (event_id) REFERENCES events(event_id),
    UNIQUE KEY unique_registration (student_id, event_id)
);
```

## Setup and Installation

### Prerequisites
1. **Java Development Kit (JDK 8+)** - [Download](https://www.oracle.com/java/technologies/downloads/)
2. **MySQL Server 5.7+** - [Download](https://www.mysql.com/downloads/)
3. **Apache Tomcat 9.0** - [Download](https://tomcat.apache.org/download-90.cgi)
4. **MySQL Connector/J (JDBC Driver)** - [Download](https://dev.mysql.com/downloads/connector/j/)

### Step 1: Database Setup

1. Open MySQL Command Line or MySQL Workbench
2. Run the following commands:
```bash
mysql -u root -p < database_setup.sql
```
   Or copy-paste the contents of `database_setup.sql` in MySQL and execute

3. Verify database creation:
```sql
USE campus_event_db;
SHOW TABLES;
```

### Step 2: Update Database Connection

Update the database credentials in `src/com/campusevent/util/DBConnection.java`:

```java
private static final String URL = "jdbc:mysql://localhost:3306/campus_event_db";
private static final String USER = "root";
private static final String PASSWORD = ""; // Your MySQL password
```

### Step 3: Add JDBC Driver to Tomcat

1. Download MySQL Connector/J (mysql-connector-java-*.jar)
2. Place the JAR file in `$TOMCAT_HOME/lib/` directory

### Step 4: Compile and Deploy

#### Using Command Line:

1. Navigate to project directory:
```bash
cd CampusEventRegistration
```

2. Create build directory:
```bash
mkdir -p build
```

3. Compile Java source files:
```bash
javac -d build src/com/campusevent/models/*.java
javac -cp build -d build src/com/campusevent/util/*.java
javac -cp build -d build src/com/campusevent/dao/*.java
javac -cp build:$TOMCAT_HOME/lib/servlet-api.jar -d build src/com/campusevent/servlets/*.java
```

4. Create WAR file:
```bash
mkdir -p build/CampusEventRegistration/WEB-INF/classes
mkdir -p build/CampusEventRegistration/WEB-INF/lib
cp -r build/com build/CampusEventRegistration/WEB-INF/classes/
cp WebContent/* build/CampusEventRegistration/
cp WebContent/WEB-INF/web.xml build/CampusEventRegistration/WEB-INF/
cp WebContent/css/* build/CampusEventRegistration/css/
cd build/CampusEventRegistration
jar -cvf ../CampusEventRegistration.war *
```

5. Deploy to Tomcat:
   - Copy `CampusEventRegistration.war` to `$TOMCAT_HOME/webapps/`
   - Or use Tomcat Manager if available

#### Using IDE (Eclipse):

1. Create a new Dynamic Web Project
2. Configure Apache Tomcat 9 as server runtime
3. Copy the src and WebContent folders to the project
4. Right-click project → Export → WAR file to `$TOMCAT_HOME/webapps/`

### Step 5: Start Tomcat

```bash
cd $TOMCAT_HOME/bin
./startup.sh  # On Linux/Mac
startup.bat   # On Windows
```

### Step 6: Access the Application

Open your browser and navigate to:
```
http://localhost:8080/CampusEventRegistration
```

## Default Login Credentials

### Admin Account
- **Email**: admin@campus.com
- **Password**: admin123

### Student Accounts
- **Email**: john@campus.com, **Password**: john123
- **Email**: jane@campus.com, **Password**: jane123
- **Email**: bob@campus.com, **Password**: bob123

## Application Flow

### Admin Flow:
1. Login with admin credentials
2. Access Admin Dashboard
3. Create new events
4. View all created events
5. Click "View Registrations" to see registered students
6. Logout

### Student Flow:
1. Register with name, email, password
2. Login with credentials
3. Access Student Dashboard
4. Browse "Available Events"
5. Register for desired events
6. View personal registrations
7. Logout

## Key Features Explanation

### Authentication
- Session-based authentication using `HttpSession`
- Login validates email and password
- Role-based redirection (Admin/Student)

### Form Handling
- All forms use POST method for data submission
- Input validation on both client and server side
- Error messages displayed for validation failures

### Database Operations
- All database queries use Prepared Statements to prevent SQL injection
- DAO pattern for database access
- Connection pooling ready

### Session Management
- Session timeout configured
- Logout clears session
- Session attributes store user ID, name, and role

## File Descriptions

### Models (src/com/campusevent/models/)
- **User.java**: User entity with id, name, email, password, role
- **Event.java**: Event entity with event details
- **Registration.java**: Registration entity linking students to events

### DAO (src/com/campusevent/dao/)
- **UserDAO.java**: User database operations (register, authenticate, get by ID)
- **EventDAO.java**: Event database operations (create, retrieve, delete)
- **RegistrationDAO.java**: Registration operations (register, check, retrieve, count)

### Servlets (src/com/campusevent/servlets/)
- **LoginServlet**: Handles user login and role-based redirection
- **RegisterServlet**: Handles student registration
- **CreateEventServlet**: Creates new events (Admin only)
- **ViewEventsServlet**: Displays events
- **ApplyEventServlet**: Registers student for an event
- **ViewRegistrationsServlet**: Shows registrations (different for Admin/Student)
- **LogoutServlet**: Handles session logout

### JSP Views (WebContent/)
- **login.jsp**: Login form
- **register.jsp**: Student registration form
- **adminDashboard.jsp**: Admin home page
- **createEvent.jsp**: Event creation form
- **studentDashboard.jsp**: Student home page
- **viewEvents.jsp**: Events list
- **viewRegistrations.jsp**: Registrations details

### Configuration (WebContent/WEB-INF/)
- **web.xml**: Servlet mappings and configuration
- **css/style.css**: Application styling

## Troubleshooting

### Database Connection Error
- Ensure MySQL is running: `mysql -u root -p`
- Check database credentials in `DBConnection.java`
- Verify MySQL JDBC driver is in Tomcat lib folder
- Check firewall settings (port 3306)

### Servlet Not Found (404)
- Verify servlet mappings in `web.xml`
- Check web.xml is in `WEB-INF` folder
- Ensure project is deployed correctly

### JSP Pages Not Loading
- Verify JSP files are in root of WebContent directory
- Check Tomcat logs: `$TOMCAT_HOME/logs/catalina.out`

### Session Issues
- Check browser allows cookies
- Verify session configuration in `web.xml`

## Security Considerations

1. **Password Storage**: Currently stored as plain text (use MD5/SHA for production)
2. **HTTPS**: Use HTTPS in production
3. **Session Timeout**: Configure appropriate timeout values
4. **Input Validation**: Enhance validation for production use
5. **SQL Injection**: Already protected with Prepared Statements

## Future Enhancements

- Password hashing (MD5, SHA-256, bcrypt)
- Email verification for registration
- Event search and filtering
- Pagination for large datasets
- Admin profile management
- Event cancellation
- Student feedback/ratings
- Email notifications
- Two-factor authentication

## Code Quality

- Clean MVC separation
- Clear naming conventions
- Minimal dependencies
- No frameworks (just core Java)
- Beginner-friendly and readable
- Fully commented code
- Error handling and validation

## License

This project is provided as-is for educational purposes.

## Support

For issues or questions:
1. Check the Tomcat logs
2. Verify database setup
3. Ensure all files are in correct directories
4. Check database credentials

## Author

Campus Event Registration System - Educational Project

---

**Happy Learning!** 🎓
