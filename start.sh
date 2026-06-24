#!/bin/bash
echo "🚀 Starting SpeedType Pro..."
cd "$(dirname "$0")/backend"

if [ ! -d "node_modules" ]; then
  echo "📦 Installing backend dependencies..."
  npm install
fi

echo "🌱 Seeding database..."
node utils/seed.js

echo "⚡ Starting server on port ${PORT:-3001}..."
node server.js
