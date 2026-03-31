using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data.SqlClient;
using System.Linq;
using System.Web;

namespace Serena.App_Code
{


    public class ProductHelper
    {
        public static Product GetProduct(int productId)
        {
            Product product = null;
            string query = "SELECT * FROM Products WHERE ProductID=@ProductID AND IsActive=1";
            using (SqlConnection conn = new SqlConnection(ConfigurationManager.ConnectionStrings["SerenaDB"].ConnectionString))
            using (SqlCommand cmd = new SqlCommand(query, conn))
            {
                cmd.Parameters.AddWithValue("@ProductID", productId);
                conn.Open();
                SqlDataReader reader = cmd.ExecuteReader();
                if (reader.Read())
                {
                    product = new Product
                    {
                        ProductID = Convert.ToInt32(reader["ProductID"]),
                        ProductName = reader["ProductName"].ToString(),
                        Price = Convert.ToDecimal(reader["Price"]),
                        ImageURL = reader["ImageURL"].ToString()
                    };
                }
            }
            return product;
        }
    }

    public class Product
    {
        public int ProductID { get; set; }
        public string ProductName { get; set; }
        public decimal Price { get; set; }
        public string ImageURL { get; set; }
    }
}