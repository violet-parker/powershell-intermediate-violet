Get-CimInstance Win32_LogicalDisk -ComputerName PC01

What information the command provides:

Obtains information about the disk drive of PC01. 

How a systems administrator might use it: 

As I said earlier, it obtains information about a disk drive. So if a drive needs to be checked for its size or free space, this command would do so. 

Limitations:

Gives no reference to when the information was pulled.

Only works for PC01. 

Would need to be rewritten for a different system, or if the computername was changed. 

Get-DiskReport 

Function: Retrieves Disk Information from a computer.
Commands Used:  
function Get-DiskReport {  
    Get-CimInstance Win32_LogicalDisk 

}  
Get-DiskReport  

Expected Output:  

Provides DeviceID, DriveType, ProviderName, VolumeName, Size, and FreeSpace.  

DeviceID DriveType ProviderName VolumeName Size         FreeSpace  

-------- --------- ------------ ---------- ----         ---------  

C:       3                      Windows    136243523584 111463559168  

Parameter Name: ComputerName

Why parameters improve reusability: If the values were to change, parameters can help ensure the script does not break.

Results of Testing:

DeviceID DriveType ProviderName VolumeName Size         FreeSpace    PSComputerName  
-------- --------- ------------ ---------- ----         ---------    --------------  
C:       3                      Windows    136243523584 106893725696 localhost  


Purpose of the help section:

In a collaborative setting where multiple people will be using or editing the same script, it is good to have the foundational information of the script understood by everyone involved. The help section does this well, describing what the script does, what parameters it uses inside the script, and an example on how to use it.

