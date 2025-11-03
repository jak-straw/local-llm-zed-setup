@echo off
echo ==== Local LLM Setup for Zed Editor ====
echo This script will:
echo 1. Check if Ollama is installed
echo 2. Download a language model (CodeLlama 7B)
echo 3. Start the Ollama service
echo.

:: Check if Ollama is installed
where ollama >nul 2>&1
if %ERRORLEVEL% == 0 (
    echo ✓ Ollama is already installed!
) else (
    echo ❌ Ollama is not installed.
    echo Please download and install Ollama from:
    echo https://ollama.ai/
    echo.
    echo After installing Ollama, run this script again.
    pause
    exit /b 1
)

:: Make sure Ollama service is running
echo Starting Ollama service...
start /b ollama serve
timeout /t 3 >nul
echo ✓ Ollama service started!

:: Download the language model
echo.
echo Downloading CodeLlama 7B model (this may take several minutes)...
echo Size: ~4GB
ollama pull codellama:7b

:: Check if model was downloaded successfully
ollama list | find "codellama:7b" >nul
if %ERRORLEVEL% == 0 (
    echo ✓ Language model downloaded successfully!
) else (
    echo ❌ Language model download failed. Please try manually:
    echo ollama pull codellama:7b
    pause
    exit /b 1
)

echo.
echo ==== Setup Complete! ====
echo Now you need to:
echo 1. Install Zed Editor from https://zed.dev/
echo 2. Configure Zed to use your local LLM (follow the instructions in the README)
echo.
echo To use your local LLM anytime, make sure the Ollama service is running:
echo ollama serve
pause
