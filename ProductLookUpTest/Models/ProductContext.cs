using System;
using System.Collections.Generic;
using System.Data.Entity;
using System.Linq;
using System.Web;

namespace ProductLookUpTest.Models
{
    public class ProductContext : DbContext
    {
        public ProductContext() : base("name=ProductContext")
        {
            
        }
        public DbSet<Product> Products { get; set; }
    }

}