@echo off
echo 🚀 Movie Streaming App - Quick Deploy Script

echo.
echo ========================================
echo   DEPLOYMENT OPTIONS
echo ========================================
echo.
echo 1. Deploy to Vercel (Recommended)
echo 2. Build for Docker
echo 3. Build for Static Hosting
echo 4. Test Production Build Locally
echo.

set /p choice="Choose deployment option (1-4): "

if "%choice%"=="1" goto vercel
if "%choice%"=="2" goto docker  
if "%choice%"=="3" goto static
if "%choice%"=="4" goto test
goto end

:vercel
echo.
echo 🚀 Deploying to Vercel...
echo.
call npm install -g vercel
call vercel --prod
echo.
echo ✅ Deploy completed! Check your Vercel dashboard for the URL.
goto end

:docker
echo.
echo 🐳 Building Docker image...
echo.
call docker build -t movie-streaming-app .
echo.
echo ✅ Docker image built! Run with: docker run -p 3000:3000 movie-streaming-app
goto end

:static
echo.
echo 📦 Building static export...
echo.
call npm run build
echo.
echo ✅ Static build completed! Upload the 'out' folder to your hosting.
goto end

:test
echo.
echo 🧪 Testing production build locally...
echo.
call npm run build
call npm start
goto end

:end
echo.
echo Press any key to exit...
pause > nul