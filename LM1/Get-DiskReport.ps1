<#
.SYNOPSIS
    Retrieves disk report information from a specified computer.
.DESCRIPTION
    This function gets information about logical disks on a specified computer.
.PARAMETER ComputerName
    The name of the computer from which to retrieve disk information.
.EXAMPLE
    PS C:\> Get-DiskReport -ComputerName localhost
#> 
function Get-DiskReport {
        param (
            [string]$ComputerName

        )
        Get-CimInstance Win32_LogicalDisk -ComputerName $ComputerName | select-object PSComputerName, DeviceID, Size, FreeSpace

    }

    Get-DiskReport -ComputerName localhost