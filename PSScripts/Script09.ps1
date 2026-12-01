' *** FOREGROUND ***'
foreach ($tempColor in $input) {

    Write-Host "Rainbow" -ForegroundColor $tempColor
}

' *** BACKGROUND *** '
$input.reset()
foreach ($tempColor in $input) {
    
    Write-Host "Rainbow" -BackgroundColor $tempColor
}

' *** FINISHED *** '