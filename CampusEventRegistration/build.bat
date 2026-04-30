@echo off
REM Batch script to compile CampusEventRegistration project
REM Set these paths according to your installation

REM Set Tomcat Home
set TOMCAT_HOME=C:\Apache\apache-tomcat-9.0.x

REM Create directories
if not exist build mkdir build
if not exist build\classes mkdir build\classes

echo Compiling Models...
javac -d build\classes -sourcepath src src\com\campusevent\models\*.java
if errorlevel 1 goto :error

echo Compiling Utilities...
javac -cp build\classes -d build\classes -sourcepath src src\com\campusevent\util\*.java
if errorlevel 1 goto :error

echo Compiling DAO classes...
javac -cp build\classes -d build\classes -sourcepath src src\com\campusevent\dao\*.java
if errorlevel 1 goto :error

echo Compiling Servlets...
javac -cp build\classes;"%TOMCAT_HOME%\lib\servlet-api.jar" -d build\classes -sourcepath src src\com\campusevent\servlets\*.java
if errorlevel 1 goto :error

echo.
echo Creating WAR structure...
if not exist build\CampusEventRegistration\WEB-INF mkdir build\CampusEventRegistration\WEB-INF
if not exist build\CampusEventRegistration\WEB-INF\classes mkdir build\CampusEventRegistration\WEB-INF\classes
if not exist build\CampusEventRegistration\css mkdir build\CampusEventRegistration\css

echo Copying compiled classes...
xcopy build\classes build\CampusEventRegistration\WEB-INF\classes\ /E /I /Y

echo Copying web files...
xcopy WebContent\css build\CampusEventRegistration\css\ /E /I /Y
xcopy WebContent\*.jsp build\CampusEventRegistration\ /Y
copy WebContent\WEB-INF\web.xml build\CampusEventRegistration\WEB-INF\ /Y

echo.
echo Building WAR file...
cd build\CampusEventRegistration
jar -cvf ..\CampusEventRegistration.war *
cd ..\..

echo.
echo Deployment steps:
echo 1. Copy build\CampusEventRegistration.war to %TOMCAT_HOME%\webapps\
echo 2. Start Tomcat
echo 3. Access http://localhost:8080/CampusEventRegistration
echo.

copy build\CampusEventRegistration.war "%TOMCAT_HOME%\webapps\" /Y

echo Build completed successfully!
goto :end

:error
echo.
echo ERROR: Compilation failed!
echo Check the error messages above
pause

:end
