
$Color = 'White','Yellow','DarkYellow','Cyan','Blue','Magenta','Red','Darkred'

foreach ($tempColor in $Color) {

    Write-Host "Rainbow" -ForegroundColor $tempColor
}

$Services = Get-Service

foreach ($tempService in $Services) {

    if ( $tempService.Name -like 'p*' ) {
        "$($tempService.Name) is $($tempService.Status)"
    }
}

' *** FINISHED *** '