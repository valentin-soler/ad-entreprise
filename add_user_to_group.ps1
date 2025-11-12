$group = Get-EntraGroup -Filter "displayName eq 'Vaisseau Amiral'"
$user = Get-EntraUser -UserId 'valentin.soler@laplateforme.io'
Add-EntraGroupMember -GroupId $group.Id -MemberId $user.Id