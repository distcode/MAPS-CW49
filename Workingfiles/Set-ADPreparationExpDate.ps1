<#
.SYNOPSIS
    Sets account expiration dates for the Sales users of dist.loc.

.DESCRIPTION
    All users and dates are hardcoded below. Nothing is read from a CSV file
    and group memberships are not queried at runtime.

    Covered: all users in OU=Sales and OU=Online,OU=Sales that are not a
    member of a manager group (managers Charles, Selma, Ernest and Agatha
    are left out).
      - 3 users (about 20 %) : end of 31.12.2026
      - 5 users (about 30 %) : end of 28.02.2027
      - 8 users (the rest)   : end of 31.03.2027

    Note on the date: Active Directory expires an account at the exact
    moment stored. To keep an account valid for the whole last day of the
    month, the expiration is set to 00:00 of the following day. ADUC then
    shows "End of: <last day of month>".

    Requirements:
    - ActiveDirectory module (RSAT)
    - The user accounts must already exist.

.EXAMPLE
    .\Set-ADPreparationExpDate.ps1
.EXAMPLE
    .\Set-ADPreparationExpDate.ps1 -WhatIf
#>
[CmdletBinding(SupportsShouldProcess)]
param()

Import-Module ActiveDirectory -ErrorAction Stop

# Last day of month = 00:00 of the first day of the following month
$Expirations = @(
    @{
        Label   = '31.12.2026'
        Expires = [datetime]::new(2027, 1, 1)
        Users   = @('Anton', 'Oscar', 'George')
    }
    @{
        Label   = '28.02.2027'
        Expires = [datetime]::new(2027, 3, 1)
        Users   = @('Leo', 'Jane', 'Edith', 'Marcel', 'Emily')
    }
    @{
        Label   = '31.03.2027'
        Expires = [datetime]::new(2027, 4, 1)
        Users   = @('Victor', 'Charlotte', 'Sigrid', 'James', 'Albert', 'Virginia', 'Toni', 'Marina')
    }
)

$result = foreach ($e in $Expirations) {
    foreach ($u in $e.Users) {
        if ($PSCmdlet.ShouldProcess($u, "Set account expiration to end of $($e.Label)")) {
            try {
                Set-ADAccountExpiration -Identity $u -DateTime $e.Expires -ErrorAction Stop
                $status = 'OK'
            }
            catch {
                Write-Warning "Could not set expiration for '$u': $($_.Exception.Message)"
                $status = 'Error'
            }
        }
        else {
            $status = 'WhatIf'
        }
        [pscustomobject]@{
            SamAccountName = $u
            ExpiresEndOf   = $e.Label
            Status         = $status
        }
    }
}

$result | Format-Table -AutoSize
