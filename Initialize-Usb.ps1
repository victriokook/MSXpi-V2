param([Parameter(Mandatory=$true)][string]$UsbRoot)
$ErrorActionPreference = 'Stop'
$targetRoot = (Resolve-Path -LiteralPath $UsbRoot).Path
foreach ($name in @('MSX1ROM','MSX2ROM','ROM','MSX1DSK','MSX2DSK','DISK','BIOS','SOUNDFONT','SAVE','APPS')) {
    New-Item -ItemType Directory -Path (Join-Path $targetRoot ('MSXPI/' + $name)) -Force | Out-Null
}
Write-Output 'MSXPI folders are ready. Existing files have not been replaced.'
