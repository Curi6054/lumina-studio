@echo off
chcp 65001 >nul
title Instalar PanelGlint (completa)
set "LUMINA_BAT=%~f0"
powershell -NoProfile -ExecutionPolicy Bypass -Command "$t=[IO.File]::ReadAllText($env:LUMINA_BAT,[Text.Encoding]::UTF8); & ([ScriptBlock]::Create($t.Substring($t.LastIndexOf('#INICIO#'))))"
echo.
pause
exit /b
#INICIO#
# Instalador de PanelGlint, por Curi. Descarga todo de github.com/Curi6054/panelglint,
# revisa que cada archivo llegue bien (sha256) e instala en Descargas\PanelGlint. No pide permisos de administrador.
$ErrorActionPreference = 'Stop'; $ProgressPreference = 'SilentlyContinue'
$completa = $true
$sitio = if ($env:LUMINA_SITIO) { $env:LUMINA_SITIO } else { 'https://raw.githubusercontent.com/Curi6054/panelglint/main/' }
$aqui = Split-Path -Parent (Split-Path -Parent $env:LUMINA_BAT)
$casa = if ($env:LUMINA_DESTINO) { $env:LUMINA_DESTINO } else {
  $bajadas = Join-Path $env:USERPROFILE 'Downloads'; $antes = Join-Path $bajadas 'Lumina_Studio'   # su nombre anterior
  if ((Test-Path -LiteralPath (Join-Path $antes 'Programa')) -and -not (Test-Path -LiteralPath (Join-Path $bajadas 'PanelGlint'))) { $antes } else { Join-Path $bajadas 'PanelGlint' }
}
$tmp = Join-Path $casa '_descarga'

function Huella($f) { (Get-FileHash -LiteralPath $f -Algorithm SHA256).Hash.ToLower() }
# (a curl se le da solo el nombre, sin la carpeta: el que trae Windows no entiende todas las letras de una ruta.
#  No puede llamarse «Curl»: en PowerShell 5.1 ese nombre ya es otro comando)
function ConCurl($opciones, $url, $f) { Push-Location -LiteralPath (Split-Path -Parent $f); try { & curl.exe @opciones -o (Split-Path -Leaf $f) $url } finally { Pop-Location } }
function Bajar($url, $f, $sha) {
  if ((Test-Path -LiteralPath $f) -and (Huella $f) -eq $sha) { return }
  for ($i = 1; $i -le 3; $i++) {
    ConCurl @('-fL', '--retry', '3', '-C', '-', '-#') $url $f
    if ((Test-Path -LiteralPath $f) -and (Huella $f) -eq $sha) { return }
    Remove-Item -LiteralPath $f -Force -ErrorAction SilentlyContinue
  }
  throw "No se pudo descargar bien $(Split-Path -Leaf $f). Revisa tu internet y vuelve a abrir este instalador."
}
# Si bajaste la carpeta completa de GitHub, usa los archivos que ya están; si no, los descarga
function Traer($ruta, $sha) {
  $local = Join-Path $aqui $ruta
  if ((Test-Path -LiteralPath $local) -and (Huella $local) -eq $sha) { return $local }
  $f = Join-Path $tmp (Split-Path -Leaf $ruta); Write-Host "  $(Split-Path -Leaf $ruta)"
  Bajar ($sitio + $ruta) $f $sha | Out-Null; return $f
}
function Unir($partes, $destino, $sha) {
  $s = [IO.File]::Create($destino)
  try { foreach ($p in $partes) { $e = [IO.File]::OpenRead($p); try { $e.CopyTo($s, 4194304) } finally { $e.Dispose() } } } finally { $s.Dispose() }
  if ((Huella $destino) -ne $sha) { throw "El archivo $(Split-Path -Leaf $destino) quedó dañado al unirlo. Vuelve a abrir este instalador." }
}

try {
  Write-Host ''; Write-Host "  PANELGLINT - instalación completa"; Write-Host "  Carpeta: $casa"; Write-Host ''
  $prog = Join-Path $casa 'Programa'; $inst = Join-Path $casa 'Instalador'; $exe = Join-Path $prog 'PanelGlint.exe'; $exeAntes = Join-Path $prog 'Lumina Studio.exe'
  if ((Test-Path -LiteralPath $exeAntes) -and -not (Test-Path -LiteralPath $exe)) { $exe = $exeAntes }
  if (Get-Process -Name 'PanelGlint', 'Lumina Studio' -ErrorAction SilentlyContinue) { throw 'PanelGlint está abierto. Ciérralo y vuelve a abrir este instalador.' }
  foreach ($d in $casa, $tmp, $prog, $inst, (Join-Path $inst 'actualizaciones'), (Join-Path $casa 'Proyectos'), (Join-Path $casa 'Documentacion')) { New-Item -ItemType Directory -Force -Path $d | Out-Null }
  $lista = Join-Path $tmp 'ultima.json'; ConCurl @('-fsSL', '--retry', '3') ($sitio + 'ultima.json') $lista
  if ($LASTEXITCODE -ne 0) { throw 'No se pudo conectar con GitHub. Revisa tu internet.' }
  $u = [IO.File]::ReadAllText($lista) | ConvertFrom-Json
  if ($completa -and -not $u.completa.version) { throw 'La versión completa no está disponible ahora. Usa la liviana e instala ESP-IDF desde la app.' }
  if ($completa -and (New-Object IO.DriveInfo ([IO.Path]::GetPathRoot($casa))).AvailableFreeSpace -lt $u.completa.libresGB * 1GB) { throw "La versión completa necesita al menos $($u.completa.libresGB) GB libres en el disco." }

  if (-not ((Test-Path -LiteralPath $exe) -and (Test-Path -LiteralPath (Join-Path (Join-Path $prog 'resources') 'app.asar')))) {
    Write-Host '1. Descargando el programa (unos 150 MB)...'
    $partes = @($u.base.partes | ForEach-Object { Traer $_.archivo $_.sha256 })
    $zip = Join-Path $tmp 'programa.zip'; Unir $partes $zip $u.base.sha256
    Write-Host '   Instalando...'; Expand-Archive -Force -LiteralPath $zip -DestinationPath $prog
  } else { Write-Host '1. El programa ya estaba instalado: solo se actualiza.' }

  Write-Host "2. Poniendo la versión $($u.version)..."
  $gz = Traer $u.app.archivo $u.app.sha256_gz
  $asar = Join-Path $tmp 'app.asar'
  $e = [IO.File]::OpenRead($gz); $s = [IO.File]::Create($asar); $g = New-Object IO.Compression.GZipStream($e, [IO.Compression.CompressionMode]::Decompress)
  try { $g.CopyTo($s) } finally { $g.Dispose(); $s.Dispose(); $e.Dispose() }
  if ((Huella $asar) -ne $u.app.sha256) { throw 'La actualización quedó dañada. Vuelve a abrir este instalador.' }
  Move-Item -Force -LiteralPath $asar -Destination (Join-Path (Join-Path $prog 'resources') 'app.asar')
  foreach ($d in $u.documentos) { Copy-Item -Force -LiteralPath (Traer $d.archivo $d.sha256) -Destination (Join-Path (Join-Path $casa 'Documentacion') $d.nombre) }

  # Completa: además instala ESP-IDF con el instalador oficial de Espressif (EIM), igual que el botón «Instalar ESP-IDF» de la app
  $falta = ''
  if ($completa) {
    try {
      Write-Host "3. Instalando ESP-IDF $($u.completa.version) con el instalador oficial de Espressif."
      Write-Host '   Descarga unos 2-3 GB y puede tardar entre 15 y 40 minutos. No cierres esta ventana.'
      Write-Host '   Si Windows pide permiso para instalar Git o Python, acéptalo.'
      $herr = Join-Path $(if (Test-Path -LiteralPath (Join-Path $env:APPDATA 'Lumina Studio')) { Join-Path $env:APPDATA 'Lumina Studio' } else { Join-Path $env:APPDATA 'PanelGlint' }) 'herramientas'; New-Item -ItemType Directory -Force -Path $herr | Out-Null
      $eim = Join-Path $herr 'eim.exe'
      if (-not (Test-Path -LiteralPath $eim)) { Copy-Item -LiteralPath (Traer $u.completa.eim.archivo $u.completa.eim.sha256) -Destination $eim }
      $env:PYTHONIOENCODING = 'utf-8'
      function IdfListo { $ErrorActionPreference = 'Continue'; ((& $eim run 'idf.py --version' $u.completa.version 2>$null) -join ' ') -match 'v\d' }
      if (IdfListo) { Write-Host '   ESP-IDF ya estaba instalado.' }
      else {
        & $eim install -i $u.completa.version -t all -p $u.completa.ruta -a true --cleanup true | Out-Host
        if (-not (IdfListo)) { throw 'la instalación no terminó' }
      }
    } catch { $falta = $_.Exception.Message }
  }
  if ($env:OS -eq 'Windows_NT' -and -not $env:LUMINA_DESTINO) {
    $w = New-Object -ComObject WScript.Shell
    foreach ($l in (Join-Path ([Environment]::GetFolderPath('Desktop')) 'PanelGlint.lnk'), (Join-Path $casa 'PanelGlint.lnk')) {
      $a = $w.CreateShortcut($l); $a.TargetPath = $exe; $a.WorkingDirectory = $prog; $a.IconLocation = "$exe,0"; $a.Save()
    }
    Start-Process -FilePath $exe
  }
  Remove-Item -LiteralPath $tmp -Recurse -Force -ErrorAction SilentlyContinue
  Write-Host ''; Write-Host "  Listo: PanelGlint $($u.version) quedó instalado." -ForegroundColor Green
  if ($falta) { Write-Host "  Falta ESP-IDF ($falta). Abre este instalador otra vez, o en la app usa Programa > Instalar ESP-IDF." -ForegroundColor Yellow }
  elseif ($completa) { Write-Host '  ESP-IDF también quedó instalado: ya puedes programar placas ESP32.' -ForegroundColor Green }
} catch { Write-Host ''; Write-Host "  No se pudo instalar: $($_.Exception.Message)" -ForegroundColor Red }
