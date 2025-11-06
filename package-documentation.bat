@echo off
title Package Documentation for Email
color 0B
echo.
echo ============================================
echo  LaverUserSystem Documentation Packager
echo ============================================
echo.
echo This will create a Documentation folder with all
echo project documentation files ready for email.
echo.
pause

echo.
echo [1/4] Creating Documentation folder...
if not exist "Documentation" mkdir "Documentation"
echo ✓ Documentation folder created

echo.
echo [2/4] Copying main documentation files...
copy "Project_Detailed_Explanation.md" "Documentation\" >nul 2>&1
if exist "Documentation\Project_Detailed_Explanation.md" (
    echo ✓ Detailed explanation copied
) else (
    echo ⚠ Could not copy detailed explanation
)

copy "ملخص-سريع.md" "Documentation\" >nul 2>&1
if exist "Documentation\ملخص-سريع.md" (
    echo ✓ Arabic summary copied
) else (
    echo ⚠ Could not copy Arabic summary
)

copy "README.md" "Documentation\" >nul 2>&1
if exist "Documentation\README.md" (
    echo ✓ README copied
) else (
    echo ⚠ Could not copy README
)

echo.
echo [3/4] Creating email template...
echo Subject: LaverUserSystem - Complete Laravel Project Documentation > "Documentation\Email_Template.txt"
echo. >> "Documentation\Email_Template.txt"
echo Dear Saif, >> "Documentation\Email_Template.txt"
echo. >> "Documentation\Email_Template.txt"
echo Please find attached the complete documentation for LaverUserSystem: >> "Documentation\Email_Template.txt"
echo. >> "Documentation\Email_Template.txt"
echo • Project_Detailed_Explanation.md - Complete technical documentation (60+ pages) >> "Documentation\Email_Template.txt"
echo • ملخص-سريع.md - Arabic quick summary >> "Documentation\Email_Template.txt"
echo • README.md - Setup and installation guide >> "Documentation\Email_Template.txt"
echo. >> "Documentation\Email_Template.txt"
echo This Laravel 11 project includes: >> "Documentation\Email_Template.txt"
echo ✓ Complete CRUD user management system >> "Documentation\Email_Template.txt"
echo ✓ Bootstrap 5 responsive design >> "Documentation\Email_Template.txt"
echo ✓ Security best practices >> "Documentation\Email_Template.txt"
echo ✓ Automated setup tools >> "Documentation\Email_Template.txt"
echo ✓ Production-ready code structure >> "Documentation\Email_Template.txt"
echo. >> "Documentation\Email_Template.txt"
echo Best regards >> "Documentation\Email_Template.txt"
echo ✓ Email template created

echo.
echo [4/4] Opening Documentation folder...
explorer "Documentation"

echo.
echo ============================================
echo  Documentation Package Ready!
echo ============================================
echo.
echo Files prepared for email to saif.rashid1974@gmail.com:
echo.
dir /b "Documentation"
echo.
echo Instructions:
echo 1. Open your email client
echo 2. Create new email to: saif.rashid1974@gmail.com
echo 3. Use the subject and content from Email_Template.txt
echo 4. Attach all files from the Documentation folder
echo 5. Send!
echo.
echo Press any key to close...
pause >nul