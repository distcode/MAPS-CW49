
param (

    [parameter(Mandatory=$true,HelpMessage='Bitte Deinen Namen eingeben.',Position=2)]
    [validatelength(2,9)]
    [string]$Name,

    [parameter(Position=1)]
    [validateset('mies','gut','sehr gut','excellent')]
    [string]$Laune = 'sehr gut'
)

Write-Host "Servus $Name, Deine Laune ist $Laune."

' *** FINISHED *** '