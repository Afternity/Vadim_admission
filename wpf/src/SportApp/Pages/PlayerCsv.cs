using System.Globalization;
using System.IO;
using System.Text;
using SportApp.Models;

namespace SportApp.Pages;

internal static class PlayerCsv
{
    public static void Save(string path, IReadOnlyList<Player> players)
    {
        var culture = CultureInfo.GetCultureInfo("ru-RU");
        using var writer = new StreamWriter(path, append: false, new UTF8Encoding(encoderShouldEmitUTF8Identifier: true));
        writer.WriteLine("Игрок;Возраст;Позиция;Команда;Тренер;Отклонение от среднего возраста");

        foreach (var player in players)
        {
            writer.WriteLine(string.Join(";",
                Escape(player.Name),
                player.Age.ToString(culture),
                Escape(player.Position),
                Escape(player.TeamName),
                Escape(player.TeamCoach),
                player.DevAvg.ToString("F2", culture)));
        }
    }

    private static string Escape(string value)
    {
        // Preserve user-entered values as text when opening the CSV in Excel.
        var text = value.TrimStart();
        if (text.StartsWith('=') || text.StartsWith('+') || text.StartsWith('-') || text.StartsWith('@'))
        {
            value = "'" + value;
        }

        return "\"" + value.Replace("\"", "\"\"") + "\"";
    }
}
