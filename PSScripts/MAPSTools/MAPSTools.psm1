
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
    
    [int]GroupMemberShips() {
        $result = (Get-ADPrincipalGroupMembership -Identity $this.samAccountName).count
        return $result
    } 

}

function Write-Hello {


    param (
        [string]$Name = $env:USERNAME,

        [ValidateSet('Stmk','Wien')]
        [string]$Bland = 'Stmk'
    )

    switch ($Bland) {

        'Stmk' {
            Write-Host "Servus $Name!" -ForegroundColor White -BackgroundColor DarkGreen
            break
        }
        
        'Wien' {
            Write-Host "Servus $Name!" -ForegroundColor White -BackgroundColor DarkRed
            break
        }

        default {
            Write-Host "Servus $Name!"
        }
    }
}

function Get-ADUserStatistic {
    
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

    return $Users
}

. $PSScriptRoot\Write-Goodbye.ps1

New-Alias -Name sos -Value Get-Help

$MAPSCourse = 'CW49'

Export-ModuleMember -Alias sos
Export-ModuleMember -Variable MAPSCourse
Export-ModuleMember -Function *

[psobject].Assembly.GetType('System.Management.Automation.TypeAccelerators')::Add('UserInfo',[UserInfo])