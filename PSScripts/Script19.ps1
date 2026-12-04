

function Create-MAPSUser {

    param (
        $samAccountName,
        $OU,
        $FirstName,
        $Lastname
    )

    # Check-MAPSUser -userID $samAccountName -userOU $OU

    $PSBoundParameters
    $PSBoundParameters.Remove('Firstname')
    $PSBoundParameters.Remove('Lastname')
    ' --- '
    $PSBoundParameters
    Check-MAPSUser @PSBoundParameters

    # New-ADUser -Path $OU -SamAccountName $samAccountName
}

function Check-MAPSUser {

    param (
        $samAccountName,
        $OU
    )

    'check-mapsuser function:'
    $PSBoundParameters
    return

    try {
        Get-ADUser -Identity $userID
    }
    catch {
        "Dieser User existgiert nicht."
        return 'OK'        
    }
    
    try {
        Get-ADOrganizationalUnit -Identity $userOU
    }
    catch {
        "Diese  OU existgiert nicht."
        return 'OK'
    }

    return 'Exists'
}

Create-MAPSUser -samAccountName Franz -OU 'ou=it,ou=dist,dc=loc' -FirstName Franz -Lastname Kafka