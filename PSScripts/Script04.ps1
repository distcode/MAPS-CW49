
$Color = 'White','Yellow','DarkYellow','Cyan','Blue','Magenta','Red','Darkred'

$tempColor = $Color | Get-Random -Count 1

switch ($tempColor) {

    'White' {
        "Die Farbe ist weiß."
        break
    }
    'Yellow' {
        "Die Farbe ist gelb."
        break
    }
    {$_ -in 'Cyan','Blue','Magenta'} {
        "Die Farbe ist Cyan, Blau oder Magenta."
        break
    }
    'Yellow' {
        "Die Farbe ist noch immer gelb !!!"
        break
    }
    default {
        "Diese Farbe wurde noch nicht behandelt."
    }
}

' *** FINISHED *** '