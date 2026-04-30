# Fresh Setup Guide

## Before Starting

Install these on your system:
1. JDK 8 or higher
2. MySQL 5.7 or higher
3. Apache Tomcat 9.0
4. MySQL Connector/J (JDBC driver)

After installing Tomcat, copy the MySQL JDBC JAR to:
Tomcat\lib\ folder

---

## Step 1: Navigate to Project

Open PowerShell and go to your project folder:

    cd c:\coding\WT-CBP\CampusEventRegistration

---

## Step 2: Create Database

Run this command to load the database setup:

    mysql -u root --password=root < database_setup.sql

If that doesn't work, use:

    Get-Content database_setup.sql | mysql -u root --password=root

If MySQL is not in PATH, use full path:

    "C:\Program Files\MySQL\MySQL Server 8.0\bin\mysql" -u root --password=root < database_setup.sql

---

## Step 3: Update Database Credentials

Open this file in any text editor:

    src/com/campusevent/util/DBConnection.java

Find these lines and update with your MySQL username and password:

    private static final String USER = "root";
    private static final String PASSWORD = "root";

---

## Step 4: Create Build Folders

    mkdir -Force build\classes

---

## Step 5: Compile Models

    javac -d build\classes -sourcepath src src\com\campusevent\models\*.java

---

## Step 6: Compile Utilities

    javac -cp build\classes -d build\classes -sourcepath src src\com\campusevent\util\*.java

---

## Step 7: Compile DAO Classes

    javac -cp build\classes -d build\classes -sourcepath src src\com\campusevent\dao\*.java

---

## Step 8: Compile Servlets

Replace the Tomcat path with your actual installation path:

    javac -cp "build\classes;C:\apache-tomcat-9.0.117\apache-tomcat-9.0.117\lib\servlet-api.jar" -d build\classes -sourcepath src src\com\campusevent\servlets\*.java

---

## Step 9: Verify Compilation

    ls build\classes\com\campusevent\servlets\LoginServlet.class

You should see LoginServlet.class file.

---

## Step 10: Create WAR Directory

    mkdir -Force build\CampusEventRegistration\WEB-INF\classes
    mkdir -Force build\CampusEventRegistration\css

---

## Step 11: Copy Compiled Classes

    Copy-Item -Path build\classes\com -Destination build\CampusEventRegistration\WEB-INF\classes\ -Recurse -Force

---

## Step 12: Copy JSP Files

    Copy-Item -Path WebContent\*.jsp -Destination build\CampusEventRegistration\ -Force

---

## Step 13: Copy CSS Files

    Copy-Item -Path WebContent\css\* -Destination build\CampusEventRegistration\css\ -Force

---

## Step 14: Copy web.xml

    Copy-Item -Path WebContent\WEB-INF\web.xml -Destination build\CampusEventRegistration\WEB-INF\ -Force

---

## Step 15: Create WAR File

    cd build\CampusEventRegistration
    jar -cvf ..\CampusEventRegistration.war *
    cd ..\..

---

## Step 16: Deploy to Tomcat

Replace the Tomcat path with your actual installation:

    Copy-Item -Path build\CampusEventRegistration.war -Destination "C:\apache-tomcat-9.0.117\apache-tomcat-9.0.117\webapps\" -Force

---

## Step 17: Start Tomcat

    C:\apache-tomcat-9.0.117\apache-tomcat-9.0.117\bin\startup.bat

Wait for the startup message in the window that opens.

---

## Step 18: Open Application

Open your browser and go to:

    http://localhost:8080/CampusEventRegistration

---

## Login Credentials

Admin:
- Email: admin@campus.com
- Password: admin123

Student:
- Email: john@campus.com
- Password: john123

---

## System-Specific Changes

When setting up on a new system, change these:

1. Database credentials in src/com/campusevent/util/DBConnection.java
2. Tomcat path in Step 8 and Step 16
3. MySQL path if not in system PATH

Find your Tomcat installation:

    Get-ChildItem "C:\" -Filter "*tomcat*" -Directory -Recurse

---
## start the Tomcat server
    C:\apache-tomcat-9.0.117\apache-tomcat-9.0.117\bin\startup.bat

Then open: http://localhost:8080/CampusEventRegistration
