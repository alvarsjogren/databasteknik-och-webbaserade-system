namespace lab2.Models;

public static class GameLibrary
{
    // Kategorier
    private static readonly Category Rpg = new() { Id = 1, Name = "RPG" };
    private static readonly Category Action = new() { Id = 2, Name = "Action" };
    private static readonly Category Sandbox = new() { Id = 3, Name = "Sandbox" };
    private static readonly Category Metroidvania = new() { Id = 4, Name = "Metroidvania" };
    private static readonly Category Survival = new() { Id = 5, Name = "Survival" };
    private static readonly Category OpenWorld = new() { Id = 6, Name = "Open World" };

    // Publishers
    private static readonly Publisher Mojang = new() { Id = 1, Name = "Mojang Studios" };
    private static readonly Publisher Bethesda = new() { Id = 2, Name = "Bethesda Softworks" };
    private static readonly Publisher CdProjekt = new() { Id = 3, Name = "CD Projekt" };
    private static readonly Publisher TeamCherry = new() { Id = 4, Name = "Team Cherry" };
    private static readonly Publisher Nintendo = new() { Id = 5, Name = "Nintendo" };

    public static List<Category> Categories { get; } = [Rpg, Action, Sandbox, Metroidvania, Survival, OpenWorld];

    public static List<Publisher> Publishers { get; } = [Mojang, Bethesda, CdProjekt, TeamCherry, Nintendo];

    public static List<Game> Games { get; } =
    [
        new() { Id = 1, Name = "Minecraft", HoursPlayed = 1337, Publisher = Mojang, Categories = [Sandbox, Survival, OpenWorld] },
        new() { Id = 2, Name = "Fallout 4", HoursPlayed = 213, Publisher = Bethesda, Categories = [Rpg, Action, OpenWorld] },
        new() { Id = 3, Name = "The Witcher 3", HoursPlayed = 180, Publisher = CdProjekt, Categories = [Rpg, Action, OpenWorld] },
        new() { Id = 4, Name = "Skyrim", HoursPlayed = 95, Publisher = Bethesda, Categories = [Rpg, OpenWorld] },
        new() { Id = 5, Name = "Cyberpunk 2077", HoursPlayed = 70, Publisher = CdProjekt, Categories = [Rpg, Action, OpenWorld] },
        new() { Id = 6, Name = "Hollow Knight", HoursPlayed = 45, Publisher = TeamCherry, Categories = [Action, Metroidvania] },
    ];
}
