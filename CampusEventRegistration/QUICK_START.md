# Quick Start Guide - Campus Event Registration System

## 5-Minute Setup

### Prerequisites
- MySQL Server running
- Apache Tomcat 9 installed
- JDK 8 or higher
- MySQL JDBC driver (mysql-connector-java-*.jar)

### Step 1: Database Setup (1 minute)
```bash
mysql -u root -p < database_setup.sql
```
Verify: `mysql -u root -p`  
```sql
USE campus_event_db;
SHOW TABLES;
```

### Step 2: Update Credentials (1 minute)
Edit: `src/com/campusevent/util/DBConnection.java`
```java
private static final String USER = "root";      // Your username
private static final String PASSWORD = "";      // Your password
```

### Step 3: Add MySQL Driver (1 minute)
Copy `mysql-connector-java-*.jar` to:
```
$TOMCAT_HOME/lib/
```

### Step 4: Compile & Deploy (1 minute)

**Windows:**
```bash
cd CampusEventRegistration
build.bat
```

**Linux/Mac:**
```bash
cd CampusEventRegistration
chmod +x build.sh
./build.sh
```

### Step 5: Start Tomcat (1 minute)
```bash
$TOMCAT_HOME/bin/startup.bat      # Windows
$TOMCAT_HOME/bin/startup.sh       # Linux/Mac
```

### Access Application
```
http://localhost:8080/CampusEventRegistration
```

## Default Credentials

**Admin:**
- Email: `admin@campus.com`
- Password: `admin123`

**Student:**
- Email: `john@campus.com`
- Password: `john123`

## What You Can Do

### As Admin
1. Create events
2. View created events
3. See all registered students

### As Student
1. Register account
2. View available events
3. Register for events
4. View personal registrations

## Troubleshooting

| Issue | Solution |
|-------|----------|
| Database connection error | Check MySQL is running, verify credentials |
| Servlet not found (404) | Restart Tomcat, verify web.xml |
| Page won't load | Check Tomcat logs: `$TOMCAT_HOME/logs/catalina.out` |
| Session issues | Clear browser cookies, check timeout setting |

## Key Files

- **Database**: `database_setup.sql`
- **Java Source**: `src/com/campusevent/`
- **Web Files**: `WebContent/`
- **Configuration**: `WebContent/WEB-INF/web.xml`
- **Styles**: `WebContent/css/style.css`

## Verification Checklist

- [ ] MySQL database created with tables
- [ ] Database credentials updated
- [ ] MySQL JDBC driver in Tomcat lib
- [ ] Project compiled successfully
- [ ] WAR file in Tomcat webapps
- [ ] Tomcat started
- [ ] Can access login page
- [ ] Can login with admin account
- [ ] Can create event
- [ ] Can register as student
- [ ] Can apply for event

## Common Ports

- Tomcat: `http://localhost:8080`
- MySQL: `localhost:3306`

## Next Steps

1. Read full [README.md](README.md) for detailed information
2. Check [API_REFERENCE.txt](API_REFERENCE.txt) for all endpoints
3. Review [DEPLOYMENT_GUIDE.txt](DEPLOYMENT_GUIDE.txt) for advanced setup
4. Explore source code in `src/` directory

## Support

For detailed help, see:
- README.md - Full documentation
- DEPLOYMENT_GUIDE.txt - Step-by-step deployment
- API_REFERENCE.txt - All endpoints and URLs

---

**Enjoy using Campus Event Registration System!** 🎓
