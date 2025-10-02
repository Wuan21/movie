#!/bin/bash

# Movie Streaming App - Deploy Script for Linux/Mac

echo "🚀 Movie Streaming App - Quick Deploy Script"
echo ""
echo "========================================"
echo "   DEPLOYMENT OPTIONS"
echo "========================================"
echo ""
echo "1. Deploy to Vercel (Recommended)"
echo "2. Build for Docker"
echo "3. Build for Static Hosting"  
echo "4. Test Production Build Locally"
echo ""

read -p "Choose deployment option (1-4): " choice

case $choice in
  1)
    echo ""
    echo "🚀 Deploying to Vercel..."
    echo ""
    npm install -g vercel
    vercel --prod
    echo ""
    echo "✅ Deploy completed! Check your Vercel dashboard for the URL."
    ;;
  2)
    echo ""
    echo "🐳 Building Docker image..."
    echo ""
    docker build -t movie-streaming-app .
    echo ""
    echo "✅ Docker image built! Run with: docker run -p 3000:3000 movie-streaming-app"
    ;;
  3)
    echo ""
    echo "📦 Building static export..."
    echo ""
    npm run build
    echo ""
    echo "✅ Static build completed! Upload the 'out' folder to your hosting."
    ;;
  4)
    echo ""
    echo "🧪 Testing production build locally..."
    echo ""
    npm run build
    npm start
    ;;
  *)
    echo "Invalid option"
    ;;
esac