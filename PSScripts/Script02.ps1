
$a = Get-Random -Minimum 1 -Maximum 100

if ( $a -gt 50 ) {
    "Der Wert ist größer als 50, nämlich $a."
}
else {
    "Der Wert ist NICHT größer als 50, nämlich $a."
}

' *** FINISHED *** '