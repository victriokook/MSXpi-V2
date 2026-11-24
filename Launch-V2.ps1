param(
    [Parameter(Mandatory=$true)][string]$InstallRoot,
    [Parameter(Mandatory=$true)][string]$UsbRoot,
    [ValidateSet(64,128)][int]$MainRamKiB = 64,
    [switch]$UnexpandedRom1,
    [switch]$CheckOnly
)
$ErrorActionPreference = 'Stop'
$installation = (Resolve-Path -LiteralPath $InstallRoot).Path
$usbPath = (Resolve-Path -LiteralPath $UsbRoot).Path
$requiredFiles = @(
    'start-direct.ps1','openmsx-direct.tcl','yrm55-timerb.tcl','bramble_media.py',
    'share/extensions/msxpi_direct_usb.xml',
    'build/openmsx-disk-layout-fix/openmsx.exe',
    'build/openmsx-disk-layout-fix/bramble_windows.dll',
    'build/openmsx-disk-layout-fix/standalone-gm-bramble.elf',
    'build/msx-audio-menu/msxpi-menu-v2.rom',
    'upstream/MSXpi_typeA/disk/disk.bin'
)
$missing = @($requiredFiles | Where-Object { !(Test-Path -LiteralPath (Join-Path $installation $_) -PathType Leaf) })
if (!(Get-Command python -ErrorAction SilentlyContinue)) { $missing += 'Python 3 (python command)' }
if (!(Test-Path -LiteralPath 'C:/Program Files/openMSX/share/machines/Sanyo_PHC-23J.xml')) {
    $missing += 'Standard openMSX shared data in C:/Program Files/openMSX/share'
}
if (!(Test-Path -LiteralPath (Join-Path $usbPath 'MSXPI') -PathType Container)) { $missing += 'USB: MSXPI folder' }
$report = [pscustomobject]@{ Ready = ($missing.Count -eq 0); Missing = $missing; MainRamKiB = $MainRamKiB }
if ($CheckOnly) { return $report }
if ($missing.Count) { throw ('Required files are missing: ' + ($missing -join '; ')) }
if ($MainRamKiB -eq 128) {
    $launcher = [IO.File]::ReadAllText((Join-Path $installation 'start-direct.ps1'))
    if ($launcher.Contains('<size>128</size>$1</MemoryMapper>')) {
        throw 'Apply Update-V2Launcher.ps1 before using the old launcher with 128 KiB.'
    }
}
& (Join-Path $installation 'start-direct.ps1') -UsbRoot $usbPath -MainRamKiB $MainRamKiB -UnexpandedRom1:$UnexpandedRom1
