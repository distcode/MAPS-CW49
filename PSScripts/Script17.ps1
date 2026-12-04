

function Do-Foo {

    [cmdletbinding()]
    param (
        [string]$name
    )

    Write-Host "Guten Tag, $name"
    Write-Verbose "Sie sitzen am Rechner $env:COMPUTERNAME"
    Write-Verbose "PSEdition: $($PSVersionTable.PSEdition); PSVersion: $($PSVersionTable.PSVersion)"

}

function Do-FooWhatIf {
    [CmdletBinding(SupportsShouldProcess=$true)]
    param ()

    if (($PSCmdlet.ShouldProcess('Target','Any Action'))) {

        Write-Host 'Ohne WhatIf Parameter script gestartet.'
    }

    ' ** FINISHED ** '
}

Do-FooWhatIf -Confirm