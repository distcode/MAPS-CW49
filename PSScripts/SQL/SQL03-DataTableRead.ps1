
$connectionString = 'Server=tcp:maps2612sqlsrvgb.database.windows.net,1433;' + `
                    'Initial Catalog=DB01;Persist Security Info=False;' + `
                    'User ID=sqladmin;Password=Pa55w.rd;MultipleActiveResultSets=False;' + `
                    'Encrypt=True;TrustServerCertificate=False;Connection Timeout=30;'

$myConn = New-Object -TypeName System.Data.SqlClient.SqlConnection
$myConn.ConnectionString = $connectionString
$myConn.Open()

# DataAdapter + DataTable

$myDataAdapter = New-Object -TypeName System.Data.SqlClient.SqlDataAdapter('Select CustomerID,FirstName,LastName,CompanyName,EmailAddress From SalesLT.Customer',$myConn)
$myDataTable = New-Object -TypeName System.Data.DataTable

$RowCount = $myDataAdapter.Fill($myDataTable)

"Rows selected: $RowCount"

$myDataTable # | Select-Object -Property FirstName, LastName,emailaddress


$myConn.Close()