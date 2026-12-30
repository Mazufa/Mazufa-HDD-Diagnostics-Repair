# Read-only Windows Storage inventory. No scan authorization is inferred.
function Get-MazufaInventory {
    [CmdletBinding()]
    param()
    $disks = @(Get-Disk -ErrorAction Stop)
    $physical = @(Get-PhysicalDisk -ErrorAction Stop)
    $pools = @(Get-StoragePool -IsPrimordial $false -ErrorAction Stop)
    $membership = @(foreach ($pool in $pools) {
        [pscustomobject]@{
            Pool = $pool
            Members = @(Get-PhysicalDisk -StoragePool $pool -ErrorAction Stop)
            VirtualDisks = @(Get-VirtualDisk -StoragePool $pool -ErrorAction Stop)
        }
    })
    [pscustomobject]@{
        Disks = $disks; PhysicalDisks = $physical; Pools = $membership
        Partitions = @(Get-Partition -ErrorAction Stop)
        Volumes = @(Get-Volume -ErrorAction Stop)
    }
}
function Find-MazufaDiskIdentity {
    param([Parameter(Mandatory)][object[]]$Candidates,[Parameter(Mandatory)][string]$Serial,[Parameter(Mandatory)][long]$Size)
    if ([string]::IsNullOrWhiteSpace($Serial) -or $Size -le 0) { throw 'Missing identity' }
    $matches = @($Candidates | Where-Object { $_.SerialNumber -and $_.SerialNumber.Trim() -ceq $Serial.Trim() -and $_.Size -eq $Size })
    if ($matches.Count -ne 1) { throw 'Missing or ambiguous identity' }
    $matches[0]
}
Export-ModuleMember -Function Get-MazufaInventory,Find-MazufaDiskIdentity
