# Troubleshooting Guide

## Common Issues and Solutions

### 1. Python Not Found
**Error:** `'python' is not recognized as an internal or external command`

**Solution:**
- Install Python from https://python.org/downloads/
- Make sure to check "Add Python to PATH" during installation
- Restart command prompt after installation

### 2. Virtual Environment Issues
**Error:** `No module named venv`

**Solution:**
```bash
# Try with python3 instead
python3 -m venv vaxion_env

# Or install virtualenv
pip install virtualenv
virtualenv vaxion_env
```

### 3. Permission Errors
**Error:** `Permission denied` or `Access denied`

**Solution:**
- Run command prompt as Administrator (Windows)
- Use `sudo` on macOS/Linux
- Check if antivirus is blocking the installation

### 4. Database Errors
**Error:** `no such table` or `relation does not exist`

**Solution:**
```bash
# Delete existing database and recreate
rm db.sqlite3  # On Windows: del db.sqlite3
python manage.py migrate
python manage.py seed_data
```

### 5. Port Already in Use
**Error:** `That port is already in use`

**Solution:**
```bash
# Use a different port
python manage.py runserver 8001

# Or find and kill the process using port 8000
# Windows:
netstat -ano | findstr :8000
taskkill /PID <process_id> /F

# macOS/Linux:
lsof -ti:8000 | xargs kill -9
```

### 6. Module Import Errors
**Error:** `ModuleNotFoundError: No module named 'django'`

**Solution:**
```bash
# Make sure virtual environment is activated
# Windows:
vaxion_env\Scripts\activate

# macOS/Linux:
source vaxion_env/bin/activate

# Then reinstall requirements
pip install -r requirements.txt
```

### 7. Static Files Not Loading
**Error:** CSS/JS files not loading properly

**Solution:**
```bash
python manage.py collectstatic
```

### 8. Admin Access Issues
**Error:** `403 Forbidden` in admin panel

**Solution:**
```bash
python manage.py make_hospital_superuser
# Or create a new superuser
python manage.py createsuperuser
```

## System Requirements Check

### Minimum Requirements:
- Python 3.8 or higher
- 2GB RAM
- 1GB free disk space
- Internet connection (for initial setup)

### Check Your Python Version:
```bash
python --version
# Should show Python 3.8.x or higher
```

### Check Pip Installation:
```bash
pip --version
# Should show pip version
```

## Manual Installation Steps

If the setup scripts don't work, follow these manual steps:

### Step 1: Install Python
1. Download Python from https://python.org/downloads/
2. Install with "Add to PATH" option checked
3. Restart your computer

### Step 2: Create Project Directory
```bash
# Navigate to where you want the project
cd Desktop
# Extract the Vaxion folder here
```

### Step 3: Set Up Virtual Environment
```bash
cd Vaxion
python -m venv vaxion_env

# Activate it
# Windows:
vaxion_env\Scripts\activate
# macOS/Linux:
source vaxion_env/bin/activate
```

### Step 4: Install Dependencies
```bash
pip install Django==5.1
pip install Pillow==10.4.0
pip install reportlab==4.2.2
pip install qrcode==7.4.2
pip install openai==1.51.2
pip install openpyxl==3.1.5
pip install python-decouple==3.8
pip install requests==2.32.3
```

### Step 5: Set Up Database
```bash
python manage.py makemigrations
python manage.py migrate
```

### Step 6: Create Data
```bash
python manage.py seed_data
python manage.py create_hospital_admin_data --hospital "Apollo Hospital"
python manage.py make_hospital_superuser
```

### Step 7: Run Server
```bash
python manage.py runserver
```

## Getting Help

If you're still having issues:

1. **Check the error message carefully** - it usually tells you what's wrong
2. **Make sure virtual environment is activated** - you should see `(vaxion_env)` in your command prompt
3. **Try running commands one by one** instead of using the setup script
4. **Check your Python version** - must be 3.8 or higher
5. **Restart your computer** after installing Python

## Contact Information

If none of these solutions work, please provide:
1. Your operating system (Windows 10/11, macOS, Linux)
2. Python version (`python --version`)
3. The exact error message you're seeing
4. What step you were on when the error occurred