class UserInfo {

    [string]$samAccountName
    [string]$FirstName
    [string]$LastName
    [string]$Department

    [datetime]$HireDate
    [datetime]$DepartmentMovement

    [timespan]DurationOfEmployment() {
        
        $result = (Get-Date).Date - $this.HireDate
        return $result
    }

    ChangeDepartment([string]$newDepartment) {
        $this.Department = $newDepartment
        $this.DepartmentMovement = (Get-Date).Date
    }
    
    ChangeDepartment([string]$newDepartment, [datetime]$DateOfMovement) {
        $this.Department = $newDepartment
        $this.DepartmentMovement = $DateOfMovement
    }

    # Constructor
    UserInfo() {
        $this.Department = 'Versandabteilung'
    }

    UserInfo([string]$samaccountname) {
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
