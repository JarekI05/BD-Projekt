using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

using Npgsql;

namespace BM4.Core.Database
{
    public class DBConfig
    {
        public string Host { get; set; } = "localhost";
        public int Port { get; set; } = 5432;
        public string Database { get; set; } = "bm4_przychodnia";
        public string Username { get; set; } = "postgres";
        public string Password { get; set; } = string.Empty;

        public string BuildConnectionString()
        {
            var builder = new NpgsqlConnectionStringBuilder
            {
                Host = Host,
                Port = Port,
                Database = Database,
                Username = Username,
                Password = Password,
                Timeout = 5 // krótki czas oczekiwania, żeby test błędu nie wisiał 30 s
            };

            return builder.ConnectionString;
        }
    }
}