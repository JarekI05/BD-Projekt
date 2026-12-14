using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

using Npgsql;

namespace BM4.Core.Database
{
    public static class DBConnectionFactory
    {
        public static NpgsqlConnection CreateConnection()
        {
            DBConfig config = DBConfigManager.Load();
            return new NpgsqlConnection(config.BuildConnectionString());
        }

        public static async Task<(bool Success, string Message)> TestConnectionAsync(DBConfig config)
        {
            try
            {
                await using var conn = new NpgsqlConnection(config.BuildConnectionString());
                await conn.OpenAsync();
                return (true, $"Połączono pomyślnie!\nWersja PostgreSQL: {conn.PostgreSqlVersion}");
            }
            catch (Exception ex)
            {
                return (false, $"Nie udało się połączyć z bazą:\n{ex.Message}");
            }
        }
    }
}
