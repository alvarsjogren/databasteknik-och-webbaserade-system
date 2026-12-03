using lab2.Models;
using Microsoft.AspNetCore.Mvc;

namespace lab2.Controllers;

public class GamesController : Controller
{
    public IActionResult Index()
    {   
        ViewBag.NumberOfGames = GameLibrary.Games.Count;
        
        ViewBag.Username = Request.Cookies["Username"];
        ViewData["TotalHoursPlayed"] = GameLibrary.Games.Sum(game => game.HoursPlayed);
        return View(GameLibrary.Games);
    }

    [HttpPost]
    public IActionResult SaveUsername(string username)
    {
        if (string.IsNullOrEmpty(username))
        {
            username = "User";
        }
        Response.Cookies.Append("Username", username, new CookieOptions
        {
            Expires = DateTimeOffset.Now.AddDays(1)
        });
        return RedirectToAction("Index");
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