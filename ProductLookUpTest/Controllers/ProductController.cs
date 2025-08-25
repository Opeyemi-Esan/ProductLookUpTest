using ProductLookUpTest.Models;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.Mvc;

namespace ProductLookUpTest.Controllers
{
    public class ProductController : Controller
    {
        private ProductContext db = new ProductContext();

        [HttpGet]
        public JsonResult Search(string name)
        {
            var products = db.Products
                .Where(p => p.Name.Contains(name))
                .Select(p => new { p.ProductID, p.Name, p.Price })
                .ToList();
            return Json(products, JsonRequestBehavior.AllowGet);
        }
    }
}