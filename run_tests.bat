@echo off
REM Create report directory and execute the suite with outputs stored inside
if not exist "Reports" mkdir "Reports"
robot --outputdir Reports Resources\Fill-Form.Robot
