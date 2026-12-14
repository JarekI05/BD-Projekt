using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

using System.Text.Json;

namespace BM4.Core.Database
{
    public static class DBConfigManager
    {
        private static readonly string ConfigDirectory = Path.Combine(
            Environment.GetFolderPath(Environment.SpecialFolder.LocalApplicationData),
            "BM4_Przychodnia");

        public static string ConfigFilePath => Path.Combine(ConfigDirectory, "dbconfig.json");

        public static void Save(DBConfig config)
        {
            Directory.CreateDirectory(ConfigDirectory);
            var options = new JsonSerializerOptions { WriteIndented = true };
            string json = JsonSerializer.Serialize(config, options);
            File.WriteAllText(ConfigFilePath, json);
        }

        public static DBConfig Load()
        {
            if (!File.Exists(ConfigFilePath))
            {
                return new DBConfig();
            }

            string json = File.ReadAllText(ConfigFilePath);
            return JsonSerializer.Deserialize<DBConfig>(json) ?? new DBConfig();
        }

        public static bool ConfigExists() => File.Exists(ConfigFilePath);
    }
}
