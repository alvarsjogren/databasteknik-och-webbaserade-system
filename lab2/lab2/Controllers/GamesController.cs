using lab2.Models;
using Microsoft.AspNetCore.Mvc;

namespace lab2.Controllers;

public class GamesController : Controller
{
    public IActionResult Index()
    {
        ViewBag.NumberOfGames = GameLibrary.Games.Count;
        ViewData["TotalHoursPlayed"] = GameLibrary.Games.Sum(game => game.HoursPlayed);
        return View(GameLibrary.Games);
    }
    public IActionResult Details(int id)
    {
        return View(GameLibrary.Games.FirstOrDefault(game => game.Id == id));
    }

    public IActionResult Create()
    {
        return View();
    }

    [HttpPost]
    public IActionResult Create(Game game)
    {
        game.Id = GameLibrary.Games.Count + 1;
        GameLibrary.Games.Add(game);
        return RedirectToAction("Index");
    }

}