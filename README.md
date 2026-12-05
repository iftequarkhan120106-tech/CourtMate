# CourtMate - Legal Assistance Platform

A comprehensive legal assistance platform designed for Maharashtra Police FIR filing and legal guidance system. CourtMate provides a simplified interface for users to file FIRs online, get legal help from volunteers, and access a public FAQ system.

## 🚀 Features

### Core Features
- **User Authentication System**
  - Secure login/logout with session management
  - Smart logout with "save credentials" option
  - Quick login for returning users
  - Role-based access control (Admin, Volunteer, User)

- **Maharashtra Police FIR Filing**
  - Complete FIR application form following Maharashtra Police format
  - Auto-save functionality for draft FIRs
  - FIR number generation and tracking
  - Status management (Draft, Submitted, Under Review, Approved, Filed)

- **FAQ System**
  - Public question and answer platform
  - Categorized legal questions
  - Volunteer experts providing answers
  - Public visibility of all Q&A

- **Admin Dashboard**
  - User and volunteer management
  - System settings configuration
  - Activity monitoring and logs
  - Volunteer addition and status management

- **Volunteer System**
  - Admin-managed volunteer accounts
  - Specialization and experience tracking
  - FAQ answer capabilities

### Security Features
- CSRF protection on all forms
- Password strength validation
- Account lockout after failed login attempts
- Secure session management
- Input sanitization and validation
- Activity logging and audit trails

### UI/UX Features
- Responsive design for all devices
- Minimal and consistent interface
- Loading states and progress indicators
- Flash messages and notifications
- Modal dialogs for actions
- Auto-complete and form validation

## 📋 Requirements

### System Requirements
- PHP 7.4 or higher
- MySQL 5.7 or higher / MariaDB 10.3 or higher
- Apache/Nginx web server
- OpenSSL extension for encryption
- PDO MySQL extension

### Recommended
- PHP 8.0+
- MySQL 8.0+ / MariaDB 10.5+
- HTTPS enabled
- PHP OPcache enabled

## 🛠 Installation

### 1. Download and Setup
```bash
# Clone or download the project
git clone <repository-url> courtmate
cd courtmate

# Set proper permissions
chmod 755 .
chmod -R 644 *
chmod -R 755 assets/ api/ pages/ includes/ backend/
```

### 2. Database Setup
```bash
# Create database
mysql -u root -p
CREATE DATABASE courtmate_db CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

# Import database schema
mysql -u root -p courtmate_db < database-schema.sql
```

### 3. Configuration
Edit `backend/config.php` with your database credentials:
```php
define('DB_HOST', 'localhost');
define('DB_USERNAME', 'your_db_username');
define('DB_PASSWORD', 'your_db_password');
define('DB_NAME', 'courtmate_db');
```

### 4. Web Server Configuration

#### Apache (.htaccess)
```apache
RewriteEngine On
RewriteCond %{REQUEST_FILENAME} !-f
RewriteCond %{REQUEST_FILENAME} !-d
RewriteRule ^(.*)$ index.php [QSA,L]

# Security headers
Header always set X-Frame-Options DENY
Header always set X-Content-Type-Options nosniff
Header always set X-XSS-Protection "1; mode=block"
```

#### Nginx
```nginx
location / {
    try_files $uri $uri/ /index.php?$query_string;
}

location ~ \.php$ {
    fastcgi_pass unix:/var/run/php/php8.0-fpm.sock;
    fastcgi_index index.php;
    include fastcgi_params;
    fastcgi_param SCRIPT_FILENAME $document_root$fastcgi_script_name;
}

# Security headers
add_header X-Frame-Options DENY;
add_header X-Content-Type-Options nosniff;
add_header X-XSS-Protection "1; mode=block";
```

## 👥 Default Accounts

The system comes with two pre-configured admin accounts:

### Admin Account 1
- **Email**: admin@courtmate.local
- **Password**: admin123

### Admin Account 2
- **Email**: admin2@courtmate.local
- **Password**: admin123

> ⚠️ **Important**: Change these default passwords immediately after installation!

## 📁 Project Structure

```
courtmate/
├── backend/
│   ├── config.php          # Database configuration
│   └── auth.php            # Authentication functions
├── includes/
│   ├── header.php          # Common header template
│   └── footer.php          # Common footer template
├── pages/
│   ├── login.php           # Login page
│   ├── register.php        # User registration
│   ├── dashboard.php       # User dashboard
│   ├── file-fir.php        # FIR application form
│   ├── faq.php             # FAQ system
│   └── admin-dashboard.php # Admin panel
├── api/
│   ├── logout.php          # Logout API
│   ├── quick-login.php     # Quick login API
│   └── check-remember-me.php # Remember me check
├── assets/
│   ├── css/
│   │   └── style.css       # Main stylesheet
│   └── js/
│       └── main.js         # JavaScript functions
├── database-schema.sql     # Database structure
└── README.md              # This file
```

## 🔑 User Roles and Permissions

### Admin
- Maximum of 2 admin accounts (configurable)
- Add and manage volunteers
- Access admin dashboard
- Configure system settings
- View activity logs
- Manage user accounts

### Volunteer
- Added by admins only
- Answer FAQ questions
- Access volunteer dashboard
- View and respond to user queries
- Cannot self-register

### User (Local Users)
- Self-registration allowed
- File FIR applications
- Ask questions in FAQ
- View public FAQ answers
- Access personal dashboard

## 📋 FIR Application Process

### 1. FIR Form Fields (Maharashtra Police Format)

#### Police Station Details
- Police Station Name
- District (defaults to Maharashtra state)

#### Complainant Details
- Full Name, Father's/Husband's Name
- Age, Gender, Occupation
- Nationality (defaults to Indian)
- Complete Address
- Mobile Number, Email

#### Incident Details
- Date and Time of Occurrence
- Place of Occurrence
- Type of Incident
- Detailed Description
- Property Details (if applicable)
- Estimated Loss

#### Legal Information
- IPC Sections (optional)
- Other Acts (optional)
- Accused Status (Known/Unknown/Suspected)
- Accused Details

#### Additional Information
- Witness Details
- Previous Report Details
- Action Taken by Complainant
- Relief Sought
- Any Other Information

### 2. FIR Status Flow
1. **Draft** - Saved but not submitted
2. **Submitted** - Submitted for review
3. **Under Review** - Being reviewed by authorities
4. **Approved** - Approved for filing
5. **Filed** - Successfully filed with police

## 🔐 Security Implementation

### Authentication Security
- Password complexity requirements
- Session timeout management
- CSRF token validation
- SQL injection protection
- XSS prevention

### Data Protection
- Input sanitization
- Encrypted sensitive data storage
- Secure cookie handling
- Activity logging
- Failed login attempt tracking

## 🎨 UI Guidelines

### Design Principles
- **Minimal**: Clean, uncluttered interface
- **Consistent**: Uniform styling across all pages
- **Accessible**: Works on all devices and screen sizes
- **Government-friendly**: Professional appearance suitable for official use

### Color Scheme
- Primary: Blue (#2563eb)
- Success: Green (#10b981)
- Warning: Orange (#f59e0b)
- Error: Red (#ef4444)
- Text: Gray shades for hierarchy

## 📱 Mobile Responsiveness

The platform is fully responsive and works on:
- Desktop computers
- Tablets
- Mobile phones
- Different screen orientations

## 🔧 Configuration Options

### System Settings (Admin Configurable)
- Site name
- Maximum admin users (default: 2)
- Allow user registration (default: true)
- Require volunteer verification (default: true)
- Maximum login attempts (default: 5)
- Lockout duration (default: 30 minutes)
- Password minimum length (default: 8 characters)
- Session timeout (default: 120 minutes)
- FIR auto-number prefix (default: 'CM')
- FAQ require approval (default: false)
- Enable public FAQ (default: true)

## 🐛 Troubleshooting

### Common Issues

#### Database Connection Error
```
Solution: Check database credentials in backend/config.php
Verify MySQL service is running
Ensure database exists and user has proper permissions
```

#### Session Issues
```
Solution: Check PHP session configuration
Verify session directory permissions
Clear browser cookies
```

#### Permission Denied
```
Solution: Set proper file permissions
chmod 755 for directories
chmod 644 for files
```

#### CSRF Token Errors
```
Solution: Ensure cookies are enabled
Check session configuration
Verify HTTPS setup if using secure cookies
```

## 📊 Database Schema Overview

### Core Tables
- `users` - User accounts and authentication
- `volunteers` - Volunteer profiles and specializations
- `fir_applications` - FIR submissions and data
- `faq_questions` - User-submitted questions
- `faq_answers` - Volunteer responses
- `activity_logs` - System activity tracking
- `admin_actions` - Admin-specific actions
- `system_settings` - Configurable system options
- `saved_credentials` - Remember me functionality
- `password_history` - Password change tracking
- `user_sessions` - Active session management

## 🚦 API Endpoints

### Authentication APIs
- `POST /api/logout.php` - User logout
- `POST /api/quick-login.php` - Quick login with saved credentials
- `GET /api/check-remember-me.php` - Check for saved login

### Future API Extensions
The system is designed to support additional API endpoints for:
- FIR data management
- FAQ operations
- User profile updates
- File uploads
- Search functionality

## 🔄 Backup and Maintenance

### Regular Maintenance
1. **Database Backups**: Daily automated backups recommended
2. **Log Rotation**: Clean activity logs older than 6 months
3. **Session Cleanup**: Remove expired sessions
4. **Password History**: Clean old password records
5. **Security Updates**: Keep PHP and MySQL updated

### Backup Script Example
```bash
#!/bin/bash
DATE=$(date +%Y%m%d_%H%M%S)
mysqldump -u username -p courtmate_db > backup_$DATE.sql
tar -czf courtmate_backup_$DATE.tar.gz /path/to/courtmate/
```

## 🤝 Contributing

### Code Standards
- Follow PSR-12 coding standards for PHP
- Use consistent indentation (4 spaces)
- Comment complex functions
- Validate all user inputs
- Use prepared statements for database queries

### Security Guidelines
- Never trust user input
- Always use CSRF protection
- Implement proper error handling
- Log security-relevant activities
- Follow OWASP security guidelines

## Support

For technical issues or questions about CourtMate, please refer to the Help section within the application or contact your local police station for FIR-related assistance.

## License

This project is developed for Maharashtra Police legal assistance purposes. All rights reserved.

## 🏗 Version History

### v1.0.0 (Current)
- Initial release
- Complete FIR filing system
- FAQ platform with public Q&A
- Admin and volunteer management
- Mobile-responsive design
- Security implementation

---

**CourtMate** - Simplifying legal assistance for Maharashtra Police and citizens.