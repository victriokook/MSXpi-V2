param([Parameter(Mandatory=$true)][string]$InstallRoot,[switch]$CheckOnly)
$ErrorActionPreference = 'Stop'
$launcherPath = Join-Path (Resolve-Path -LiteralPath $InstallRoot).Path 'start-direct.ps1'
$originalText = [IO.File]::ReadAllText($launcherPath)
$oldLine = @'
    $machine = $machine -replace $ramPattern, '<MemoryMapper id="Main RAM"><size>128</size>$1</MemoryMapper>'
'@
$newLines = @'
    $ramContents = ([regex]::Match($machine, $ramPattern)).Groups[1].Value
    $ramContents = [regex]::Replace($ramContents, '<size>.*?</size>', '')
    $machine = [regex]::Replace($machine, $ramPattern, ('<MemoryMapper id="Main RAM"><size>128</size>' + $ramContents + '</MemoryMapper>'))
'@
if ($originalText.Contains($newLines)) { Write-Output 'Already updated.'; return }
if (!$originalText.Contains($oldLine)) { throw 'This launcher is not a recognized version. No files were changed.' }
if ($CheckOnly) { Write-Output 'The launcher update can be applied.'; return }
$backup = $launcherPath + '.before-128k-fix'
if (Test-Path -LiteralPath $backup) { throw 'Backup already exists. Check it before applying the update.' }
[IO.File]::Copy($launcherPath, $backup, $false)
[IO.File]::WriteAllText($launcherPath, $originalText.Replace($oldLine, $newLines), [Text.UTF8Encoding]::new($false))
Write-Output 'Updated the launcher. The original file is saved beside it.'
