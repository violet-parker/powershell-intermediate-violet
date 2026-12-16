$employees = Import-Csv .\employees-1.csv

Foreach ($employee in $employees) {
    $employee | Select-Object FirstName, LastName, Department, Location
}


Write-Host ""
Write-Host "Total Employees: $($employees.Count)"