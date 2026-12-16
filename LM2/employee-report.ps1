$employees = Import-Csv .\employees-1.csv

$report = ForEach ($employee in $employees) {
    $employee | Select-Object FirstName, LastName, Department, Location 
}


$report | Tee-Object -Path .\employee-report.csv 