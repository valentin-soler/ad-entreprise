# Connect to Microsoft Entra
Connect-Entra -Scopes 'User.Invite.All'

#Invite the guest user
New-EntraInvitation -InvitedUserEmailAddress 'guestUser@contoso.com' -InviteRedirectUrl 'https://contoso.com' -SendInvitationMessage $true -InvitedUserDisplayName 'Guest User'