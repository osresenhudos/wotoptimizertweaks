<#!
WOT - WOT Optimization Toolkit
AGPL-3.0-or-later

Safe-by-default CLI skeleton. Dry-run is the default.
#>

[CmdletBinding()]
param(
  [Parameter(Position = 0)]
  [ValidateSet('list', 'preview', 'apply', 'undo', 'status')]
  [string]$Command = 'list',

  [Parameter(Position = 1)]
  [string]$ActionId,

  [switch]$Force
)

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

$WotRoot = if ($env:ProgramData) { Join-Path $env:ProgramData 'WOT' } else { Join-Path $HOME '.local/share/wot' }
$LogDir  = Join-Path $WotRoot 'logs'
$BakDir  = Join-Path $WotRoot 'backups'
New-Item -ItemType Directory -Force -Path $LogDir, $BakDir | Out-Null

function Write-WotLog([string]$Message) {
  $line = "{0} {1}" -f (Get-Date -Format o), $Message
  $line | Tee-Object -FilePath (Join-Path $LogDir 'wot.log') -Append
}

# Action registry (MVP placeholders). Each action must implement Preview/Apply/Undo/Status.
$Actions = @(
  @{
    Id='diag.system'; Name='Diagnóstico do sistema'; Risk='low'; Reversible=$false
    Preview = { 'Mostra CPU, GPU, RAM, disco via CIM/WMI (somente leitura).' }
    Status  = { 'Disponível.' }
    Apply   = { throw 'Ação somente leitura; use preview/status.' }
    Undo    = { throw 'Ação somente leitura.' }
  }
  @{
    Id='clean.dns'; Name='Limpar cache DNS'; Risk='low'; Reversible=$false
    Preview = { 'Executará: ipconfig /flushdns' }
    Status  = { 'Disponível.' }
    Apply   = {
      if (-not $Force) { throw 'Use -Force para aplicar. Dry-run por padrão.' }
      ipconfig /flushdns | Out-String | Write-WotLog
      'Cache DNS limpo.'
    }
    Undo    = { throw 'Não aplicável.' }
  }
)

function Get-Action([string]$Id) {
  $a = $Actions | Where-Object { $_.Id -eq $Id } | Select-Object -First 1
  if (-not $a) { throw "Ação não encontrada: $Id" }
  $a
}

switch ($Command) {
  'list' {
    $Actions | ForEach-Object {
      [pscustomobject]@{ id=$_.Id; name=$_.Name; risk=$_.Risk; reversible=$_.Reversible }
    } | Format-Table -AutoSize
  }
  'preview' { & (Get-Action $ActionId).Preview }
  'status'  { & (Get-Action $ActionId).Status }
  'apply'   { & (Get-Action $ActionId).Apply }
  'undo'    { & (Get-Action $ActionId).Undo }
}
