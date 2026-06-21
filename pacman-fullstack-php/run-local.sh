#!/bin/bash

# PHP Backend Server
cd backend
php -S localhost:8000 &
PHP_PID=$!
echo "PHP backend running on http://localhost:8000 (PID: $PHP_PID)"

# Frontend Development Server
cd ../frontend
npm install
npm start

# Cleanup
kill $PHP_PID
