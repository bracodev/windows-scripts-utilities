# Windows Scripts Utilities

## Overview
Windows maintenance utilities v1.1.0 (revised): DNS cache flush, temp files cleanup, browser cache cleaning (Chrome, Edge, Firefox, Brave, Opera), deep cleaning, disk analysis, IP renewal, RAM optimization, Windows Update cleanup, simulation mode, log export.

## Run Commands
```bash
# User entry point (double-click or run from Explorer)
src\runme.bat

# Or directly in PowerShell as Admin
powershell -ExecutionPolicy Bypass -File src\utilities.ps1
```

## Important Notes
- **Windows only** - PowerShell/BAT files won't run on Linux/Mac
- **Run as Administrator** - Required for options 2,3,4,5,7,9 (shows "[ADMINISTRADOR]" badge in menu)
- **ExecutionPolicy**: `runme.bat` uses `-ExecutionPolicy Bypass` automatically
- **Logs**: Written to `C:\Users\[USER]\Desktop\Logs_Limpieza\limpieza_YYYY-MM-DD.log`
- **Confirmation prompts**: Destructive actions (2,3,4,5,7,8,9) ask before execution
- **Simulation Mode**: Press 'S' to preview what would be deleted without actually deleting

## Architecture
- `src/runme.bat` → launches `src/utilities.ps1`
- Simulation mode globally available (`$Global:SimulationMode`)
- Auto-detection of installed browsers (Chrome, Edge, Firefox, Brave, Opera)
- Shows space freed in MB/GB for cleanup operations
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
| 9 | Limpiar-WindowsUpdate | Yes | Yes |
| S | Modo-Simulacion | No | No |
| E | Exportar-Logs | No | No |

## New Features in v1.1.0
- **Simulation Mode**: Preview what will be deleted before deleting
- **Additional Browsers**: Brave and Opera support added
- **Windows Update Cleanup**: Option 9 clears Windows Update cache
- **Log Export**: Export logs to CSV format
- **Automatic Browser Close**: Closes browsers before cleaning cache

## Key Constraints
- PowerShell 5.1+ required
- Supported: Windows 10/11
- Browser cleanup preserves passwords and settings