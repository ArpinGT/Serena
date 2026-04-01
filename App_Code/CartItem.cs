using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace Serena.App_Code
{    
    public class CartItem
    {
        public int ProductID { get; set; }
        public string ProductName { get; set; }
        public decimal Price { get; set; }
        public int Quantity { get; set; }
        public string ImageURL { get; set; }
    }

}