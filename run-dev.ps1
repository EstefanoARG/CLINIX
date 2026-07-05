$ErrorActionPreference = 'Stop'

$root = Split-Path -Parent $MyInvocation.MyCommand.Path
$backend = Join-Path $root 'backend'
$admin = Join-Path $root 'frontend\admin'
$public = Join-Path $root 'frontend\public'
$landing = Join-Path $root 'frontend\landing'
$python = Join-Path $backend '.venv\Scripts\python.exe'
$node = (Get-Command node.exe -ErrorAction Stop).Source
$adminVite = Join-Path $admin 'node_modules\vite\bin\vite.js'
$publicVite = Join-Path $public 'node_modules\vite\bin\vite.js'
$landingVite = Join-Path $landing 'node_modules\vite\bin\vite.js'
$logs = Join-Path $root 'logs'
$backendOutLog = Join-Path $logs 'backend.out.log'
$backendErrLog = Join-Path $logs 'backend.err.log'
$adminOutLog = Join-Path $logs 'admin.out.log'
$adminErrLog = Join-Path $logs 'admin.err.log'
$publicOutLog = Join-Path $logs 'public.out.log'
$publicErrLog = Join-Path $logs 'public.err.log'
$landingOutLog = Join-Path $logs 'landing.out.log'
$landingErrLog = Join-Path $logs 'landing.err.log'

if (-not (Test-Path -LiteralPath $python)) {
    throw 'Falta backend\.venv. Ejecuta primero .\setup.ps1'
}
if (-not (Test-Path -LiteralPath $adminVite) -or -not (Test-Path -LiteralPath $publicVite) -or -not (Test-Path -LiteralPath $landingVite)) {
    throw 'Faltan dependencias de frontend. Ejecuta primero .\setup.ps1'
}

foreach ($port in 8000, 5173, 5174, 5175) {
    $connection = Get-NetTCPConnection -LocalPort $port -State Listen -ErrorAction SilentlyContinue | Select-Object -First 1
    if ($connection) {
        $processName = (Get-Process -Id $connection.OwningProcess -ErrorAction SilentlyContinue).ProcessName
        throw "El puerto $port ya esta en uso por PID $($connection.OwningProcess) ($processName). Cierra ese proceso o cambia el puerto antes de ejecutar CLINIX."
    }
}

$null = New-Item -ItemType Directory -Force -Path $logs

$processes = @()
try {
    $processes += Start-Process -FilePath $python -ArgumentList '-m','uvicorn','app.main:app','--reload','--port','8000' -WorkingDirectory $backend -WindowStyle Hidden -RedirectStandardOutput $backendOutLog -RedirectStandardError $backendErrLog -PassThru
    $processes += Start-Process -FilePath $node -ArgumentList $adminVite,'--host','127.0.0.1','--port','5175','--strictPort' -WorkingDirectory $admin -WindowStyle Hidden -RedirectStandardOutput $adminOutLog -RedirectStandardError $adminErrLog -PassThru
    $processes += Start-Process -FilePath $node -ArgumentList $publicVite,'--host','127.0.0.1','--port','5174','--strictPort' -WorkingDirectory $public -WindowStyle Hidden -RedirectStandardOutput $publicOutLog -RedirectStandardError $publicErrLog -PassThru
    $processes += Start-Process -FilePath $node -ArgumentList $landingVite,'--host','127.0.0.1','--port','5173','--strictPort' -WorkingDirectory $landing -WindowStyle Hidden -RedirectStandardOutput $landingOutLog -RedirectStandardError $landingErrLog -PassThru

    Start-Sleep -Seconds 5
    $services = @(
        @{ Name = 'Backend'; Port = 8000; Logs = "$backendOutLog / $backendErrLog" },
        @{ Name = 'Landing page'; Port = 5173; Logs = "$landingOutLog / $landingErrLog" },
        @{ Name = 'Portal publico'; Port = 5174; Logs = "$publicOutLog / $publicErrLog" },
        @{ Name = 'Portal administrativo'; Port = 5175; Logs = "$adminOutLog / $adminErrLog" }
    )

    foreach ($service in $services) {
        $connection = $null
        foreach ($attempt in 1..15) {
            $connection = Get-NetTCPConnection -LocalPort $service.Port -State Listen -ErrorAction SilentlyContinue | Select-Object -First 1
            if ($connection) {
                break
            }
            Start-Sleep -Seconds 2
        }

        if (-not $connection) {
            throw "$($service.Name) no inicio en el puerto $($service.Port). Revisa: $($service.Logs)"
        }
    }
    Write-Host 'CLINIX está ejecutándose:' -ForegroundColor Green
    Write-Host '  Landing page:          http://localhost:5173'
    Write-Host '  Portal público:        http://localhost:5174'
    Write-Host '  Portal administrativo: http://localhost:5175'
    Write-Host '  API / Swagger:         http://localhost:8000/docs'
    Write-Host ''
    Write-Host 'Presiona Ctrl+C para detener todos los servicios.'

    while ($true) {
        Start-Sleep -Seconds 2
    }
}
finally {
    foreach ($process in $processes) {
        if (Get-Process -Id $process.Id -ErrorAction SilentlyContinue) {
            & taskkill.exe /PID $process.Id /T /F *> $null
        }
    }
}
