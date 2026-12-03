
$connectionString = 'Server=tcp:maps2612sqlsrvgb.database.windows.net,1433;' + `
                    'Initial Catalog=DB01;Persist Security Info=False;' + `
                    'User ID=sqladmin;Password=Pa55w.rd;MultipleActiveResultSets=False;' + `
                    'Encrypt=True;TrustServerCertificate=False;Connection Timeout=30;'

$myConn = New-Object -TypeName System.Data.SqlClient.SqlConnection
$myConn.ConnectionString = $connectionString

$myConn.Open()

$myConn.State

$myConn.Close()