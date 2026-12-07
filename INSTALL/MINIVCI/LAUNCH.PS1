# M.U.T.-III SE + Mini VCI launcher (PowerShell 2.0 safe).
# MUT checks its files at start, so it starts with its own DLL.
# Once the main menu is up, the J2534 shim goes in. On exit the original goes back.
$common = 'C:\MUTSW_SE\MUT3_SE\System\Common'
$dll    = Join-Path $common 'MutVciPassThru.dll'
$orig   = "$dll.orig"
$shim   = "$dll.j2534"

function Set-Dll($src) {
    for ($i = 0; $i -lt 30; $i++) {
        try { Copy-Item $src $dll -Force -ErrorAction Stop; return $true } catch { Start-Sleep 1 }
    }
    return $false
}
function Get-Mut { Get-Process -Name MUT3_SE -ErrorAction SilentlyContinue }

if (Get-Mut) { exit }
if (!(Test-Path $orig) -or !(Test-Path $shim)) { exit }
Set-Dll $orig | Out-Null

$launcher = 'C:\MUTSW_SE\MUT3_SE\Temp\MUT3_Launcher.exe'
if (Test-Path $launcher) { $exe = $launcher } else { $exe = Join-Path $common 'MUT3_SE.exe' }
Start-Process -FilePath $exe -WorkingDirectory $common

# Wait up to 5 min for the main window.
$deadline = (Get-Date).AddMinutes(5)
$up = $false
while ((Get-Date) -lt $deadline) {
    Start-Sleep 1
    if (Get-Mut | Where-Object { $_.MainWindowTitle -like '*MUT3-SE*' }) { $up = $true; break }
}
if (-not $up) { exit }

Start-Sleep 4
Set-Dll $shim | Out-Null

while (Get-Mut) { Start-Sleep 2 }
Set-Dll $orig | Out-Null
