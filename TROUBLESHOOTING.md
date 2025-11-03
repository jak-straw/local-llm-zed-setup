# Troubleshooting Guide for Local LLM Setup

This guide will help you solve common problems when setting up your local LLM with Zed Editor.

## Common Issues

### Ollama Installation Problems

#### Problem: "Command not found" after installing Ollama
- **Solution**: Restart your terminal or command prompt
- If that doesn't work, restart your computer

#### Problem: Installation fails on Linux
- **Solution**: Make sure you have administrator privileges
  ```
  sudo curl https://ollama.ai/install.sh | sh
  ```

#### Problem: Installation fails on Windows
- **Solution**: Make sure you're running as administrator
- Try downloading the installer directly from the website

### Model Download Issues

#### Problem: Model download is too slow
- **Solution**: The model is large (~4GB). Be patient or try during off-peak hours
- Check your internet connection

#### Problem: "Not enough disk space" error
- **Solution**: Free up at least 8GB of disk space
- Choose a smaller model like `codellama:7b-q4` which uses less space

### Ollama Service Issues

#### Problem: "Connection refused" when Zed tries to connect
- **Solution**: Make sure Ollama service is running
  ```
  ollama serve
  ```

#### Problem: High CPU/Memory usage
- **Solution**: This is normal during startup. If it persists:
  - Try a smaller model (like `codellama:7b-q4`)
  - Close other applications to free up memory

### Zed Configuration Issues

#### Problem: AI Assistant doesn't respond
- **Solution**: Check your Zed configuration:
  1. Make sure the API URL is correct: `http://localhost:11434`
  2. Verify the model name matches exactly what you downloaded
  3. Make sure Ollama is running

#### Problem: Can't find AI Assistant in Zed
- **Solution**: Make sure you installed the AI Assistant extension
  1. Go to Settings > Extensions
  2. Search for "AI Assistant"
  3. Click Install

## System Requirements

If you're experiencing slowness or crashes, check your system specs:

- **Minimum**: 16GB RAM, 8GB free disk space
- **Recommended**: 32GB RAM, SSD storage

## Advanced Troubleshooting

### Reset Ollama

If all else fails, you can try resetting Ollama:

1. Stop the Ollama service
2. Delete the models:
   - On Linux/Mac: `rm -rf ~/.ollama/models`
   - On Windows: Delete the folder `%USERPROFILE%\.ollama\models`
3. Reinstall Ollama
4. Re-download the model

### Check Logs

For technical users, check the Ollama logs:

- On Linux/Mac: `journalctl -u ollama`
- On Windows: Check the Event Viewer

## Still Having Problems?

If you've tried everything and still have issues:

1. Visit [Ollama GitHub Issues](https://github.com/ollama/ollama/issues)
2. Visit [Zed Documentation](https://zed.dev/docs)
3. Create an issue on this repository with:
   - Your operating system and version
   - Your computer specs (RAM, CPU)
   - Exact error messages
   - Steps you've already tried