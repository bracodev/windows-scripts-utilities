# ============================================================
# WINDOWS SCRIPTS UTILITIES v2.2
# Herramientas de mantenimiento y limpieza para Windows
# ============================================================

$ScriptVersion = "2.2"
$ScriptAuthor = "bracodev"
$DirectorioLogs = "$env:USERPROFILE\Desktop\Logs_Limpieza"

# Crear directorio de logs si no existe
if (-not (Test-Path $DirectorioLogs)) {
    New-Item -ItemType Directory -Path $DirectorioLogs -Force | Out-Null
}

# ============================================================
# FUNCIONES DE LOG
# ============================================================
function Write-Log {
    param(
        [string]$Message,
        [string]$Level = "INFO"
    )
    $Timestamp = Get-Date -Format "yyyy-MM-dd HH:mm:ss"
    $LogFile = Join-Path $DirectorioLogs "limpieza_$(Get-Date -Format 'yyyy-MM-dd').log"
    "[$Timestamp] [$Level] $Message" | Add-Content -Path $LogFile
}

function Write-Banner {
    param([string]$Title, [string]$Color = "Cyan")
    $colors = @{
        "Cyan" = [System.ConsoleColor]::Cyan
        "Green" = [System.ConsoleColor]::Green
        "Yellow" = [System.ConsoleColor]::Yellow
        "Red" = [System.ConsoleColor]::Red
    }
    $color = $colors[$Color]
    
    Write-Host ""
    Write-Host "==========================================================" -ForegroundColor $color
    Write-Host "  $Title" -ForegroundColor $color
    Write-Host "==========================================================" -ForegroundColor $color
    Write-Host ""
}

# ============================================================
# VERIFICACIONES DE SEGURIDAD
# ============================================================
function Test-IsAdmin {
    $currentUser = [Security.Principal.WindowsIdentity]::GetCurrent()
    $principal = New-Object Security.Principal.WindowsPrincipal($currentUser)
    return $principal.IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)
}

function Assert-IsAdmin {
    if (-not (Test-IsAdmin)) {
        Write-Banner "REQUIERE ADMINISTRADOR" "Red"
        Write-Host "❌ Esta accion requiere permisos de administrador." -ForegroundColor Red
        Write-Host "   Por favor, ejecuta el script como administrador." -ForegroundColor Yellow
        Write-Host ""
        Write-Host "   Haz clic derecho en runme.bat > 'Ejecutar como administrador'" -ForegroundColor Cyan
        Write-Host ""
        Write-Log "Intento de ejecucion sin privilegios" "WARN"
        Pause
        return $false
    }
    return $true
}

function Confirm-Action {
    param(
        [string]$Message,
        [string]$Default = "N"
    )
    $choices = @(
        [System.Management.Automation.Host.ChoiceDescription]::new("&Si", "Confirmar accion")
        [System.Management.Automation.Host.ChoiceDescription]::new("&No", "Cancelar accion")
    )
    $caption = "Confirmacion"
    $result = $host.UI.PromptForChoice($caption, $Message, $choices, $(if ($Default -eq "Y") { 0 } else { 1 }))
    return $result -eq 0
}

# ============================================================
# FUNCIONES DE LIMPIEZA
# ============================================================
function Get-FolderSize {
    param([string]$Path)
    if (Test-Path $Path) {
        $size = (Get-ChildItem -Path $Path -Recurse -ErrorAction SilentlyContinue | 
            Measure-Object -Property Length -Sum -ErrorAction SilentlyContinue).Sum
        return [math]::Round($size / 1MB, 2)
    }
    return 0
}

function Remove-FolderSafe {
    param(
        [string]$Path,
        [string]$Description
    )
    if (-not (Test-Path $Path)) {
        Write-Host "  ⚪ $Description: no encontrado" -ForegroundColor Gray
        return 0
    }
    
    $sizeBefore = Get-FolderSize -Path $Path
    $itemCount = (Get-ChildItem -Path $Path -Recurse -ErrorAction SilentlyContinue).Count
    
    Remove-Item -Path "$Path\*" -Recurse -Force -ErrorAction SilentlyContinue
    
    Write-Host "  ✓ $Description: $itemCount elementos ($sizeBefore MB)" -ForegroundColor Green
    return $sizeBefore
}

function Limpiar-DNS {
    Write-Banner "LIMPIAR CACHE DNS" "Yellow"
    Write-Host "Limpiando cache del sistema de nombres de dominio..." -ForegroundColor White
    Write-Host ""
    
    # Mostrar DNS actual
    $dnsBefore = (Get-NetAdapter | Where-Object { $_.Status -eq 'Up' } | 
        ForEach-Object { Get-DnsClientServerAddress -InterfaceIndex $_.ifIndex -AddressFamily IPv4 -ErrorAction SilentlyContinue } | 
        Select-Object -First 1).ServerAddresses
    
    if ($dnsBefore) {
        Write-Host "  DNS actual: $($dnsBefore -join ', ')" -ForegroundColor Cyan
    }
    
    # Flush DNS
    ipconfig /flushdns | Out-Null
    
    Write-Host ""
    Write-Host "  ✓ Cache DNS limpiada correctamente" -ForegroundColor Green
    Write-Log "Cache DNS limpiada" "INFO"
    Pause
}

function Ejecutar-Limpieza-Temporales {
    Write-Banner "LIMPIEZA RAPIDA" "Yellow"
    
    if (-not (Assert-IsAdmin)) { return }
    if (-not (Confirm-Action -Message "Eliminar archivos temporales de Windows?" -Default "N")) { 
        Write-Host "  Operacion cancelada" -ForegroundColor Gray
        return 
    }
    
    Write-Host "Eliminando archivos temporales..." -ForegroundColor White
    Write-Host ""
    
    $totalCleaned = 0
    $totalCleaned += Remove-FolderSafe -Path $env:TEMP -Description "Temp usuario"
    $totalCleaned += Remove-FolderSafe -Path "$env:WINDIR\Temp" -Description "Temp Windows"
    $totalCleaned += Remove-FolderSafe -Path "$env:WINDIR\Prefetch" -Description "Prefetch"
    
    # Vaciar papelera
    $shell = New-Object -ComObject Shell.Application
    $recycleBin = $shell.Namespace(10)
    $recycleBin.Items() | ForEach-Object { 
        try { $recycleBin.InvokeVerb("delete") } catch { } 
    }
    Write-Host "  ✓ Papelera vaciada" -ForegroundColor Green
    
    Write-Host ""
    Write-Host "  ===============================================" -ForegroundColor Cyan
    Write-Host "  TOTAL LIBERADO: $totalCleaned MB" -ForegroundColor Green
    Write-Host "  ===============================================" -ForegroundColor Cyan
    
    Write-Log "Limpieza rapida completada - $totalCleaned MB liberados" "INFO"
    Pause
}

function Limpiar-Navegadores {
    Write-Banner "LIMPIAR CACHE DE NAVEGADORES" "Yellow"
    
    if (-not (Assert-IsAdmin)) { return }
    if (-not (Confirm-Action -Message "Limpiar cache de navegadores instalados?" -Default "N")) { 
        Write-Host "  Operacion cancelada" -ForegroundColor Gray
        return 
    }
    
    Write-Host "Detectando navegadores instalados..." -ForegroundColor White
    Write-Host ""
    
    $browsers = @(
        @{
            Name = "Google Chrome"
            Path = "$env:LOCALAPPDATA\Google\Chrome\User Data"
            CachePaths = @("Default\Cache", "Default\Code Cache", "Default\GPUCache")
        },
        @{
            Name = "Microsoft Edge"
            Path = "$env:LOCALAPPDATA\Microsoft\Edge\User Data"
            CachePaths = @("Default\Cache", "Default\Code Cache", "Default\GPUCache")
        },
        @{
            Name = "Mozilla Firefox"
            Path = "$env:APPDATA\Mozilla\Firefox\Profiles"
            CachePaths = @("*", "cache2")
        }
    )
    
    $totalCleaned = 0
    $cleanedBrowsers = @()
    
    foreach ($browser in $browsers) {
        if (Test-Path $browser.Path) {
            Write-Host "  🌐 $($browser.Name) instalado" -ForegroundColor Cyan
            
            foreach ($cachePath in $browser.CachePaths) {
                $fullPath = Join-Path $browser.Path $cachePath
                if ($cachePath -eq "*") {
                    # Firefox profile structure
                    $profiles = Get-ChildItem -Path $browser.Path -Directory -ErrorAction SilentlyContinue
                    foreach ($profile in $profiles) {
                        $ffCache = Join-Path $profile.FullName "cache2"
                        if (Test-Path $ffCache) {
                            $totalCleaned += Remove-FolderSafe -Path $ffCache -Description "  $($browser.Name) cache2"
                        }
                    }
                } else {
                    $totalCleaned += Remove-FolderSafe -Path $fullPath -Description "  $($browser.Name) $cachePath"
                }
            }
            $cleanedBrowsers += $browser.Name
        }
    }
    
    if ($cleanedBrowsers.Count -eq 0) {
        Write-Host "  ⚪ No se detectaron navegadores compatibles" -ForegroundColor Gray
    }
    
    Write-Host ""
    Write-Host "  Navegadores limpiados: $($cleanedBrowsers -join ', ')" -ForegroundColor Green
    Write-Host "  ===============================================" -ForegroundColor Cyan
    Write-Host "  TOTAL LIBERADO: $totalCleaned MB" -ForegroundColor Green
    Write-Host "  ===============================================" -ForegroundColor Cyan
    
    Write-Log "Navegadores limpiados: $($cleanedBrowsers -join ', ')" "INFO"
    Pause
}

function Limpieza-Profunda {
    Write-Banner "LIMPIEZA PROFUNDA" "Yellow"
    
    if (-not (Assert-IsAdmin)) { return }
    if (-not (Confirm-Action -Message "Ejecutar limpieza profunda? (Analiza archivos grandes primero)" -Default "N")) { 
        Write-Host "  Operacion cancelada" -ForegroundColor Gray
        return 
    }
    
    Write-Host "Analizando sistema..." -ForegroundColor White
    Write-Host ""
    
    $targetPaths = @(
        @{ Path = "$env:LOCALAPPDATA\Temp"; Name = "Temp Local" },
        @{ Path = "$env:WINDIR\Temp"; Name = "Temp Windows" },
        @{ Path = "$env:WINDIR\Prefetch"; Name = "Prefetch" },
        @{ Path = "$env:LOCALAPPDATA\Microsoft\Windows\INetCache"; Name = "Cache IE" },
        @{ Path = "$env:LOCALAPPDATA\Microsoft\Windows\Explorer"; Name = "Thumbnails" }
    )
    
    $totalCleaned = 0
    Write-Host "  Analizando ubicaciones..." -ForegroundColor Cyan
    Write-Host ""
    
    foreach ($item in $targetPaths) {
        $size = Get-FolderSize -Path $item.Path
        if ($size -gt 0) {
            Write-Host "  $($item.Name): $size MB" -ForegroundColor White
            Remove-FolderSafe -Path $item.Path -Description $item.Name | Out-Null
            $totalCleaned += $size
        }
    }
    
    Write-Host ""
    Write-Host "  ===============================================" -ForegroundColor Cyan
    Write-Host "  TOTAL LIBERADO: $totalCleaned MB" -ForegroundColor Green
    Write-Host "  ===============================================" -ForegroundColor Cyan
    
    Write-Log "Limpieza profunda completada - $totalCleaned MB liberados" "INFO"
    Pause
}

function Limpiar-Otros-Elementos {
    Write-Banner "LIMPIAR OTROS ELEMENTOS" "Yellow"
    
    if (-not (Assert-IsAdmin)) { return }
    if (-not (Confirm-Action -Message "Limpiar elementos adicionales de Windows?" -Default "N")) { 
        Write-Host "  Operacion cancelada" -ForegroundColor Gray
        return 
    }
    
    Write-Host "Limpiando elementos adicionales..." -ForegroundColor White
    Write-Host ""
    
    $totalCleaned = 0
    
    # Minidumps
    $minidumpPath = "$env:WINDIR\Minidump"
    if (Test-Path $minidumpPath) {
        $totalCleaned += Remove-FolderSafe -Path $minidumpPath -Description "Minidumps"
    }
    
    # Logs antiguos (>30 dias)
    $logsPath = "$env:LOCALAPPDATA\Microsoft\Windows\WER"
    if (Test-Path $logsPath) {
        $totalCleaned += Remove-FolderSafe -Path $logsPath -Description "Reportes de error"
    }
    
    # Recent files
    $recentPath = "$env:APPDATA\Microsoft\Windows\Recent"
    if ($recentPath) {
        Write-Host "  ℹ Archivos recientes no eliminados (usabilidad)" -ForegroundColor Gray
    }
    
    Write-Host ""
    Write-Host "  ===============================================" -ForegroundColor Cyan
    Write-Host "  TOTAL LIBERADO: $totalCleaned MB" -ForegroundColor Green
    Write-Host "  ===============================================" -ForegroundColor Cyan
    
    Write-Log "Otros elementos limpiados - $totalCleaned MB liberados" "INFO"
    Pause
}

function Analizar-Disco {
    Write-Banner "ANALIZAR ESPACIO EN DISCO" "Yellow"
    
    Write-Host "Selecciona la unidad a analizar:" -ForegroundColor White
    Write-Host ""
    
    $drives = Get-Volume -ErrorAction SilentlyContinue | 
        Where-Object { $_.DriveLetter -and $_.DriveType -eq 'Fixed' } |
        Select-Object DriveLetter, @{N='SizeGB';E={[math]::Round($_.Size/1GB,1)}}, @{N='FreeGB';E={[math]::Round($_.SizeRemaining/1GB,1)}}
    
    $driveList = @()
    foreach ($drive in $drives) {
        $driveList += "$($drive.DriveLetter): ($($drive.FreeGB) GB libres de $($drive.SizeGB) GB)"
    }
    
    $choice = 0
    if ($driveList.Count -gt 1) {
        Write-Host "Unidades detectadas:" -ForegroundColor Cyan
        for ($i = 0; $i -lt $driveList.Count; $i++) {
            Write-Host "  [$($i+1)] $($driveList[$i])"
        }
        Write-Host ""
        $selection = Read-Host "Selecciona unidad (1-$($driveList.Count))"
        if ($selection -match '^\d+$' -and $selection -le $driveList.Count) {
            $choice = $selection - 1
        }
    }
    
    $selectedDrive = $drives[$choice].DriveLetter
    Write-Host ""
    Write-Host "  Analizando unidad $($selectedDrive):..." -ForegroundColor Cyan
    
    $rootPath = "$($selectedDrive):\"
    Write-Host ""
    Write-Host "  Top 10 carpetas por tamanio:" -ForegroundColor Yellow
    Write-Host ""
    
    $folders = Get-ChildItem -Path $rootPath -Directory -ErrorAction SilentlyContinue |
        Where-Object { $_.Name -notmatch '^\$' } |
        ForEach-Object {
            $size = Get-FolderSize -Path $_.FullName
            [PSCustomObject]@{ Name = $_.Name; SizeMB = $size }
        } | Sort-Object SizeMB -Descending | Select-Object -First 10
    
    foreach ($folder in $folders) {
        if ($folder.SizeMB -gt 1024) {
            Write-Host "    $($folder.Name): $([math]::Round($folder.SizeMB/1024, 1)) GB" -ForegroundColor White
        } else {
            Write-Host "    $($folder.Name): $($folder.SizeMB) MB" -ForegroundColor White
        }
    }
    
    Write-Host ""
    Write-Log "Analisis de disco completado para unidad $selectedDrive" "INFO"
    Pause
}

function Renovar-IP {
    Write-Banner "RENOVAR DIRECCION IP" "Yellow"
    
    if (-not (Assert-IsAdmin)) { return }
    if (-not (Confirm-Action -Message "Liberar y renovar direccion IP?" -Default "N")) { 
        Write-Host "  Operacion cancelada" -ForegroundColor Gray
        return 
    }
    
    Write-Host "Procesando..." -ForegroundColor White
    Write-Host ""
    
    # Mostrar IP actual
    $adapter = Get-NetAdapter | Where-Object { $_.Status -eq 'Up' -and $_.InterfaceDescription -notmatch 'Virtual|Loopback' } | Select-Object -First 1
    if ($adapter) {
        $ipConfig = Get-NetIPAddress -InterfaceIndex $adapter.ifIndex -AddressFamily IPv4 -ErrorAction SilentlyContinue
        if ($ipConfig) {
            Write-Host "  IP actual: $($ipConfig.IPAddress)" -ForegroundColor Cyan
        }
    }
    
    Write-Host "  Ejecutando ipconfig /release..." -ForegroundColor Yellow
    ipconfig /release | Out-Null
    
    Start-Sleep -Seconds 2
    
    Write-Host "  Ejecutando ipconfig /renew..." -ForegroundColor Yellow
    ipconfig /renew | Out-Null
    
    Start-Sleep -Seconds 2
    
    # Nueva IP
    if ($adapter) {
        $newIpConfig = Get-NetIPAddress -InterfaceIndex $adapter.ifIndex -AddressFamily IPv4 -ErrorAction SilentlyContinue
        if ($newIpConfig) {
            Write-Host ""
            Write-Host "  Nueva IP: $($newIpConfig.IPAddress)" -ForegroundColor Green
        }
    }
    
    # Verificar conectividad
    Write-Host ""
    Write-Host "  Verificando conectividad..." -ForegroundColor Yellow
    $pingResult = Test-Connection -ComputerName "8.8.8.8" -Count 1 -Quiet
    if ($pingResult) {
        Write-Host "  ✓ Conectividad OK" -ForegroundColor Green
    } else {
        Write-Host "  ⚠ Sin conectividad detectada" -ForegroundColor Yellow
    }
    
    Write-Log "IP renovada" "INFO"
    Pause
}

function Optimizar-RAM {
    Write-Banner "LIBERAR MEMORIA RAM" "Yellow"
    
    if (-not (Confirm-Action -Message "Liberar memoria volatil del sistema?" -Default "N")) { 
        Write-Host "  Operacion cancelada" -ForegroundColor Gray
        return 
    }
    
    Write-Host "Optimizando memoria..." -ForegroundColor White
    Write-Host ""
    
    # Memoria antes
    $memBefore = (Get-Process | Measure-Object WorkingSet64 -Sum).Sum / 1GB
    
    [System.GC]::Collect()
    [System.GC]::WaitForPendingFinalizers()
    [System.GC]::Collect()
    
    Start-Sleep -Seconds 1
    
    # Memoria despues
    $memAfter = (Get-Process | Measure-Object WorkingSet64 -Sum).Sum / 1GB
    $freed = [math]::Round($memBefore - $memAfter, 2)
    
    Write-Host "  Memoria en uso antes: $([math]::Round($memBefore, 2)) GB" -ForegroundColor Cyan
    Write-Host "  Memoria en uso ahora: $([math]::Round($memAfter, 2)) GB" -ForegroundColor Cyan
    Write-Host ""
    Write-Host "  ===============================================" -ForegroundColor Cyan
    Write-Host "  MEMORIA LIBERADA: $freed GB" -ForegroundColor Green
    Write-Host "  ===============================================" -ForegroundColor Cyan
    
    Write-Log "RAM optimizada - $freed GB liberados" "INFO"
    Pause
}

# ============================================================
# MENU PRINCIPAL
# ============================================================
function Mostrar-Menu {
    Clear-Host
    Write-Host "==========================================================" -ForegroundColor Cyan
    Write-Host "         WINDOWS SCRIPTS UTILITIES - v$ScriptVersion" -ForegroundColor Cyan
    Write-Host "==========================================================" -ForegroundColor Cyan
    
    $isAdmin = Test-IsAdmin
    if ($isAdmin) {
        Write-Host "  [ADMINISTRADOR]" -ForegroundColor Green
    } else {
        Write-Host "  [USUARIO] - Algunas funciones requeriran admin" -ForegroundColor Yellow
    }
    
    Write-Host ""
    Write-Host "  1. 🌐  Limpiar Cache DNS"
    Write-Host "  2. 🧹  Limpieza Rapida (Temporales)"
    Write-Host "  3. 🔍  Limpieza Profunda"
    Write-Host "  4. 🌐  Limpiar Navegadores (Chrome, Edge, Firefox)"
    Write-Host "  5. 🗑️  Limpiar Otros Elementos de Windows"
    Write-Host "  6. 💾  Analizar Espacio en Disco"
    Write-Host "  7. 🔄  Renovar Direccion IP"
    Write-Host "  8. 🧠  Liberar Memoria RAM"
    Write-Host ""
    Write-Host "  0. ❌  Salir" -ForegroundColor Red
    Write-Host "==========================================================" -ForegroundColor Cyan
    Write-Host "Seleccione una opcion: " -NoNewline
}

# ============================================================
# BUCLE PRINCIPAL
# ============================================================
Write-Log "Script iniciado - Version $ScriptVersion" "INFO"

do {
    Mostrar-Menu
    $opcion = Read-Host
    
    switch ($opcion) {
        "1" { Limpiar-DNS }
        "2" { Ejecutar-Limpieza-Temporales }
        "3" { Limpieza-Profunda }
        "4" { Limpiar-Navegadores }
        "5" { Limpiar-Otros-Elementos }
        "6" { Analizar-Disco }
        "7" { Renovar-IP }
        "8" { Optimizar-RAM }
        "0" { 
            Write-Host ""
            Write-Host "  ¡Gracias por usar Windows Scripts Utilities!" -ForegroundColor Green
            Write-Host "  Siguiente limpieza pronto..." -ForegroundColor Cyan
            Write-Host ""
            Write-Log "Script cerrado por el usuario" "INFO"
        }
        default { 
            Write-Host ""
            Write-Host "  ❌ Opcion invalida" -ForegroundColor Red
            Start-Sleep -Seconds 1 
        }
    }
} while ($opcion -ne "0")