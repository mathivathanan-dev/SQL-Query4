
using Microsoft.Data.SqlClient;

namespace BikeService.Data
{
    public class DatabaseConnection
    {
        private static readonly string connectionString =
            @"Server=.\SQLEXPRESS02;Database=BikeServiceDB;Integrated Security=True;TrustServerCertificate=True;";

        public static SqlConnection GetConnection()
        {
            return new SqlConnection(connectionString);
        }

        public static bool TestConnection()
        {
            try
            {
                using (SqlConnection connection = GetConnection())
                {
                    connection.Open();
                    return true;
                }
            }
            catch
            {
                return false;
            }
        }
    }
}
