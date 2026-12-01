
$a = Get-Random -Minimum 1 -Maximum 100

if ( $a -gt 75 ) {
    "Der Wert ist größer als 75, nämlich $a."
}
elseif ( $a -gt 50 ) {
    "Der Wert ist größer als 50, nämlich $a."    
}
elseif ( $a -gt 25 ) {
    "Der Wert ist größer als 25, nämlich $a."    
}
else {
    "Der Wert ist NICHT größer als 25, nämlich $a."
}

' *** FINISHED *** '