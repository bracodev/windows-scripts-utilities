# Windows Scripts Utilities

## Overview
Windows maintenance utilities v1.0: DNS cache flush, temp files cleanup, browser cache cleaning, deep cleaning, disk analysis, IP renewal, RAM optimization.

## Run Commands
```bash
# User entry point (double-click or run from Explorer)
src\runme.bat

# Or directly in PowerShell as Admin
powershell -ExecutionPolicy Bypass -File src\utilities.ps1
```

## Important Notes
- **Windows only** - PowerShell/BAT files won't run on Linux/Mac
- **Run as Administrator** - Required for options 2,3,4,5,7 (shows "[ADMINISTRADOR]" badge in menu)
- **ExecutionPolicy**: `runme.bat` uses `-ExecutionPolicy Bypass` automatically
- **Logs**: Written to `C:\Users\[USER]\Desktop\Logs_Limpieza\limpieza_YYYY-MM-DD.log`
- **Confirmation prompts**: Destructive actions (2,3,4,5,7,8) ask before execution

## Architecture
- `src/runme.bat` → launches `src/utilities.ps1`
- **All 8 menu options now wired** (was broken in v2.1)
- Auto-detection of installed browsers (Chrome, Edge, Firefox)
- Shows space freed in MB for cleanup operations
- Shows memory before/after for RAM optimization

## Key Functions
| # | Function | Requires Admin | Has Confirmation |
|---|----------|:--------------:|:----------------:|
| 1 | Limpiar-DNS | No | No |
| 2 | Limpieza-Rapida | Yes | Yes |
| 3 | Limpieza-Profunda | Yes | Yes |
| 4 | Limpiar-Navegadores | Yes | Yes |
| 5 | Limpiar-Otros | Yes | Yes |
| 6 | Analizar-Disco | No | No |
| 7 | Renovar-IP | Yes | Yes |
| 8 | Optimizar-RAM | No | Yes |

## Key Constraints
- PowerShell 5.1+ required
- Supported: Windows 10/11
- Browser cleanup preserves passwords and settings