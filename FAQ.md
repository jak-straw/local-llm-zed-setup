# Frequently Asked Questions (FAQ)

## Basic Questions

### What is a Local LLM?
A Local LLM (Large Language Model) is an AI system that runs on your own computer instead of in the cloud. This gives you privacy since your data never leaves your computer.

### Why would I want to use a Local LLM with Zed?
- **Privacy**: Your code and questions stay on your computer
- **No internet needed**: Works offline
- **No subscription costs**: Free to use after setup
- **Customizable**: You can choose different models based on your needs

### Do I need a powerful computer?
You need a reasonably modern computer with at least 16GB of RAM (32GB recommended). Most laptops from the last few years should work fine, but the experience will be better on more powerful machines.

## Setup Questions

### How long does it take to set up?
The entire setup process usually takes about 15-30 minutes, with most of that time spent downloading the language model (around 4GB).

### What if I have an older computer?
You can try using a smaller model like `codellama:7b-q4` which uses less memory but might not be as accurate.

### Can I use a different language model?
Yes! Ollama supports many different models. After installing, you can run:
```
ollama pull mistral:7b
```
Then update your Zed configuration to use that model instead.

### Is this completely free?
Yes, everything used in this setup is free and open-source.

## Usage Questions

### How do I start using the AI assistant?
1. Make sure Ollama is running
2. Open Zed Editor
3. Press `Cmd+Shift+L` (Mac) or `Ctrl+Shift+L` (Windows/Linux) 
4. Type your question and press Enter

### What kinds of things can I ask the AI?
You can ask for:
- Code explanations
- Writing code for specific tasks
- Fixing bugs
- Documentation help
- Programming concepts

### Is this as good as online AI tools?
The local models are very capable but might not be as powerful as the largest cloud-based models. However, they're still incredibly useful for most programming tasks.

### Will my computer slow down while using this?
The first time you use the AI after starting Ollama, it might take a few seconds to load. After that, it should work reasonably quickly. Your computer might run its fans more when the model is active.

## Technical Questions

### How does Ollama work?
Ollama is a tool that manages and runs AI models on your local machine. It provides an API that Zed can communicate with to send requests and get responses.

### What happens to my data?
Your data never leaves your computer. Everything is processed locally by the AI model running on your machine.

### Can I use this on multiple computers?
Yes, you'll need to set up Ollama and download the model on each computer you want to use.

### How do I update to newer models?
Ollama makes this easy. Just run:
```
ollama pull codellama:7b
```
This will download the latest version of the model.

## Help and Support

### Where can I get more help?
- Check the Troubleshooting guide in this repository
- Visit the [Ollama website](https://ollama.ai)
- Visit the [Zed website](https://zed.dev)
- Create an issue on this GitHub repository

### How can I contribute to this project?
We welcome contributions! You can:
- Report issues you encounter
- Suggest improvements to the documentation
- Share your success stories
- Create pull requests with enhancements