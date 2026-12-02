# 🪟 Windows Scripts Utilities

### Windows Maintenance and Cleanup Tools - One Click Away

![Version](https://img.shields.io/badge/version-1.0.0-blue)
![PowerShell](https://img.shields.io/badge/powershell-5.1+-brightgreen)
![Windows](https://img.shields.io/badge/windows-10%7C11-0078d4)
![License](https://img.shields.io/badge/license-MIT-green)
![Platform](https://img.shields.io/badge/platform-Windows-lightgray)

</div>

---

## 📋 Table of Contents

- [Features](#-features)
- [Installation](#-installation)
- [Usage](#-usage)
- [Available Utilities](#-available-utilities)
- [Detailed Description](#-detailed-description)
- [Requirements](#-requirements)
- [File Structure](#-file-structure)
- [Logging System](#-logging-system)
- [Troubleshooting](#-troubleshooting)
- [Contributing](#-contributing)

---

## ✨ Features

- ✅ **One click:** Run with `runme.bat`, no technical hassle
- ✅ **Interactive menu:** Easy to use, with numbered options and colors
- ✅ **8 built-in utilities:** Cleanup, network, memory and more
- ✅ **Simulation mode:** See what would be deleted before doing it
- ✅ **Automatic logs:** Activity logging to desktop
- ✅ **Portable:** No installation required
- ✅ **Safe:** Prompts confirmation before deleting important files
- ✅ **Permission check:** Detects if you have administrator privileges

---

## ⚙️ Installation

### Option 1: Direct Download (Recommended)

1. Download the latest version from **Releases**
2. Extract the ZIP file to any folder (e.g., `C:\MyUtilities`)
3. Double-click **`runme.bat`**
4. Done!

### Option 2: Clone the Repository

```bash
git clone https://github.com/bracodev/windows-scripts-utilities
cd windows-scripts-utilities/src
```

---

## 🚀 Usage

### For regular users:

1. Navigate to the folder where you extracted the files
2. Double-click **`runme.bat`**
3. Enter the number of the desired option and press **Enter**

### To run as Administrator (Recommended):

1. Right-click on `runme.bat`
2. Select **"Run as administrator"**
3. Confirm the User Account Control (UAC) message

> **Note:** The script indicates in the menu if it's running with administrator privileges.

---

## 🛠️ Available Utilities

| # | Utility | Status | Description |
|---|---------|:------:|-------------|
| 1 | 🌐 **Clear DNS Cache** | ✅ | Runs `ipconfig /flushdns` and shows current DNS |
| 2 | 🧹 **Quick Cleanup** | ✅ | Temp, Prefetch and Recycle Bin with space report |
| 3 | 🔍 **Deep Cleanup** | ✅ | Analyzes and cleans additional system locations |
| 4 | 🌐 **Browser Cache** | ✅ | Chrome, Edge and Firefox (automatic detection) |
| 5 | 🗑️ **Other Windows** | ✅ | Minidumps, error files and WER reports |
| 6 | 💾 **Disk Analyzer** | ✅ | Top 10 largest folders on each drive |
| 7 | 🔄 **Renew IP** | ✅ | Releases and renews IP address with verification |
| 8 | 🧠 **Free RAM** | ✅ | Clears memory cache with before/after report |

---

## 📝 Detailed Description

### 1. Clear DNS Cache

Clears the domain name system cache. Useful if you can't access a website or there are DNS server errors.
- Shows current DNS configuration before clearing

### 2. Quick Cleanup

Deletes files from `%TEMP%`, Windows temporaries, program load cache (`Prefetch`) and empties the recycle bin.
- **Requires Administrator**
- Shows freed space in MB

### 3. Deep Cleanup

Advanced analysis of additional system locations, including Internet Explorer cache and thumbnails.
- **Requires Administrator**
- Analyzes before cleaning

### 4. Clear Browser Cache

Supports Chrome, Edge and Firefox with automatic installation detection.
- **Requires Administrator**
- Respects saved passwords and settings
- Shows freed space per browser

### 5. Clear Other Windows Items

Deletes error files (Minidumps) and WER reports.
- **Requires Administrator**

### 6. Analyze Disk Space

Allows you to select any drive and shows the **Top 10** largest folders.
- No administrator required

### 7. Renew IP

Releases current IP (`ipconfig /release`), requests a new one (`ipconfig /renew`) and verifies connectivity.
- **Requires Administrator**
- Shows IP before and after

### 8. Free RAM

Clears memory cache without closing active programs, showing the state before and after the process.
- Shows freed memory in GB

---

## 🔐 Requirements

| Requirement | Minimum Version |
|-------------|-----------------|
| Operating System | Windows 10 / 11 |
| PowerShell | 5.1+ |
| Privileges | Administrator (for some functions) |

---

## 📁 File Structure

```
windows-scripts-utilities/
├── README.md              # This file
├── AGENTS.md              # AI agents guide
├── src/
│   ├── utilities.ps1      # Main PowerShell script
│   └── runme.bat          # Launcher for users
├── logs/                  # (Created automatically)
└── docs/
```

---

## 📊 Logging System

Logs are automatically saved to:
```
C:\Users\[YOUR_USER]\Desktop\Logs_Limpieza\limpieza_YYYY-MM-DD.log
```

Each entry format:
```
[2024-01-15 14:30:45] [INFO] DNS cache cleared
[2024-01-15 14:32:10] [INFO] Quick cleanup completed - 250 MB freed
```

---

## ❓ Troubleshooting

### Error "Cannot execute script"

Run in PowerShell (as admin):
```powershell
Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser
```

### Functions don't delete files

Make sure to run `runme.bat` as **Administrator**.

### PowerShell closes immediately

Run from CMD or PowerShell directly:
```cmd
powershell -ExecutionPolicy Bypass -File "src\utilities.ps1"
```

---

## 🤝 Contributing

1. Fork the repository
2. Create a branch (`git checkout -b feature/new-feature`)
3. Commit your changes (`git commit -m 'Add new feature'`)
4. Push to the branch (`git push origin feature/new-feature`)
5. Open a Pull Request

---

<div align="center">

**Built with ❤️ by [bracodev](https://github.com/bracodev/windows-scripts-utilities)**

*Windows Scripts Utilities - Keep your system clean and optimized*

</div>