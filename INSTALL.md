# CourtMate Installation Script

## Quick Installation Guide

Follow these steps to set up your CourtMate legal assistance platform:

### 1. Prerequisites Check
Before starting, ensure you have:
- ✅ PHP 7.4+ installed
- ✅ MySQL 5.7+ or MariaDB 10.3+ installed  
- ✅ Web server (Apache/Nginx) running
- ✅ PHP extensions: PDO, PDO_MySQL, OpenSSL, mbstring

### 2. Database Setup

#### Option A: Command Line
```bash
# Login to MySQL
mysql -u root -p

# Create database
CREATE DATABASE courtmate_db CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

# Create user (optional, for security)
CREATE USER 'courtmate_user'@'localhost' IDENTIFIED BY 'your_secure_password';
GRANT ALL PRIVILEGES ON courtmate_db.* TO 'courtmate_user'@'localhost';
FLUSH PRIVILEGES;
exit;

# Import database schema
mysql -u root -p courtmate_db < database-schema.sql
```

#### Option B: phpMyAdmin
1. Open phpMyAdmin in your browser
2. Click "New" to create a database
3. Database name: `courtmate_db`
4. Collation: `utf8mb4_unicode_ci`
5. Go to "Import" tab
6. Choose file: `database-schema.sql`
7. Click "Go" to import

### 3. Configuration Setup

Edit `backend/config.php` with your database details:

```php
// Database configuration
define('DB_HOST', 'localhost');
define('DB_USERNAME', 'courtmate_user'); // or 'root'
define('DB_PASSWORD', 'your_secure_password');
define('DB_NAME', 'courtmate_db');

// Update site URL if needed
define('SITE_URL', 'http://localhost/courtmate');
```

### 4. File Permissions (Linux/Mac)

```bash
# Navigate to project directory
cd /path/to/courtmate

# Set directory permissions
find . -type d -exec chmod 755 {} \;

# Set file permissions  
find . -type f -exec chmod 644 {} \;

# Make specific directories writable (if needed for logs/uploads)
chmod -R 755 temp/ logs/ uploads/
```

### 5. Web Server Configuration

#### Apache (.htaccess)
Create/update `.htaccess` in your project root:

```apache
RewriteEngine On

# Redirect to index.php if file/directory doesn't exist
RewriteCond %{REQUEST_FILENAME} !-f
RewriteCond %{REQUEST_FILENAME} !-d
RewriteRule ^(.*)$ index.php [QSA,L]

# Security headers
<IfModule mod_headers.c>
    Header always set X-Frame-Options DENY
    Header always set X-Content-Type-Options nosniff
    Header always set X-XSS-Protection "1; mode=block"
    Header always set Referrer-Policy "strict-origin-when-cross-origin"
</IfModule>

# Protect sensitive files
<Files ~ "^(config\.php|\.env)$">
    Order allow,deny
    Deny from all
</Files>
```

#### Nginx
Add to your server block:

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

# Block access to sensitive files
location ~* ^/(backend|includes)/.*\.php$ {
    deny all;
}
```

### 6. Test Installation

1. **Access the application**:
   - Open your browser
   - Navigate to: `http://localhost/courtmate` (or your domain)
   - You should be redirected to the login page

2. **Test admin login**:
   - Email: `admin@courtmate.local`
   - Password: `admin123`
   - You should access the admin dashboard

3. **Test user registration**:
   - Click "Create Account" on login page
   - Fill in the registration form
   - Verify you can register and login

### 7. Security Checklist

After installation, complete these security steps:

- [ ] **Change default admin passwords**
  - Login as admin
  - Go to profile/settings
  - Update passwords to strong, unique values

- [ ] **Update system settings**
  - Access admin dashboard
  - Review all system settings
  - Adjust according to your requirements

- [ ] **Enable HTTPS (Production)**
  - Obtain SSL certificate
  - Configure web server for HTTPS
  - Update `SITE_URL` in config.php

- [ ] **Set up regular backups**
  - Database backups
  - File system backups
  - Test restore procedures

### 8. Optional Enhancements

#### Email Configuration (for notifications)
If you want to enable email notifications:

1. Configure SMTP settings in `backend/config.php`
2. Set up email templates
3. Test email delivery

#### Performance Optimization
- Enable PHP OPcache
- Configure MySQL query cache
- Set up caching (Redis/Memcached)
- Optimize images and assets

### 9. Troubleshooting

#### Common Issues & Solutions

**Database Connection Failed**
```
Error: Database connection failed
Solution: Check credentials in backend/config.php
         Verify MySQL service is running
         Test connection manually
```

**Permission Denied Errors**  
```
Error: Permission denied
Solution: Check file permissions
         Ensure web server can read files
         Set proper ownership (www-data:www-data)
```

**Session Issues**
```
Error: Session problems
Solution: Check PHP session configuration
         Verify session directory permissions
         Clear browser cookies
```

**CSRF Token Errors**
```
Error: Invalid CSRF token  
Solution: Enable cookies in browser
         Check session configuration
         Verify form includes token field
```

### 10. Post-Installation

Once everything is working:

1. **Create your first volunteer**:
   - Login as admin
   - Go to Admin Dashboard > Volunteers
   - Add volunteer accounts

2. **Customize system settings**:
   - Site name and branding
   - Security settings
   - Feature toggles

3. **Test core features**:
   - User registration
   - FIR filing process
   - FAQ system
   - Admin functions

4. **Train users**:
   - Create user documentation
   - Provide training sessions
   - Set up support processes

### 11. Maintenance

Set up regular maintenance tasks:

- **Weekly**: Check error logs, review activity logs
- **Monthly**: Database optimization, backup verification  
- **Quarterly**: Security updates, performance review
- **Annually**: Full system audit, password rotation

---

## 🎉 Installation Complete!

Your CourtMate legal assistance platform is now ready to use!

**Default Admin Credentials:**
- Email: admin@courtmate.local
- Password: admin123

**⚠️ Important:** Change these credentials immediately after first login!

For support or questions, refer to the full README.md documentation.

---

**Quick Start Commands Summary:**

```bash
# 1. Create database
mysql -u root -p -e "CREATE DATABASE courtmate_db CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;"

# 2. Import schema
mysql -u root -p courtmate_db < database-schema.sql  

# 3. Set permissions
chmod -R 755 /path/to/courtmate

# 4. Configure database in backend/config.php

# 5. Access: http://localhost/courtmate
```

**Need Help?** Check the troubleshooting section or review the complete documentation in README.md.