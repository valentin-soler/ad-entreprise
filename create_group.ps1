Connect-Entra -Scopes 'Group.ReadWrite.All'
$groupParams = @{
    DisplayName = 'LE BATAILLON DEXPLORATION'
    MailEnabled = $false
    SecurityEnabled = $true
    MailNickName = 'NotSet'
}
New-EntraGroup @groupParams