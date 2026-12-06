
using BikeService.Data;
using System.Windows;

namespace BikeService
{
    public class ConnectionTest
    {
        public static void Test()
        {
            if (DatabaseConnection.TestConnection())
            {
                MessageBox.Show("Database Connected Successfully!");
            }
            else
            {
                MessageBox.Show("Database Connection Failed!");
            }
        }
    }
}
