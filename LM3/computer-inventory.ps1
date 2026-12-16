Get-ADComputer -filter * -Properties CanonicalName -server 172.16.0.5 | Select-Object Name, CanonicalName`
| Export-Csv -Path ./computer-inventory.csv
