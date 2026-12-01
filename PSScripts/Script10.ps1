
param (

    [parameter(ValueFromPipeline = $true)]
    [string[]]$Colors
)


BEGIN {
    $i = 0
    Write-Host "Servus!"
}

PROCESS {
    
    foreach ($tempColor in $Colors) {
        Write-Host "Rainbow" -ForegroundColor $tempColor
        $i++
    }
    foreach ($tempColor in $Colors) {
        Write-Host "Rainbow" -BackgroundColor $tempColor
    }

}

END {
    
    "Es wurden $i Elemente übergeben."

    ' *** FINISHED *** '
}


