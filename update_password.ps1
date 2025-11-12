Connect-Entra -Scopes 'Directory.AccessAsUser.All'
$newPassword = 'nvxmdpsimpleetachangerilovesaussages2!'
$securePassword = ConvertTo-SecureString $newPassword -AsPlainText -Force
Set-EntraUserPasswordProfile -UserId 'User@domaine.com' -Password $securePassword