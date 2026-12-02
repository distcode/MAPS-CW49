class UserInfo {

    [string]$samAccountName
    [string]$FirstName
    [string]$LastName
    [string]$UPN
    [datetime]$ExpirationDate

    [int]DaysLeftForSignIn() {
        
        if ( $this.ExpirationDate.Year -eq 1 ) {
            return -1
        }
        else {
            $result = ($this.ExpirationDate - (Get-Date).Date).Days
            return $result
        }
    }
    <# 
    [int]$GroupMemberShips() {
        $result = 
        return $result
    } #>

}

$ADUsers = Get-ADUser -Filter * -SearchBase 'ou=Sales,dc=dist,dc=loc' -Properties AccountExpirationDate
$ADUsers += Get-ADUser -Filter * -SearchBase 'ou=it,dc=dist,dc=loc' -Properties AccountExpirationDate

$Users = @()

foreach ( $tempUser in $ADUsers ) {

    $user = [UserInfo]::new()

    $user.FirstName = $tempUser.GivenName
    $user.LastName = $tempUser.Surname
    $user.samAccountName = $tempUser.SamAccountName
    $user.UPN = $tempUser.UserPrincipalName
    if ( $tempUser.AccountExpirationDate ) {    
        $user.ExpirationDate = $tempUser.AccountExpirationDate
    }

    $Users += $user
}

foreach ($tempUser in $Users ) {

    "$($tempUser.FirstName): $($tempUser.DaysLeftForSignIn())"
}


