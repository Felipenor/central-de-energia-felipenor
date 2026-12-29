# Cria somente um atalho na área de trabalho. Não realiza ações de energia.
param([switch]$Verificar)
$ErrorActionPreference = 'Stop'
$menu = Join-Path $PSScriptRoot 'Menu-Energia-Felipenor.ps1'
if (-not (Test-Path -LiteralPath $menu -PathType Leaf)) {
    throw 'Mantenha este arquivo na mesma pasta do Menu-Energia-Felipenor.ps1.'
}
$desktop = [Environment]::GetFolderPath('DesktopDirectory')
$path = Join-Path $desktop 'Central de Energia Felipenor.lnk'
$target = Join-Path $env:SystemRoot 'System32\WindowsPowerShell\v1.0\powershell.exe'
if ($Verificar) {
    Write-Output 'Verificação concluída. Nenhum atalho ou ação de energia foi executado.'
    return
}
if (Test-Path -LiteralPath $path) {
    throw 'Já existe um atalho com esse nome. Renomeie o existente antes de criar outro.'
}
$ws = New-Object -ComObject WScript.Shell
$lnk = $ws.CreateShortcut($path)
$lnk.TargetPath = $target
$lnk.Arguments = '-NoProfile -WindowStyle Hidden -File "' + $menu + '"'
$lnk.WorkingDirectory = $PSScriptRoot
$lnk.WindowStyle = 7
$lnk.Description = 'Central de Energia Felipenor: confirme antes de desligar, reiniciar, suspender ou bloquear.'
$lnk.Save()
Write-Output 'Atalho criado na área de trabalho.'
