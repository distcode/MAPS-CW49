class UserInfo {

    [string]$samAccountName
    [string]$FirstName
    [string]$LastName
    [string]$Department

    [datetime]$HireDate

    [timespan]DurationOfEmployment() {
        
        $result = (Get-Date).Date - $this.HireDate
        return $result
    }

    ChangeDepartment([string]$newDepartment) {

        $this.Department = $newDepartment

    }

    UserInfo() {
        $this.Department = 'Versandabteilung'
    }

    UserInfo($samaccountname) {
        $this.samAccountName = $samaccountname
        $this.Department = 'Versandabteilung'
    }
} 

$users = @()

$usr1 = [UserInfo]::new('Ali')
$usr1.LastName = 'Gator'
$users += $usr1

$usr2 = [UserInfo]::new('Venti')
$usr2.LastName = 'Lator'
$users += $usr2

$usr3 = [UserInfo]::new('Frank')
$usr3.LastName = 'Reich'
$users += $usr3

$users | Format-Table
