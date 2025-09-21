# Vaxion - Hospital Management System

A comprehensive hospital management system with AI-powered appointment booking, vaccination tracking, and certificate generation.

## 🚀 Features

- **Multi-hospital support** with data isolation
- **AI-powered appointment booking** with optimal slot recommendations
- **Professional vaccination certificates** with QR codes
- **Role-based access control** (Patient, Doctor, Reception, Hospital Admin)
- **Real-time dashboards** with analytics
- **Excel export functionality**
- **Password reset functionality** with email verification
- **Mobile-responsive design**

## 📋 Prerequisites

Before running this project, make sure you have:

1. **Python 3.8 or higher** installed
2. **pip** (Python package installer)
3. **Git** (optional, for version control)

## 🛠️ Installation & Setup

### Step 1: Download/Clone the Project

If you received this as a ZIP file:
1. Extract the ZIP file to your desired location
2. Open terminal/command prompt in the extracted folder

If using Git:
```bash
git clone <repository-url>
cd Vaxion
```

### Step 2: Create Virtual Environment (Recommended)

```bash
# Create virtual environment
python -m venv vaxion_env

# Activate virtual environment
# On Windows:
vaxion_env\Scripts\activate

# On macOS/Linux:
source vaxion_env/bin/activate
```

### Step 3: Install Dependencies

```bash
pip install -r requirements.txt
```

### Step 4: Database Setup

```bash
# Create database migrations
python manage.py makemigrations

# Apply migrations
python manage.py migrate
```

### Step 5: Create Sample Data

```bash
# Create basic vaccine data
python manage.py seed_data

# Create hospital admin accounts
python manage.py create_hospital_admin_data --hospital "Apollo Hospital"
python manage.py create_hospital_admin_data --hospital "AIIMS Delhi"

# Create sample patients and appointments
python manage.py create_sample_data

# Fix admin permissions
python manage.py make_hospital_superuser
```

### Step 6: Create Superuser (Optional)

```bash
python manage.py createsuperuser
```

### Step 7: Run the Server

```bash
python manage.py runserver
```

The system will be available at: `http://127.0.0.1:8000/`

## 🔐 Default Login Credentials

### Hospital Admins:
- **Apollo Hospital Admin:**
  - Username: `apollo_hospital_admin`
  - Password: `admin123`
  - URL: `http://127.0.0.1:8000/adminpanel/`

- **AIIMS Delhi Admin:**
  - Username: `aiims_delhi_admin`
  - Password: `admin123`
  - URL: `http://127.0.0.1:8000/adminpanel/`

### Sample Patients:
- Username: `patient1` | Password: `patient123`
- Username: `patient_ravi_kumar` | Password: `patient123`

### Django Admin:
- URL: `http://127.0.0.1:8000/admin/`
- Use hospital admin credentials or your superuser account

## 🏥 System Access Points

| Role | URL | Description |
|------|-----|-------------|
| **Patients** | `http://127.0.0.1:8000/` | Book appointments, view certificates |
| **Hospital Admin** | `http://127.0.0.1:8000/adminpanel/` | Hospital management dashboard |
| **Django Admin** | `http://127.0.0.1:8000/admin/` | Full system administration |
| **Doctors** | `http://127.0.0.1:8000/doctor/` | Doctor dashboard |
| **Reception** | `http://127.0.0.1:8000/reception/` | Reception desk operations |

## 🔧 Configuration

### AI Features (Optional)
To enable AI chatbot features, add your OpenAI API keys to `core/utils.py`:

```python
OPENAI_API_KEYS = [
    "your-openai-api-key-1",
    "your-openai-api-key-2"  # Optional backup key
]
```

### Email Configuration (Optional)
Update `settings.py` for email notifications:

```python
EMAIL_BACKEND = 'django.core.mail.backends.smtp.EmailBackend'
EMAIL_HOST = 'your-smtp-server.com'
EMAIL_PORT = 587
EMAIL_USE_TLS = True
EMAIL_HOST_USER = 'your-email@example.com'
EMAIL_HOST_PASSWORD = 'your-password'
```

## 📱 Usage Guide

### For Hospital Administrators:
1. Login at `/adminpanel/`
2. Add doctors and reception staff
3. Manage vaccine inventory
4. View appointment analytics
5. Export data to Excel

### For Patients:
1. Register/Login at the main page
2. Book appointments with AI recommendations
3. View vaccination history
4. Download certificates

### For Doctors:
1. Login at `/doctor/`
2. View patient queue
3. Update appointment status
4. Generate prescriptions

## 🛠️ Troubleshooting

### Common Issues:

**1. "No module named 'django'"**
```bash
pip install -r requirements.txt
```

**2. "Table doesn't exist" errors**
```bash
python manage.py migrate
```

**3. "Permission denied" in admin**
```bash
python manage.py make_hospital_superuser
```

**4. "No hospitals found"**
```bash
python manage.py create_hospital_admin_data --hospital "Your Hospital Name"
```

**5. Port already in use**
```bash
python manage.py runserver 8001
```

## 📁 Project Structure

```
Vaxion/
├── core/                   # Core models and utilities
├── patientapp/            # Patient interface
├── doctorapp/             # Doctor interface
├── adminapp/              # Hospital admin interface
├── receptionapp/          # Reception interface
├── hospitalapp/           # Hospital management
├── templates/             # HTML templates
├── static/               # CSS, JS, images
├── media/                # Uploaded files
├── manage.py             # Django management script
├── requirements.txt      # Python dependencies
└── README.md            # This file
```

## 🔄 Updating the System

To get updates:
1. Backup your database: `python manage.py dumpdata > backup.json`
2. Update code files
3. Run migrations: `python manage.py migrate`
4. Restart server: `python manage.py runserver`

## 📞 Support

If you encounter any issues:
1. Check the troubleshooting section above
2. Ensure all dependencies are installed
3. Verify Python version (3.8+)
4. Check if the virtual environment is activated

## 🎯 Quick Start Commands

```bash
# Complete setup in one go:
python -m venv vaxion_env
vaxion_env\Scripts\activate  # Windows
pip install -r requirements.txt
python manage.py migrate
python manage.py seed_data
python manage.py create_hospital_admin_data --hospital "Apollo Hospital"
python manage.py make_hospital_superuser
python manage.py runserver
```

Then visit: `http://127.0.0.1:8000/adminpanel/`
Login: `apollo_hospital_admin` / `admin123`

---

**Developed with ❤️ for modern healthcare management**