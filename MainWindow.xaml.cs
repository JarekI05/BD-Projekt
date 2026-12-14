using System.Text;
using System.Windows;
using System.Windows.Controls;
using System.Windows.Data;
using System.Windows.Documents;
using System.Windows.Input;
using System.Windows.Media;
using System.Windows.Media.Imaging;
using System.Windows.Navigation;
using System.Windows.Shapes;
using BM4.Core.Database;

namespace BM4.AdminApp
{
    public partial class MainWindow : Window
    {
        public MainWindow()
        {
            InitializeComponent();
            LoadDbConfigToUi();
        }

        private void LoadDbConfigToUi()
        {
            DBConfig config = DBConfigManager.Load();
            TxtDbHost.Text = config.Host;
            TxtDbPort.Text = config.Port.ToString();
            TxtDbName.Text = config.Database;
            TxtDbUser.Text = config.Username;
            PwdDbPass.Password = config.Password;
        }

        private DBConfig? GetDbConfigFromUi()
        {
            if (!int.TryParse(TxtDbPort.Text.Trim(), out int port) || port <= 0 || port > 65535)
            {
                MessageBox.Show("Podaj poprawny numer portu (np. 5432).", "Błąd walidacji",
                    MessageBoxButton.OK, MessageBoxImage.Warning);
                return null;
            }

            return new DBConfig
            {
                Host = TxtDbHost.Text.Trim(),
                Port = port,
                Database = TxtDbName.Text.Trim(),
                Username = TxtDbUser.Text.Trim(),
                Password = PwdDbPass.Password
            };
        }

        private async void BtnTestDb_Click(object sender, RoutedEventArgs e)
        {
            DBConfig? config = GetDbConfigFromUi();
            if (config is null) return;

            BtnTestDb.IsEnabled = false;
            try
            {
                var (success, message) = await DBConnectionFactory.TestConnectionAsync(config);
                MessageBox.Show(
                    message,
                    success ? "Test połączenia" : "Błąd połączenia",
                    MessageBoxButton.OK,
                    success ? MessageBoxImage.Information : MessageBoxImage.Error);
            }
            finally
            {
                BtnTestDb.IsEnabled = true;
            }
        }

        private void BtnSaveDb_Click(object sender, RoutedEventArgs e)
        {
            DBConfig? config = GetDbConfigFromUi();
            if (config is null) return;

            try
            {
                DBConfigManager.Save(config);
                MessageBox.Show(
                    $"Konfiguracja została zapisana w:\n{DBConfigManager.ConfigFilePath}",
                    "Zapisano",
                    MessageBoxButton.OK,
                    MessageBoxImage.Information);
            }
            catch (Exception ex)
            {
                MessageBox.Show($"Błąd zapisu pliku konfiguracji:\n{ex.Message}", "Błąd",
                    MessageBoxButton.OK, MessageBoxImage.Error);
            }
        }
    }
}