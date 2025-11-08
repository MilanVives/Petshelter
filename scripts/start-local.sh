#!/bin/bash

# Local Development Startup Script for Pet Shelter Application
# Educational MERN Stack Project - MAIN BRANCH
# Author: Milan Dima <milan.dima@vives.be>

set -e  # Exit on any error

echo "🐾 Pet Shelter - Basic MERN Stack (main branch)"
echo "==============================================="
echo "Educational project by Milan Dima - Vives University College"
echo ""

# Check if Node.js is available
if ! command -v node &> /dev/null; then
    echo "❌ Node.js is not installed or not in PATH"
    echo "Please install Node.js 18 or higher"
    exit 1
fi

# Check if MongoDB is running
if ! nc -z localhost 27017 2>/dev/null; then
    echo "⚠️  MongoDB is not running on localhost:27017"
    echo "Please start MongoDB or use MongoDB Atlas"
    echo ""
    echo "To start MongoDB locally:"
    echo "• macOS: brew services start mongodb/brew/mongodb-community"
    echo "• Ubuntu: sudo systemctl start mongod"
    echo "• Windows: net start MongoDB"
    echo ""
    read -p "Continue anyway? (y/N): " -n 1 -r
    echo
    if [[ ! $REPLY =~ ^[Yy]$ ]]; then
        exit 1
    fi
fi

echo "🚀 Starting Backend Server..."
cd backend

# Install dependencies if not present
if [ ! -d "node_modules" ]; then
    echo "Installing backend dependencies..."
    npm install
fi

# Start backend
npm run dev &
BACKEND_PID=$!

# Wait for backend to start
echo "Waiting for backend to start..."
sleep 5

echo "🎨 Starting Frontend Server..."
cd ../frontend

# Install dependencies if not present
if [ ! -d "node_modules" ]; then
    echo "Installing frontend dependencies..."
    npm install
fi

# Start frontend
npm start &
FRONTEND_PID=$!

echo ""
echo "✅ MERN Stack Application Started!"
echo ""
echo "🌐 Access URLs:"
echo "==============="
echo "• Frontend: http://localhost:3000"
echo "• Backend API: http://localhost:5500"
echo "• API Health: http://localhost:5500/health"
echo ""
echo "📚 Learning Focus (main branch):"
echo "================================"
echo "• React.js frontend development"
echo "• Node.js/Express.js backend API"
echo "• MongoDB database integration"
echo "• Local development workflow"
echo ""
echo "🚀 Next Steps:"
echo "=============="
echo "• Try adding/editing pets in the UI"
echo "• Explore the API endpoints"
echo "• Check the code structure"
echo "• Ready for containerization? → git checkout dockerized"
echo ""
echo "🛑 To stop: Press Ctrl+C"

# Function to cleanup background processes
cleanup() {
    echo ""
    echo "🛑 Stopping servers..."
    kill $BACKEND_PID 2>/dev/null || true
    kill $FRONTEND_PID 2>/dev/null || true
    echo "✅ Servers stopped"
    exit 0
}

# Set trap to cleanup on exit
trap cleanup SIGINT SIGTERM

# Wait for either process to finish
wait