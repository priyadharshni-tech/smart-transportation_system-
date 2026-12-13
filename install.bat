@echo off
echo ============================================
echo   RouteX - Installation Script
echo ============================================
echo.
echo [1/3] Installing server dependencies...
cd server
call npm install
echo.
echo [2/3] Installing client dependencies...
cd ../client
call npm install
echo.
echo [3/3] Seeding database...
cd ../server
call npm run seed
echo.
echo ============================================
echo   Installation Complete!
echo ============================================
echo.
echo To START the application:
echo   Terminal 1: cd server ^&^& npm run dev
echo   Terminal 2: cd client ^&^& npm run dev
echo.
echo Then open: http://localhost:5173
echo Admin:     http://localhost:5173/admin
echo           (username: admin / password: admin123)
echo.
pause
