$users = Get-ADUser -Filter * -Properties GivenName,Surname,Name,SamAccountName,Department,EmailAddress,OfficePhone,CanonicalName -server "172.16.0.5"

ForEach ($user in $users) {
    Write-Output "Processing user: $($user.SamAccountName)"
    $firstname = $user.GivenName
    $lastname = $user.Surname
    $samaccountname = $user.SamAccountName
    $department = $user.Department
    $email = $user.EmailAddress
    $officephone = $user.OfficePhone
    $ouname = ($user.CanonicalName -split "/")[-2]

    If ([string]::IsNullOrEmpty($officephone) -or $officephone -notlike "*") {
        Write-Output "Office Phone not detected for user: $samaccountname. Setting default office phone."
        Set-ADUser -Identity "$samaccountname" -OfficePhone "920-555-5555" -Server "172.16.0.5"
        
    }
    If ([string]::IsNullOrEmpty($email) -or $email -notlike "*") {
        Write-Output "Email Address not detected for user: $samaccountname. Setting default email address."
        Set-ADUser -Identity "$samaccountname" -EmailAddress "$firstname.$lastname@nwtc.local"-Server "172.16.0.5"    
    }
    If ([string]::IsNullOrEmpty($department) -or $department -notlike "*") {
        Write-Output "Department not detected for user: $samaccountname. Setting default department."
        Set-ADUser -Identity "$samaccountname" -Department "$ouname"-Server "172.16.0.5"
    }
}