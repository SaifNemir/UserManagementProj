@echo off
title Upload LaverUserSystem to GitHub
color 0A
echo.
echo ================================================
echo  LaverUserSystem GitHub Upload Assistant
echo ================================================
echo.
echo This will help you upload your Laravel project to GitHub
echo Make sure you have:
echo - GitHub account created
echo - Git installed on your system
echo - GitHub CLI (optional but recommended)
echo.
echo Current project: LaverUserSystem
echo Location: %~dp0
echo.
pause

echo.
echo [Step 1/8] Checking Git installation...
git --version >nul 2>&1
if errorlevel 1 (
    echo ❌ Git not found! Please install Git first:
    echo    https://git-scm.com/download/windows
    echo.
    pause
    exit /b 1
) else (
    echo ✅ Git is installed
    git --version
)

echo.
echo [Step 2/8] Initializing Git repository...
if not exist ".git" (
    git init
    echo ✅ Git repository initialized
) else (
    echo ✅ Git repository already exists
)

echo.
echo [Step 3/8] Creating/updating .gitignore...
if not exist ".gitignore" (
    echo # Laravel Gitignore > .gitignore
    echo /node_modules >> .gitignore
    echo /public/build >> .gitignore
    echo /public/hot >> .gitignore
    echo /public/storage >> .gitignore
    echo /storage/*.key >> .gitignore
    echo /vendor >> .gitignore
    echo .env >> .gitignore
    echo .env.backup >> .gitignore
    echo .env.production >> .gitignore
    echo .phpunit.result.cache >> .gitignore
    echo Homestead.json >> .gitignore
    echo Homestead.yaml >> .gitignore
    echo auth.json >> .gitignore
    echo npm-debug.log >> .gitignore
    echo yarn-error.log >> .gitignore
    echo /.fleet >> .gitignore
    echo /.idea >> .gitignore
    echo /.vscode >> .gitignore
    echo # Windows >> .gitignore
    echo Thumbs.db >> .gitignore
    echo ehthumbs.db >> .gitignore
    echo Desktop.ini >> .gitignore
    echo ✅ .gitignore created
) else (
    echo ✅ .gitignore already exists
)

echo.
echo [Step 4/8] Creating README for GitHub...
if not exist "README_GITHUB.md" (
    echo # 🚀 LaverUserSystem - Laravel User Management System > README_GITHUB.md
    echo. >> README_GITHUB.md
    echo ![Laravel](https://img.shields.io/badge/Laravel-11.0+-FF2D20?style=for-the-badge^&logo=laravel^&logoColor=white) >> README_GITHUB.md
    echo ![PHP](https://img.shields.io/badge/PHP-8.2+-777BB4?style=for-the-badge^&logo=php^&logoColor=white) >> README_GITHUB.md
    echo ![Bootstrap](https://img.shields.io/badge/Bootstrap-5.3+-7952B3?style=for-the-badge^&logo=bootstrap^&logoColor=white) >> README_GITHUB.md
    echo. >> README_GITHUB.md
    echo ## 📋 Description >> README_GITHUB.md
    echo. >> README_GITHUB.md
    echo A **professional user management system** built with Laravel 11, featuring: >> README_GITHUB.md
    echo. >> README_GITHUB.md
    echo - ✅ Complete CRUD operations >> README_GITHUB.md
    echo - ✅ Bootstrap 5 responsive design >> README_GITHUB.md
    echo - ✅ Security best practices (CSRF, password hashing) >> README_GITHUB.md
    echo - ✅ Input validation and sanitization >> README_GITHUB.md
    echo - ✅ Pagination and user roles >> README_GITHUB.md
    echo - ✅ Automated setup scripts >> README_GITHUB.md
    echo. >> README_GITHUB.md
    echo ## 🚀 Quick Start >> README_GITHUB.md
    echo. >> README_GITHUB.md
    echo ```bash >> README_GITHUB.md
    echo # Clone the repository >> README_GITHUB.md
    echo git clone https://github.com/YOUR_USERNAME/LaverUserSystem.git >> README_GITHUB.md
    echo cd LaverUserSystem >> README_GITHUB.md
    echo. >> README_GITHUB.md
    echo # Install dependencies >> README_GITHUB.md
    echo composer install >> README_GITHUB.md
    echo. >> README_GITHUB.md
    echo # Setup environment >> README_GITHUB.md
    echo copy .env.example .env >> README_GITHUB.md
    echo php artisan key:generate >> README_GITHUB.md
    echo. >> README_GITHUB.md
    echo # Database setup >> README_GITHUB.md
    echo php artisan migrate >> README_GITHUB.md
    echo php artisan db:seed >> README_GITHUB.md
    echo. >> README_GITHUB.md
    echo # Start server >> README_GITHUB.md
    echo php artisan serve >> README_GITHUB.md
    echo ``` >> README_GITHUB.md
    echo. >> README_GITHUB.md
    echo ## 📱 Features >> README_GITHUB.md
    echo. >> README_GITHUB.md
    echo ### Core Functionality >> README_GITHUB.md
    echo - **User Management**: Create, read, update, delete users >> README_GITHUB.md
    echo - **Role System**: Admin and user roles >> README_GITHUB.md
    echo - **Status Control**: Active/inactive user management >> README_GITHUB.md
    echo - **Responsive Design**: Mobile-first Bootstrap 5 UI >> README_GITHUB.md
    echo. >> README_GITHUB.md
    echo ### Security Features >> README_GITHUB.md
    echo - **CSRF Protection**: Cross-site request forgery prevention >> README_GITHUB.md
    echo - **Password Hashing**: Bcrypt password encryption >> README_GITHUB.md
    echo - **Input Validation**: Server-side data validation >> README_GITHUB.md
    echo - **Mass Assignment Protection**: Secure model attributes >> README_GITHUB.md
    echo. >> README_GITHUB.md
    echo ## 🛠️ Requirements >> README_GITHUB.md
    echo. >> README_GITHUB.md
    echo - PHP 8.2+ >> README_GITHUB.md
    echo - Composer >> README_GITHUB.md
    echo - MySQL 8.0+ or MariaDB 10.3+ >> README_GITHUB.md
    echo - Web server (Apache/Nginx) >> README_GITHUB.md
    echo. >> README_GITHUB.md
    echo ## 📸 Screenshots >> README_GITHUB.md
    echo. >> README_GITHUB.md
    echo *Coming soon - add your screenshots here* >> README_GITHUB.md
    echo. >> README_GITHUB.md
    echo ## 🤝 Contributing >> README_GITHUB.md
    echo. >> README_GITHUB.md
    echo 1. Fork the project >> README_GITHUB.md
    echo 2. Create your feature branch (`git checkout -b feature/AmazingFeature`) >> README_GITHUB.md
    echo 3. Commit your changes (`git commit -m 'Add some AmazingFeature'`) >> README_GITHUB.md
    echo 4. Push to the branch (`git push origin feature/AmazingFeature`) >> README_GITHUB.md
    echo 5. Open a Pull Request >> README_GITHUB.md
    echo. >> README_GITHUB.md
    echo ## 📄 License >> README_GITHUB.md
    echo. >> README_GITHUB.md
    echo This project is open source and available under the [MIT License](LICENSE). >> README_GITHUB.md
    echo. >> README_GITHUB.md
    echo ## 👨‍💻 Author >> README_GITHUB.md
    echo. >> README_GITHUB.md
    echo Created with ❤️ using Laravel 11 and modern web development practices. >> README_GITHUB.md
    echo ✅ GitHub README created
) else (
    echo ✅ GitHub README already exists
)

echo.
echo [Step 5/8] Adding files to Git...
git add .
echo ✅ Files added to staging area

echo.
echo [Step 6/8] Creating initial commit...
git commit -m "Initial commit: Laravel 11 User Management System

✨ Features:
- Complete CRUD operations for user management
- Bootstrap 5 responsive design  
- Security: CSRF, password hashing, input validation
- Role-based user management (admin/user)
- Active/inactive status management
- Pagination for large datasets
- Automated setup scripts (BAT files)
- Comprehensive documentation (English + Arabic)

🛠️ Tech Stack:
- Laravel 11.0+
- PHP 8.2+
- MySQL 8.0+
- Bootstrap 5.3
- Blade templating

📋 Project Structure:
- MVC architecture
- RESTful routing
- Eloquent ORM
- Database migrations and seeders
- Form validation
- Flash messaging

🔒 Security:
- CSRF protection
- Password hashing with bcrypt
- Mass assignment protection
- SQL injection prevention
- XSS protection via Blade escaping

📚 Documentation:
- Complete technical documentation
- Setup and installation guides
- Arabic language support
- Code comments and structure

Ready for development and production deployment!"

if errorlevel 1 (
    echo ⚠️ Commit failed - please check for issues
) else (
    echo ✅ Initial commit created successfully
)

echo.
echo [Step 7/8] GitHub Repository Setup Instructions
echo.
echo ================================================
echo  MANUAL STEPS REQUIRED
echo ================================================
echo.
echo 1. Go to GitHub: https://github.com
echo 2. Sign in to your account
echo 3. Click "+" → "New repository"
echo 4. Repository name: LaverUserSystem
echo 5. Description: Laravel 11 User Management System with Bootstrap 5
echo 6. Make it Public (recommended for portfolio)
echo 7. DON'T initialize with README (we already have one)
echo 8. Click "Create repository"
echo.
echo After creating the repository, GitHub will show you commands like:
echo.
echo git remote add origin https://github.com/YOUR_USERNAME/LaverUserSystem.git
echo git branch -M main
echo git push -u origin main
echo.

echo [Step 8/8] Preparing final upload commands...
echo.
echo Copy and paste these commands after creating your GitHub repository:
echo.
echo ================================================
echo  COMMANDS TO RUN AFTER GITHUB REPO CREATION
echo ================================================
echo.
echo # Replace YOUR_USERNAME with your actual GitHub username
echo git remote add origin https://github.com/YOUR_USERNAME/LaverUserSystem.git
echo git branch -M main  
echo git push -u origin main
echo.
echo ================================================
echo.

echo.
echo ✅ Git repository prepared successfully!
echo.
echo FILES READY FOR UPLOAD:
dir /b | findstr /V ".git"
echo.
echo NEXT STEPS:
echo 1. Create repository on GitHub.com
echo 2. Copy the git remote add command from GitHub
echo 3. Run it in this terminal
echo 4. Run: git push -u origin main
echo.
echo Your Laravel project will then be live on GitHub! 🎉
echo.
pause