# Synthetic inputs only. No storage cmdlets or physical devices are invoked.
$ErrorActionPreference = 'Stop'
Import-Module (Join-Path $PSScriptRoot '../src/SMART/Smart.psm1') -Force
Import-Module (Join-Path $PSScriptRoot '../src/StorageSpaces/Inventory.psm1') -Force
function Assert($Condition,[string]$Message) { if (-not $Condition) { throw $Message } }
$r = ConvertFrom-MazufaSmart -Json '{"temperature":{"current":50},"smart_status":{"passed":true},"ata_smart_attributes":{"table":[{"id":197,"raw":{"value":14}},{"id":5,"raw":{"value":0}}]}}' -ExitCode 64
Assert ($r.ThermalState -eq 'Stop') 'Thermal stop'
Assert ($r.Counters['197'] -eq 14) 'Pending count'
Assert ($r.Counters['5'] -eq 0) 'Explicit zero'
Assert ($null -eq $r.Counters['198']) 'Missing must remain null'
Assert ($r.Flags -contains 'ErrorLog') 'Exit bit 6'
$r = ConvertFrom-MazufaSmart -Json '{}' -ExitCode 2
Assert ($r.QueryFailed -and $null -eq $r.Passed -and $r.ThermalState -eq 'Unknown') 'Missing SMART'
$r = ConvertFrom-MazufaSmart -Json '{"temperature":{"current":45}}'
Assert ($r.ThermalState -eq 'Warning') 'Thermal warning'
$failed = $false
try { ConvertFrom-MazufaSmart -Json '{' | Out-Null } catch { $failed = $true }
Assert $failed 'Invalid JSON must fail'
$d = [pscustomobject]@{SerialNumber='SYNTHETIC';Size=4000000000000L}
Assert ((Find-MazufaDiskIdentity -Candidates @($d) -Serial SYNTHETIC -Size 4000000000000L).Size -eq $d.Size) '64-bit capacity'
$failed = $false
try { Find-MazufaDiskIdentity -Candidates @($d,$d) -Serial SYNTHETIC -Size $d.Size | Out-Null } catch { $failed = $true }
Assert $failed 'Ambiguous identity must fail'
Write-Host 'Synthetic core assertions passed.'
