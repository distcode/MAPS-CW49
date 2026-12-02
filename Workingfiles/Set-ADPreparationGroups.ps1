<#
.SYNOPSIS
    Creates the demo groups of dist.loc and fills their memberships.

.DESCRIPTION
    All group information (name, scope, OU, members) is hardcoded below.
    No CSV file is read at runtime.
    The script is safe to run more than once: existing groups are not
    recreated and existing memberships are skipped.

    Requirements:
    - ActiveDirectory module (RSAT)
    - The OUs and user accounts must already exist.

.EXAMPLE
    .\Set-ADPreparation.ps1
.EXAMPLE
    .\Set-ADPreparation.ps1 -WhatIf
#>
[CmdletBinding(SupportsShouldProcess)]
param()

Import-Module ActiveDirectory -ErrorAction Stop

$Groups = @(
    @{
        Name    = 'OnlineSales-Team'
        Scope   = 'Universal'
        Path    = 'OU=Online,OU=Sales,DC=dist,DC=loc'
        Members = @('Ernest', 'James', 'Marcel', 'Albert', 'George', 'Virginia', 'Emily', 'Agatha', 'Toni', 'Marina')
    }
    @{
        Name    = 'OnlineSales-Manager'
        Scope   = 'Universal'
        Path    = 'OU=Online,OU=Sales,DC=dist,DC=loc'
        Members = @('Ernest', 'Agatha')
    }
    @{
        Name    = 'Sales-EU'
        Scope   = 'Global'
        Path    = 'OU=Sales,DC=dist,DC=loc'
        Members = @('Leo', 'Anton', 'Charles', 'Victor', 'Oscar', 'Jane', 'Charlotte', 'Selma', 'Sigrid',
                    'James', 'Marcel', 'Albert', 'George', 'Virginia', 'Emily', 'Agatha', 'Marina')
    }
    @{
        Name    = 'Sales-NA'
        Scope   = 'Global'
        Path    = 'OU=Sales,DC=dist,DC=loc'
        Members = @('Edith', 'Ernest', 'Toni')
    }
    @{
        Name    = 'Sales-Asia'
        Scope   = 'Global'
        Path    = 'OU=Sales,DC=dist,DC=loc'
        Members = @()
    }
    @{
        Name    = 'Sales-Team'
        Scope   = 'Universal'
        Path    = 'OU=Sales,DC=dist,DC=loc'
        Members = @('Leo', 'Anton', 'Charles', 'Victor', 'Oscar', 'Jane', 'Charlotte', 'Edith', 'Selma', 'Sigrid')
    }
    @{
        Name    = 'Sales-Manager'
        Scope   = 'Universal'
        Path    = 'OU=Sales,DC=dist,DC=loc'
        Members = @('Charles', 'Selma')
    }
    @{
        Name    = 'IT-HelpDesk'
        Scope   = 'Universal'
        Path    = 'OU=IT,DC=dist,DC=loc'
        Members = @('Ingeborg', 'Christa')
    }
    @{
        Name    = 'IT-Admin'
        Scope   = 'Universal'
        Path    = 'OU=IT,DC=dist,DC=loc'
        Members = @('Franz', 'Thomas', 'Hermann')
    }
    @{
        Name    = 'IT-Security'
        Scope   = 'Universal'
        Path    = 'OU=IT,DC=dist,DC=loc'
        Members = @('Thomas', 'Ingeborg')
    }
)

foreach ($g in $Groups) {

    # --- Create group ---------------------------------------------------
    $group = Get-ADGroup -Filter "Name -eq '$($g.Name)'" -ErrorAction SilentlyContinue
    if ($group) {
        Write-Host "Group '$($g.Name)' already exists." -ForegroundColor Yellow
    }
    elseif ($PSCmdlet.ShouldProcess($g.Name, "Create group in $($g.Path)")) {
        try {
            $group = New-ADGroup -Name $g.Name `
                                 -SamAccountName $g.Name `
                                 -GroupScope $g.Scope `
                                 -GroupCategory Security `
                                 -Path $g.Path `
                                 -PassThru -ErrorAction Stop
            Write-Host "Group '$($g.Name)' created." -ForegroundColor Green
        }
        catch {
            Write-Warning "Could not create group '$($g.Name)': $($_.Exception.Message)"
            continue
        }
    }
    if (-not $group) { continue }   # -WhatIf: group was not created

    # --- Add members ----------------------------------------------------
    $existing = @(Get-ADGroupMember -Identity $group | Select-Object -ExpandProperty SamAccountName)

    foreach ($m in $g.Members) {
        if ($existing -contains $m) {
            Write-Host "  '$m' is already a member of '$($g.Name)'."
            continue
        }
        if ($PSCmdlet.ShouldProcess($g.Name, "Add member '$m'")) {
            try {
                Add-ADGroupMember -Identity $group -Members $m -ErrorAction Stop
                Write-Host "  '$m' added to '$($g.Name)'." -ForegroundColor Green
            }
            catch {
                Write-Warning "  Could not add '$m' to '$($g.Name)': $($_.Exception.Message)"
            }
        }
    }
}
