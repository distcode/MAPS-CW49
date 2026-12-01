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
} 

$usr = [UserInfo]::new()
$usr.samAccountName = 'Ali'
$usr.Department = 'Lager'
$usr
$usr.ChangeDepartment('Produktion')