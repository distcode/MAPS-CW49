
$connectionString = 'Server=tcp:maps2612sqlsrvgb.database.windows.net,1433;' + `
                    'Initial Catalog=DB01;Persist Security Info=False;' + `
                    'User ID=sqladmin;Password=Pa55w.rd;MultipleActiveResultSets=False;' + `
                    'Encrypt=True;TrustServerCertificate=False;Connection Timeout=30;'

$myConn = New-Object -TypeName System.Data.SqlClient.SqlConnection
$myConn.ConnectionString = $connectionString
$myConn.Open()

# DataAdapter + DataTable

$myDataAdapter = New-Object -TypeName System.Data.SqlClient.SqlDataAdapter('Select * From SalesLT.Customer',$myConn)
$mySQLCommandBuilder = New-Object -TypeName System.Data.SqlClient.SqlCommandBuilder($myDataAdapter)
$myDataTable = New-Object -TypeName System.Data.DataTable

$RowCount = $myDataAdapter.Fill($myDataTable)

"Rows selected: $RowCount"

$myDataRow = $myDataTable | Where-Object { $_.LastName -eq 'Lator' }

$myDataRow.EmailAddress = 'venti.lator@anycompany.com'

$myDataAdapter.Update($myDataTable)
