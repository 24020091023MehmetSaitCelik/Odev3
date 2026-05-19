using System.Data.SqlClient;

public static class DBHelper
{
    // Kendi SQL Server isminize göre Data Source kısmını güncelleyebilirsiniz. LocalDB için: (localdb)\MSSQLLocalDB
    public static string ConnectionString = "Data Source=.;Initial Catalog=HospitalDB;Integrated Security=True;TrustServerCertificate=True;";

    public static SqlConnection GetConnection()
    {
        return new SqlConnection(ConnectionString);
    }
}