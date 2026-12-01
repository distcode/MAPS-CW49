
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

# Write-Hello -Name 'Trainer' -Bland Wien


