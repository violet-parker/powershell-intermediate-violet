$ADUsers = Get-ADUser -Filter * -Properties * -server 172.16.0.5 
$report = ForEach ($user in $ADUsers | Where-Object Enabled -eq $false) {
    $user  | Select-Object Name, SamAccountName, Enabled
}


$report | Tee-Object -Path .\LM3\disabled-users.csv 