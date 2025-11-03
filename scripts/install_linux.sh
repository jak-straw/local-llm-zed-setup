#!/bin/bash

# Local LLM Setup Script for Linux
# This script helps set up Ollama with a language model for Zed Editor

echo "==== Local LLM Setup for Zed Editor ===="
echo "This script will:"
echo "1. Install Ollama (if not installed)"
echo "2. Download a language model (CodeLlama 7B)"
echo "3. Start the Ollama service"
echo ""

# Check if Ollama is already installed
if command -v ollama &> /dev/null; then
    echo "✓ Ollama is already installed!"
else
    echo "Installing Ollama..."
    curl https://ollama.ai/install.sh | sh

    # Check if installation was successful
    if command -v ollama &> /dev/null; then
        echo "✓ Ollama installed successfully!"
    else
        echo "❌ Ollama installation failed. Please try manual installation:"
        echo "curl https://ollama.ai/install.sh | sh"
        exit 1
    fi
fi

# Make sure Ollama service is running
echo "Starting Ollama service..."
ollama serve &> /dev/null &
sleep 2
echo "✓ Ollama service started!"

# Download the language model
echo ""
echo "Downloading CodeLlama 7B model (this may take several minutes)..."
echo "Size: ~4GB"
ollama pull codellama:7b

# Check if model was downloaded successfully
if ollama list | grep -q "codellama:7b"; then
    echo "✓ Language model downloaded successfully!"
else
    echo "❌ Language model download failed. Please try manually:"
    echo "ollama pull codellama:7b"
    exit 1
fi

echo ""
echo "==== Setup Complete! ===="
echo "Now you need to:"
echo "1. Install Zed Editor from https://zed.dev/"
echo "2. Configure Zed to use your local LLM (follow the instructions in the README)"
echo ""
echo "To use your local LLM anytime, make sure the Ollama service is running:"
echo "ollama serve"
