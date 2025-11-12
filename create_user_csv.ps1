Connect-Entra -Scopes 'User.ReadWrite.All'
$PasswordProfile = New-Object -TypeName Microsoft.Open.AzureAD.Model.PasswordProfile
$PasswordProfile.Password = 'Unmdpsimpleetachangerilovesaussages1!'
$PasswordProfile.ForceChangePasswordNextLogin = $true

$NewUsers = import-csv -Path 'C:\saucisse.csv'
ForEach ($user in $NewUsers) {
    New-EntraUser -UserPrincipalName $user.'EmailAddress' -DisplayName $user.'DisplayName' - GivenName $user.'FirstName' -Surname $user.'LastName' -Department $user.'Department' -MailNickname $user.'MailNickname' -AccountEnabled $true -PasswordProfile $passwordProfile
}