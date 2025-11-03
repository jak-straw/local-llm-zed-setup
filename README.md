# Setup Local LLM for Zed Editor

This guide will help you set up a local large language model (LLM) to use with Zed Editor. This means you can have AI assistance without sending your data to the internet!

![Local LLM with Zed](images/local-llm-zed.png)

## What You'll Need

- A computer with at least 16GB RAM (32GB recommended)
- About 8GB of free disk space
- Windows, Mac, or Linux operating system

## Step-by-Step Guide

### 1. Install Ollama

Ollama is a tool that helps you run language models on your computer.

#### For Mac:
- Download Ollama from [https://ollama.ai/](https://ollama.ai/)
- Open the downloaded file and follow installation steps

#### For Windows:
- Download Ollama from [https://ollama.ai/](https://ollama.ai/)
- Open the downloaded file and follow installation steps

#### For Linux:
Run this command in your terminal:
```
curl https://ollama.ai/install.sh | sh
```

### 2. Download a Language Model

After installing Ollama, you need to download a language model:

1. Open your terminal (Command Prompt on Windows)
2. Type one of these commands and press Enter:
   ```
   ollama pull mistral:7b
   ```
   OR (alternative option):
   ```
   ollama pull codellama:7b
   ```
3. Wait for the download to finish (this might take a few minutes)

### 3. Setup Zed Editor

1. Download and install Zed Editor from [https://zed.dev/](https://zed.dev/)
2. Open Zed Editor
3. Go to Settings (press `Cmd+,` on Mac or `Ctrl+,` on Windows/Linux)
4. Click on "Extensions" in the left sidebar
5. Find "AI Assistant" and click "Install"

### 4. Connect Zed to Your Local LLM

1. In Zed's settings, find "AI Assistant" under Extensions
2. Click "Configure"
3. Add these settings:
   ```
   {
     "provider": "ollama",
     "model": "mistral:7b",
     "api_url": "http://localhost:11434"
   }
   ```
   (Note: If you downloaded codellama:7b instead, use "model": "codellama:7b")
4. Click "Save"

### 5. Try It Out!

1. Open a file in Zed
2. Press `Cmd+Shift+L` (Mac) or `Ctrl+Shift+L` (Windows/Linux)
3. Type your question and press Enter
4. Wait for the AI to respond

## Troubleshooting

### If Ollama isn't working:
- Make sure Ollama is running (check if it appears in your system tray/menu bar)
- Restart your computer if needed

### If Zed can't connect to Ollama:
- Check if Ollama is running
- Make sure the settings have the correct URL (http://localhost:11434)
- Verify that the model name in settings exactly matches what you downloaded

### If you encounter compatibility issues:
- Try switching to a different model (mistral:7b is generally more compatible than codellama:7b)
- Try a quantized version of the model (like mistral:7b-q4) for better performance

## Need More Help?

If you're having problems, please:
1. Check the [Ollama documentation](https://ollama.ai/help)
2. Check the [Zed documentation](https://zed.dev/docs)
3. Open an issue on this GitHub page

---

Happy coding with your local AI assistant!