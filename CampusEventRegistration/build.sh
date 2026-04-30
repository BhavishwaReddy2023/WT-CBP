#!/bin/bash

# Shell script to compile CampusEventRegistration project
# Set these paths according to your installation

# Set Tomcat Home
TOMCAT_HOME="/path/to/apache-tomcat-9.0.x"

# Create directories
mkdir -p build/classes
mkdir -p build/CampusEventRegistration/WEB-INF/classes
mkdir -p build/CampusEventRegistration/css

echo "Compiling Models..."
javac -d build/classes -sourcepath src src/com/campusevent/models/*.java
if [ $? -ne 0 ]; then
    echo "ERROR: Failed to compile models"
    exit 1
fi

echo "Compiling Utilities..."
javac -cp build/classes -d build/classes -sourcepath src src/com/campusevent/util/*.java
if [ $? -ne 0 ]; then
    echo "ERROR: Failed to compile utilities"
    exit 1
fi

echo "Compiling DAO classes..."
javac -cp build/classes -d build/classes -sourcepath src src/com/campusevent/dao/*.java
if [ $? -ne 0 ]; then
    echo "ERROR: Failed to compile DAO"
    exit 1
fi

echo "Compiling Servlets..."
javac -cp build/classes:$TOMCAT_HOME/lib/servlet-api.jar -d build/classes -sourcepath src src/com/campusevent/servlets/*.java
if [ $? -ne 0 ]; then
    echo "ERROR: Failed to compile servlets"
    exit 1
fi

echo ""
echo "Creating WAR structure..."
cp -r build/classes/* build/CampusEventRegistration/WEB-INF/classes/
cp -r WebContent/css/* build/CampusEventRegistration/css/
cp WebContent/*.jsp build/CampusEventRegistration/
cp WebContent/WEB-INF/web.xml build/CampusEventRegistration/WEB-INF/

echo "Building WAR file..."
cd build/CampusEventRegistration
jar -cvf ../CampusEventRegistration.war *
cd ../..

echo ""
echo "Deployment steps:"
echo "1. Copy build/CampusEventRegistration.war to $TOMCAT_HOME/webapps/"
echo "2. Start Tomcat"
echo "3. Access http://localhost:8080/CampusEventRegistration"
echo ""

cp build/CampusEventRegistration.war $TOMCAT_HOME/webapps/

echo "Build completed successfully!"
