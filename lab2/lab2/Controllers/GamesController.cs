using lab2.Models;
using Microsoft.AspNetCore.Mvc;

namespace lab2.Controllers;

public class GamesController : Controller
{
    public IActionResult Index()
    {
        return View(GameLibrary.Games);
    }
    
    
}