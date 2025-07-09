# Automated Entra ID + M365 Offboarding Orchestrator
param([Parameter(Mandatory)][string]$UserPrincipalName)
Connect-MgGraph -Scopes 'User.ReadWrite.All','Directory.AccessAsUser.All'
Update-MgUser -UserId $UserPrincipalName -AccountEnabled:$false
Revoke-MgUserSignInSession -UserId $UserPrincipalName
Write-Host "Account disabled and all active tokens revoked for $UserPrincipalName" -ForegroundColor Green
