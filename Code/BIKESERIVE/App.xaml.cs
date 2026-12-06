
using System.Windows;

namespace BikeService
{
    public partial class App : Application
    {
        protected override void OnStartup(StartupEventArgs e)
        {
            base.OnStartup(e);

            RegisterWindow registerWindow = new RegisterWindow();
            registerWindow.Show();
        }
    }
}
