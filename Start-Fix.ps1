
[CmdletBinding()]
param(
    [string]$DriverPath,
    [ValidateSet('F_K6', 'F_K16HUB')][string]$Model,
    [switch]$Apply
)

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'
$core = Join-Path $PSScriptRoot 'Fix-Rotary.ps1'

# Optional explicit inputs make the launcher usable without a dialog.
if ($DriverPath -or $Model -or $Apply) {
    if (!$DriverPath -or !$Model) { throw 'Specify both -DriverPath and -Model.' }
    & $core -DriverPath $DriverPath -Model $Model -Apply:$Apply
    return
}

Add-Type -AssemblyName System.Windows.Forms
Add-Type -AssemblyName System.Drawing
[Windows.Forms.Application]::EnableVisualStyles()
$title = 'FeiMa Driver Rotary Fix'

try {
    $form = New-Object Windows.Forms.Form
    $form.Text = $title
    $form.ClientSize = New-Object Drawing.Size(405, 105)
    $form.StartPosition = 'CenterScreen'
    $form.FormBorderStyle = 'FixedDialog'
    $form.MaximizeBox = $false
    $form.MinimizeBox = $false

    $label = New-Object Windows.Forms.Label
    $label.Text = 'Select the model shown in the configuration or Device Manager.'
    $label.Location = New-Object Drawing.Point(12, 14)
    $label.Size = New-Object Drawing.Size(375, 30)
    $first = New-Object Windows.Forms.Button
    $first.Text = 'F_K6 (6D80:DC81)'
    $first.Location = New-Object Drawing.Point(12, 53)
    $first.Size = New-Object Drawing.Size(180, 32)
    $first.DialogResult = [Windows.Forms.DialogResult]::Yes
    $second = New-Object Windows.Forms.Button
    $second.Text = 'F_K16HUB (6D83:DC85)'
    $second.Location = New-Object Drawing.Point(201, 53)
    $second.Size = New-Object Drawing.Size(190, 32)
    $second.DialogResult = [Windows.Forms.DialogResult]::No
    $form.Controls.AddRange(@($label, $first, $second))
    try { $choice = $form.ShowDialog() } finally { $form.Dispose() }
    $modelName = switch ($choice) {
        'Yes' { 'F_K6' }
        'No'  { 'F_K16HUB' }
        default { return }
    }

    $picker = New-Object Windows.Forms.FolderBrowserDialog
    $picker.Description = 'Select the extracted FeiMa_Driver folder (the one containing the device folder).'
    $picker.ShowNewFolderButton = $false
    try {
        if ($picker.ShowDialog() -ne [Windows.Forms.DialogResult]::OK) { return }
        $folder = $picker.SelectedPath
    } finally { $picker.Dispose() }

    $preview = (& $core -DriverPath $folder -Model $modelName) -join [Environment]::NewLine
    if ($preview -like '*already matches*') {
        [void][Windows.Forms.MessageBox]::Show($preview, $title)
        return
    }

    $action = if ($modelName -eq 'F_K6') { 'Fix the rotary mapping.' } else { 'Correct the second knob labels only.' }
    $confirm = "$action" + [Environment]::NewLine + [Environment]::NewLine +
        "Folder: $folder" + [Environment]::NewLine +
        "File: device\$modelName.json" + [Environment]::NewLine +
        'A backup will be created. Close FeiMa Driver before continuing.'
    $answer = [Windows.Forms.MessageBox]::Show($confirm, $title, 'OKCancel', 'Question', 'Button2')
    if ($answer -ne [Windows.Forms.DialogResult]::OK) { return }
    $result = (& $core -DriverPath $folder -Model $modelName -Apply) -join [Environment]::NewLine
    [void][Windows.Forms.MessageBox]::Show($result, $title)
} catch {
    [void][Windows.Forms.MessageBox]::Show($_.Exception.Message, $title, 'OK', 'Error')
    exit 1
}
