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

[Flags()]
enum EmployeeType {
    Manager = 1
    Worker = 2
    BoardMember = 4
}

[EmployeeType]$usr = 'Worker','Manager'
$usr