Get-ADUser -server 172.16.0.5 -Filter 'Department -notlike "*" -or EmailAddress -notlike "*" -or OfficePhone -notlike "*"' `
    -Properties Department, EmailAddress, OfficePhone |
    Select-Object SamAccountName, Name, Department, EmailAddress, OfficePhone`
    | Export-Csv -Path .\incomplete-users.csv