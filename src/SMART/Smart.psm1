# Windows PowerShell 5.1; pure parser, no device access.
function ConvertFrom-MazufaSmart {
    [CmdletBinding()]
    param([Parameter(Mandatory)][string]$Json,[ValidateRange(0,255)][int]$ExitCode=0)
    $j = ConvertFrom-Json -InputObject $Json -ErrorAction Stop
    if ($null -eq $j -or $j -is [array] -or $j -isnot [pscustomobject]) { throw 'Expected SMART JSON object' }
    $attributes = @($j.ata_smart_attributes.table | Where-Object { $null -ne $_ })
    $counters = [ordered]@{}
    foreach ($id in @(5,197,198,199)) {
        $matches = @($attributes | Where-Object { $_.id -eq $id })
        $value = 0L
        $counters["$id"] = $null
        if ($matches.Count -eq 1 -and $null -ne $matches[0].raw.value -and [long]::TryParse([string]$matches[0].raw.value,[ref]$value) -and $value -ge 0) {
            $counters["$id"] = $value
        }
    }
    $temperature = $null
    $t = 0
    if ($null -ne $j.temperature.current -and [int]::TryParse([string]$j.temperature.current,[ref]$t) -and $t -ge -40 -and $t -le 150) { $temperature = $t }
    $flags = @()
    $names = @('CommandLine','DeviceOpen','CommandFailed','HealthFailed','ThresholdNow','ThresholdPast','ErrorLog','SelfTestLog')
    for ($i=0; $i -lt 8; $i++) { if ($ExitCode -band (1 -shl $i)) { $flags += $names[$i] } }
    $passed = $null
    if ($j.smart_status.passed -is [bool]) { $passed = $j.smart_status.passed }
    $thermal = 'Unknown'
    if ($null -ne $temperature) {
        $thermal = 'Normal'
        if ($temperature -ge 50) { $thermal = 'Stop' } elseif ($temperature -ge 45) { $thermal = 'Warning' }
    }
    [pscustomobject]@{
        Serial = $j.serial_number; Model = $j.model_name
        Temperature = $temperature; ThermalState = $thermal; Passed = $passed
        Counters = $counters; Attributes = $attributes; ExitCode = $ExitCode
        Flags = $flags; QueryFailed = [bool]($ExitCode -band 7)
        Raw = $j
    }
}
Export-ModuleMember -Function ConvertFrom-MazufaSmart
