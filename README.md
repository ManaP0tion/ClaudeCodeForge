# 🛠️ ClaudeCodeForge

**ClaudeCodeForge** is a sleek, lightweight, one-click native installer designed to instantly forge the **Claude Code CLI** developer environment on Windows systems. 

It diagnoses your environment, silently installs missing dependencies (Git and Node.js), configures system PATH variables, and sets up your Anthropic API Key—all wrapped inside a modern, Fluent Dark Theme GUI.

---

## ✨ Key Features

*   **⚡ Zero-Config & One-Click**: Simply double-click `setup.bat`. It handles administrator elevation (UAC) and runs the configuration automatically.
*   **🔍 Smart Diagnostics**: Scans your local PC to check if Git, Node.js, and Claude Code CLI are already installed, displaying results in real-time.
*   **📦 Silent Dependencies Installation**: Uses Windows Package Manager (`winget`) to install missing Git and Node.js LTS environments silently in the background.
*   **🛠️ Intelligent PATH Automation**: Automatically adds Claude's native binary path (`%USERPROFILE%\.local\bin`) to your User Environment Variables.
*   **🔄 Instant Session Refresh**: Merges the newly added paths into your active command shell instantly, allowing you to run `claude` without restarting your PC.
*   **🔑 API Key Integration**: Registers `ANTHROPIC_API_KEY` permanently in your system credentials (optional).
*   **🎨 Fluent Dark GUI**: A modern, responsive WPF interface designed to keep you focused.

---

## 🚀 How to Use

1.  **Clone or Download** this repository to your local PC.
2.  Double-click the **`setup.bat`** file.
3.  Click **[Yes]** when Windows asks for Administrator privileges (UAC).
4.  Once the GUI window launches:
    *   *(Optional)* Enter your **Anthropic API Key** if you wish to link your API credit wallet. Leave it blank if you prefer Web OAuth login.
5.  Click the **[Install]** button.
6.  When the progress bar reaches `100%`, a test terminal will automatically open. Type `claude` to start coding immediately!

---

## 📝 Under the Hood

### File Structure
*   **`setup.bat`**: The wrapper entry point. It handles UAC promotion, forces UTF-8 BOM encoding on the script for system compatibility, and executes the PowerShell runtime.
*   **`setup.ps1`**: The engine containing the XAML GUI definitions, dependency installer routines, and Registry environment setters.

### Clean Setup Policies
*   **`.gitignore` Included**: Prevents IDE preferences, cache logs, and accidental credentials/API keys leaks to GitHub.
