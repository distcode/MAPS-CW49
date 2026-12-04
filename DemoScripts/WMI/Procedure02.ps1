function Add-WMIEventSubscription {
    $ns = 'root\subscription'

    # 1) Filter: Start von Solitaire.exe
    $filter = New-CimInstance -Namespace $ns -ClassName __EventFilter -Property @{
        Name           = 'SolitaireStartFilter'
        EventNamespace = 'root\cimv2'
        QueryLanguage  = 'WQL'
        Query          = "SELECT * FROM Win32_ProcessStartTrace WHERE ProcessName = 'Solitaire.exe'"
    }

    # 2) Consumer: 30 Sekunden warten, dann Prozess beenden
    $cmd = 'C:\Windows\System32\WindowsPowerShell\v1.0\powershell.exe -NoProfile -WindowStyle Hidden -Command ' +
    '"Start-Sleep -Seconds 30; ' +
    'Get-Process -Id %ProcessID% -ErrorAction SilentlyContinue | ' +
    'Where-Object ProcessName -eq ''Solitaire'' | Stop-Process -Force"'

    $consumer = New-CimInstance -Namespace $ns -ClassName CommandLineEventConsumer -Property @{
        Name                = 'SolitaireKillConsumer'
        CommandLineTemplate = $cmd
    }

    # 3) Binding
    New-CimInstance -Namespace $ns -ClassName __FilterToConsumerBinding -Property @{
        Filter   = [Ref]$filter
        Consumer = [Ref]$consumer
    }
}

function Remove-WMIEventSubscription {

    $ns = 'root\subscription'

    Get-CimInstance -Namespace $ns -ClassName __FilterToConsumerBinding |
    Where-Object { $_.Filter.Name -eq 'SolitaireStartFilter' } | Remove-CimInstance

    Get-CimInstance -Namespace $ns -ClassName CommandLineEventConsumer -Filter "Name='SolitaireKillConsumer'" |
    Remove-CimInstance

    Get-CimInstance -Namespace $ns -ClassName __EventFilter -Filter "Name='SolitaireStartFilter'" |
    Remove-CimInstance

}

function Get-AllWMIExtrinsicEvents {
    Get-CimClass -Namespace root\cimv2 | Where-Object {
        $c = $_
        while ($c.CimSuperClass) {
            $c = $c.CimSuperClass
            if ($c.CimClassName -eq '__ExtrinsicEvent') { $true; break }
        }
    } | Select-Object CimClassName, CimSuperClassName | Sort-Object CimClassName
}