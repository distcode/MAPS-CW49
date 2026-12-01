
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

New-Alias -Name sos -Value Get-Help

$PSCourse = 'MAPS'

New-PSDrive -Name Admin -PSProvider FileSystem -Root C:\Windows