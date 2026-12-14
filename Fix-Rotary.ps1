[CmdletBinding()]
param(
    [Parameter(Mandatory = $true)][string]$DriverPath,
    [switch]$Apply
)

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

$homeDir = Get-Item -LiteralPath $DriverPath -Force
if (!$homeDir.PSIsContainer -or ($homeDir.Attributes -band [IO.FileAttributes]::ReparsePoint)) {
    throw 'Choose the extracted FeiMa_Driver directory, not a shortcut or link.'
}
$deviceDir = Get-Item -LiteralPath (Join-Path $homeDir.FullName 'device') -Force
$config = Get-Item -LiteralPath (Join-Path $deviceDir.FullName 'F_K6.json') -Force
if (!$deviceDir.PSIsContainer -or $config.PSIsContainer -or
    ($deviceDir.Attributes -band [IO.FileAttributes]::ReparsePoint) -or
    ($config.Attributes -band [IO.FileAttributes]::ReparsePoint)) {
    throw 'The device folder and F_K6.json must be ordinary local paths.'
}

$file = $config.FullName
$originalHash = (Get-FileHash -LiteralPath $file -Algorithm SHA256).Hash
$data = [IO.File]::ReadAllText($file) | ConvertFrom-Json
$info = $data.KeyboardInfo
if ($info.Model -cne 'F_K6' -or $info.Vid -ine '6D80' -or $info.Pid -ine 'DC81') {
    throw 'Unsupported device. Expected FeiMa F_K6, USB VID 6D80 / PID DC81.'
}
if (@($data.BtnInfo).Count -ne 9) {
    throw 'Unexpected F_K6 layout. No changes were made.'
}

$byKey = @{}
foreach ($button in $data.BtnInfo) {
    $key = switch -Regex ([string]$button.name) {
        '^([1-6])(?:\r?\n|$)' { $Matches[1]; break }
        '^K1_Press$'          { 'press'; break }
        '(?:^|_)CCW1$'        { 'ccw'; break }
        '(?:^|_)CW1$'         { 'cw'; break }
        default              { throw 'Unexpected key label. No changes were made.' }
    }
    if ($byKey.ContainsKey($key)) { throw 'Duplicate key label. No changes were made.' }
    $byKey[$key] = $button
}
if ($byKey.Count -ne 9) { throw 'Missing key or rotary control.' }

$before = $data | ConvertTo-Json -Depth 40 -Compress
foreach ($spec in @(
    @{ Key = 'press'; Column = 0; Usage = 226; Y = 1.75 },
    @{ Key = 'cw';    Column = 1; Usage = 233; Y = 1.25 },
    @{ Key = 'ccw';   Column = 2; Usage = 234; Y = 2.25 }
)) {
    $button = $byKey[$spec.Key]
    $button.row = 2
    $button.col = [int]$spec.Column
    $button.y = [double]$spec.Y
    $button.fnUsage0 = [int]$spec.Usage
    $button.usage0 = [int]$spec.Usage
    $button.fnUsage1 = 0
    $button.usage1 = 0
    $button.fnUsagePage = 3
    $button.usagePage = 3
}
$data.BtnInfo = @('1', '2', '3', 'press', 'ccw', '4', '5', '6', 'cw') | ForEach-Object { $byKey[$_] }

$after = $data | ConvertTo-Json -Depth 40 -Compress
if ($before -ceq $after) {
    Write-Output 'F_K6 mapping already matches the fix. Nothing changed.'
    return
}
if (!$Apply) {
    Write-Output 'F_K6 matches. The rotary mapping can be fixed. Add -Apply to write F_K6.json.'
    return
}

$backup = "$file.rotary-fix.bak"
if ([IO.File]::Exists($backup)) { throw 'Backup already exists. Keep or rename it before applying again.' }
$temporary = Join-Path $deviceDir.FullName ('.F_K6-' + [guid]::NewGuid().ToString('N') + '.tmp')
try {
    $utf8 = New-Object Text.UTF8Encoding($false)
    [IO.File]::WriteAllText($temporary, (($data | ConvertTo-Json -Depth 40) + [Environment]::NewLine), $utf8)
    if ((Get-FileHash -LiteralPath $file -Algorithm SHA256).Hash -cne $originalHash) {
        throw 'F_K6.json changed during the check. Close FeiMa Driver and try again.'
    }
    [IO.File]::Replace($temporary, $file, $backup)
} finally {
    if ([IO.File]::Exists($temporary)) { [IO.File]::Delete($temporary) }
}
Write-Output 'Patched F_K6.json. Original saved as F_K6.json.rotary-fix.bak.'
