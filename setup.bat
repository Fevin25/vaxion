@echo off
echo ========================================
echo    Vaxion Hospital Management System
echo         Quick Setup Script
echo ========================================
echo.

echo [1/7] Creating virtual environment...
python -m venv vaxion_env
if errorlevel 1 (
    echo ERROR: Failed to create virtual environment. Make sure Python is installed.
    pause
    exit /b 1
)

echo [2/7] Activating virtual environment...
call vaxion_env\Scripts\activate.bat

echo [3/7] Installing dependencies...
pip install -r requirements.txt
if errorlevel 1 (
    echo ERROR: Failed to install dependencies.
    pause
    exit /b 1
)

echo [4/7] Setting up database...
python manage.py migrate
if errorlevel 1 (
    echo ERROR: Database migration failed.
    pause
    exit /b 1
)

echo [5/7] Creating sample data...
python manage.py seed_data
python manage.py create_hospital_admin_data --hospital "Apollo Hospital"
python manage.py create_hospital_admin_data --hospital "AIIMS Delhi"
python manage.py create_sample_data
python manage.py make_hospital_superuser

echo [6/7] Setup completed successfully!
echo.
echo ========================================
echo           LOGIN CREDENTIALS
echo ========================================
echo Apollo Hospital Admin:
echo   Username: apollo_hospital_admin
echo   Password: admin123
echo   URL: http://127.0.0.1:8000/adminpanel/
echo.
echo AIIMS Delhi Admin:
echo   Username: aiims_delhi_admin  
echo   Password: admin123
echo   URL: http://127.0.0.1:8000/adminpanel/
echo.
echo Patient Login:
echo   Username: patient1
echo   Password: patient123
echo   URL: http://127.0.0.1:8000/
echo ========================================

echo [7/7] Starting server...
echo.
echo Server will start at: http://127.0.0.1:8000/
echo Press Ctrl+C to stop the server
echo.
python manage.py runserver