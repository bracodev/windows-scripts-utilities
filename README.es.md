# 🪟 Windows Scripts Utilities

  ### Herramientas de mantenimiento y limpieza para Windows con un solo clic

  ![Version](https://img.shields.io/badge/version-2.2-blue)
  ![PowerShell](https://img.shields.io/badge/powershell-5.1+-brightgreen)
  ![Windows](https://img.shields.io/badge/windows-10%7C11-0078d4)
  ![License](https://img.shields.io/badge/license-MIT-green)
  ![Platform](https://img.shields.io/badge/platform-Windows-lightgray)

</div>

---

## 📋 Tabla de Contenidos

- [Características](#-características)
- [Instalación](#-instalación)
- [Uso](#-uso)
- [Utilidades Disponibles](#-utilidades-disponibles)
- [Descripción Detallada](#-descripción-detallada)
- [Requisitos](#-requisitos)
- [Estructura de Archivos](#-estructura-de-archivos)
- [Sistema de Logs](#-sistema-de-logs)
- [Solución de Problemas](#-solución-de-problemas)
- [Contribuir](#-contribuir)

---

## ✨ Características

- ✅ **Un solo clic:** Ejecuta con `runme.bat`, sin complicaciones técnicas
- ✅ **Menú interactivo:** Fácil de usar, con opciones numeradas y colores
- ✅ **8 utilidades integradas:** Limpieza, red, memoria y más
- ✅ **Modo simulación:** Ve qué se borraría antes de hacerlo
- ✅ **Logs automáticos:** Registro de actividades en el escritorio
- ✅ **Portátil:** No requiere instalación
- ✅ **Seguro:** Pide confirmación antes de borrar archivos importantes
- ✅ **Verificación de permisos:** Detecta si tienes privilegios de administrador

---

## ⚙️ Instalación

### Opción 1: Descarga directa (Recomendada)

1. Descarga la última versión desde **Releases**
2. Extrae el archivo ZIP en cualquier carpeta (Ej: `C:\MisUtilidades`)
3. Haz doble clic en **`runme.bat`**
4. ¡Listo!

### Opción 2: Clonar el repositorio

```bash
git clone https://github.com/bracodev/windows-scripts-utilities
cd windows-scripts-utilities/src
```

---

## 🚀 Uso

### Para usuarios normales:

1. Navega a la carpeta donde extrajiste los archivos
2. Haz doble clic en **`runme.bat`**
3. Escribe el número de la opción deseada en el menú y presiona **Enter**

### Para ejecutar como Administrador (Recomendado):

1. Botón derecho en `runme.bat`
2. Selecciona **"Ejecutar como administrador"**
3. Confirma el mensaje de Control de Cuentas (UAC)

> **Nota:** El script indica en el menú si se está ejecutando con privilegios de administrador.

---

## 🛠️ Utilidades Disponibles

| # | Utilidad | Estado | Descripción |
|---|----------|:------:|-------------|
| 1 | 🌐 **Limpiar Caché DNS** | ✅ | Ejecuta `ipconfig /flushdns` y muestra DNS actual |
| 2 | 🧹 **Limpieza Rápida** | ✅ | Temp, Prefetch y Papelera con reporte de espacio |
| 3 | 🔍 **Limpieza Profunda** | ✅ | Analiza y limpia ubicaciones adicionales del sistema |
| 4 | 🌐 **Caché Navegadores** | ✅ | Chrome, Edge y Firefox (detección automática) |
| 5 | 🗑️ **Otros Windows** | ✅ | Minidumps, archivos de error y reportes WER |
| 6 | 💾 **Analizador de Disco** | ✅ | Top 10 carpetas por tamaño en cada unidad |
| 7 | 🔄 **Renovar IP** | ✅ | Libera y renueva dirección IP con verificación |
| 8 | 🧠 **Liberar RAM** | ✅ | Vacía caché de memoria con reporte antes/después |

---

## 📝 Descripción Detallada

### 1. Limpiar Caché DNS

Limpia la caché del sistema de nombres de dominio. Útil si no puedes acceder a un sitio web o hay errores de servidor DNS.
- Muestra la configuración DNS actual antes de limpiar

### 2. Limpieza Rápida

Elimina archivos de `%TEMP%`, temporales de Windows, caché de carga de programas (`Prefetch`) y vacía la papelera.
- **Requiere Administrador**
- Muestra espacio liberado en MB

### 3. Limpieza Profunda

Análisis avanzado de ubicaciones de sistema adicionales, incluyendo caché de Internet Explorer y miniaturas.
- **Requiere Administrador**
- Analiza antes de limpiar

### 4. Limpiar Caché de Navegadores

Soporta Chrome, Edge y Firefox con detección automática de instalación.
- **Requiere Administrador**
- Respeta contraseñas y configuraciones guardadas
- Muestra espacio liberado por navegador

### 5. Limpiar Otros Elementos de Windows

Elimina archivos de error (Minidumps) y reportes WER.
- **Requiere Administrador**

### 6. Analizar Espacio en Disco

Permite seleccionar cualquier unidad y muestra el **Top 10** de carpetas que más ocupan.
- No requiere administrador

### 7. Renovar IP

Libera la IP actual (`ipconfig /release`), solicita una nueva (`ipconfig /renew`) y verifica la conectividad.
- **Requiere Administrador**
- Muestra IP antes y después

### 8. Liberar RAM

Vacía la caché de memoria sin cerrar programas activos, mostrando el estado antes y después del proceso.
- Muestra memoria liberada en GB

---

## 🔐 Requisitos

| Requisito | Versión Mínima |
|-----------|----------------|
| Sistema Operativo | Windows 10 / 11 |
| PowerShell | 5.1+ |
| Privilegios | Administrador (para algunas funciones) |

---

## 📁 Estructura de Archivos

```
windows-scripts-utilities/
├── README.md              # Este archivo
├── AGENTS.md              # Guía para agentes IA
├── src/
│   ├── utilities.ps1      # Script principal de PowerShell
│   └── runme.bat          # Launcher para usuarios
├── logs/                  # (Creado automáticamente)
└── docs/
```

---

## 📊 Sistema de Logs

Los registros se guardan automáticamente en:
```
C:\Users\[TU_USUARIO]\Desktop\Logs_Limpieza\limpieza_YYYY-MM-DD.log
```

Formato de cada entrada:
```
[2024-01-15 14:30:45] [INFO] Cache DNS limpiada
[2024-01-15 14:32:10] [INFO] Limpieza rapida completada - 250 MB liberados
```

---

## ❓ Solución de Problemas

### Error "No se puede ejecutar el script"

Ejecuta en PowerShell (como admin):
```powershell
Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser
```

### Las funciones no borran archivos

Asegúrate de ejecutar `runme.bat` como **Administrador**.

### PowerShell se cierra inmediatamente

Ejecuta desde CMD o PowerShell directamente:
```cmd
powershell -ExecutionPolicy Bypass -File "src\utilities.ps1"
```

---

## 🤝 Contribuir

1. Fork el repositorio
2. Crea una rama (`git checkout -b feature/nueva-funcionalidad`)
3. Commit tus cambios (`git commit -m 'Add nueva funcionalidad'`)
4. Push a la rama (`git push origin feature/nueva-funcionalidad`)
5. Abre un Pull Request

---

<div align="center">

**Desarrollado con ❤️ por [bracodev](https://github.com/bracodev/windows-scripts-utilities)**

*Windows Scripts Utilities - Mantén tu sistema limpio y optimizado*

</div>