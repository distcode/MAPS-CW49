
$Zinssatz = 0.01
$Kapital = 1000
$Jahre = 0

do {

    $Kapital = $Kapital * $Zinssatz + $Kapital
    $Jahre++

    if ( $Jahre -eq 15 ) {
        "Ich höre auf und gebe das Geld aus ..."
        break
    }

} until ( $Kapital -ge 1250 )

"Endkapital: " + $Kapital
"Veranlagungszeitraum: " + $Jahre

' *** FINISHED *** '