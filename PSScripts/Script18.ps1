

function Do-Foo {

    "`$a in Do-Foo - 1: $a"
    
    $a = 100
    "`$a in Do-Foo - 2: $a"
    
    # Wie kann auf die global Varaible
    "`$a in Do-Foo - 3: $global:a"
    
    
}

$private:a = 999
"`$a in Script - 1: $a"

Do-Foo

"`$a in Script - 2: $a"
