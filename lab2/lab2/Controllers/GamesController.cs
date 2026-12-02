using lab2.Models;
using Microsoft.AspNetCore.Mvc;

namespace lab2.Controllers;

public class GamesController : Controller
{
    public IActionResult Index()
    {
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
    
}