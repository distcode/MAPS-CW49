
Set-StrictMode -Version Latest

<# 
if ( -not (Test-Path -Path C:\CompData) ) {
    "Dieses Verzeichnis existiert nicht!"
    return
}

if ( -not ((Get-Service ).Name -contains 'ABJ')) {
    "Dieser Service existiert nicht!"
    return
}
    #>

$a = 100
$b = 0 # Read-Host 'Bitte eine Zahl von 0 bis 5 eingeben'
try {
    
    ' SERVUS '
    
    $result = $a / $b
    "Das Ergebnis der Division ist: $result"
           
    Get-ChildItem HKLM:\ -ErrorAction Stop
}
catch [System.DivideByZeroException] {
    "Du darfst nicht durch 0 dividieren."
    return
}
catch {
    "Es ist ein Fehler aufgetreten."
    # Get-Error # Only PS7
    $Error[0] | Format-List -Property * -Force
    ' *** '
    ' INVOCATION INFO '
    $Error[0].InvocationInfo
}
finally {
    <#Do this after the try block regardless of whether an exception occurred or not#>
    ' *** FINISHED *** '
}