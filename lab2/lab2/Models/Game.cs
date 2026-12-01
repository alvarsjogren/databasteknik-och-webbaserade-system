namespace lab2.Models;

public class Game
{
    public int Id { get; set; }
    public string Name { get; set; } = "";
    public int HoursPlayed { get; set; }
    public required Publisher Publisher { get; set; }
    public List<Category> Categories { get; set; } = [];
}