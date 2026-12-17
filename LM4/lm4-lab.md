Username created: jordanbennett

OU location: IT

Command used: I admittedly used multiple commands to put each piece in place one at a time here. Not the most efficient, but I wasn't thinking too clearly at the time and scrambled. Because hours had passed between now and then I neglected to document them, unfortunately. 

Number of corrected accounts: I counted 13.

Information added: Phone numbers, Emails, and Departments.

Incorrect users: sjackson10, ryoung11, rmiller13.

Incorrect departments: Unknown, ITT, Finanace

Correct Departments: IT, IT, Finance

User added: jordanbennett

User removed: svc_backup

Commands used: 

Add-AdGroupMember -Identity "VPN_users" -members jordanbennett

Remove-AdGroupMember -Identity "ServerAdmins" -member svc_backup

svc_backup

Current Membership: CN=Domain Users,CN=Users,DC=nwtc,DC=local

Action taken: None, beyond me taking their serveradmin group in the previous task.

Commands used: Get-ADPrincipalGroupMembership -Identity "svc_backup"

Reason for the change (if any): No change! I figured a backup account probably shouldn't have admin powers at all times. I'd rather go through the hassle of giving an admin role to an account when it's needed than have an account have the admin role when it's not needed.

Commands used: 

Remove-ADUser -Identity temp.employee

New-ADUser -Name former.employee -SamAccountName formeremployee

Disable-ADAccount -Identity formeremployee

