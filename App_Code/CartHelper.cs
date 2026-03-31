using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data.SqlClient;
using System.Linq;
using System.Web;

namespace Serena.App_Code
{
    public class CartHelper
    {
        // =========================
        // DATABASE CART (LOGGED-IN USER)
        // =========================
        public static void AddToCartDB(int userId, int productId, int quantity)
        {
            string query = @"
            IF EXISTS (SELECT 1 FROM Cart WHERE UserID=@UserID AND ProductID=@ProductID)
                UPDATE Cart SET Quantity = Quantity + @Quantity WHERE UserID=@UserID AND ProductID=@ProductID
            ELSE
                INSERT INTO Cart (UserID, ProductID, Quantity) VALUES (@UserID, @ProductID, @Quantity)";

            using (SqlConnection conn = new SqlConnection(ConfigurationManager.ConnectionStrings["SerenaDB"].ConnectionString))
            using (SqlCommand cmd = new SqlCommand(query, conn))
            {
                cmd.Parameters.AddWithValue("@UserID", userId);
                cmd.Parameters.AddWithValue("@ProductID", productId);
                cmd.Parameters.AddWithValue("@Quantity", quantity);

                conn.Open();
                cmd.ExecuteNonQuery();
            }
        }

        public static int GetCartCountDB(int userId)
        {
            int count = 0;
            string query = "SELECT ISNULL(SUM(Quantity),0) FROM Cart WHERE UserID=@UserID";

            using (SqlConnection conn = new SqlConnection(ConfigurationManager.ConnectionStrings["SerenaDB"].ConnectionString))
            using (SqlCommand cmd = new SqlCommand(query, conn))
            {
                cmd.Parameters.AddWithValue("@UserID", userId);
                conn.Open();
                count = Convert.ToInt32(cmd.ExecuteScalar());
            }

            return count;
        }

        public static List<CartItem> GetCartItemsDB(int userId)
        {
            List<CartItem> cart = new List<CartItem>();

            string query = @"
            SELECT c.ProductID, p.ProductName, p.Price, c.Quantity, p.ImageURL
            FROM Cart c
            INNER JOIN Products p ON c.ProductID = p.ProductID
            WHERE c.UserID = @UserID";

            using (SqlConnection conn = new SqlConnection(ConfigurationManager.ConnectionStrings["SerenaDB"].ConnectionString))
            using (SqlCommand cmd = new SqlCommand(query, conn))
            {
                cmd.Parameters.AddWithValue("@UserID", userId);
                conn.Open();
                SqlDataReader reader = cmd.ExecuteReader();

                while (reader.Read())
                {
                    cart.Add(new CartItem
                    {
                        ProductID = Convert.ToInt32(reader["ProductID"]),
                        ProductName = reader["ProductName"].ToString(),
                        Price = Convert.ToDecimal(reader["Price"]),
                        Quantity = Convert.ToInt32(reader["Quantity"]),
                        ImageURL = reader["ImageURL"].ToString()
                    });
                }
            }

            return cart;
        }

        // =========================
        // SESSION CART (GUEST USER)
        // =========================
        public static void AddToCartSession(int productId, int quantity)
        {
            List<CartItem> cart = GetCartSession();

            CartItem existingItem = cart.FirstOrDefault(x => x.ProductID == productId);

            if (existingItem != null)
            {
                existingItem.Quantity += quantity;
            }
            else
            {
                CartItem item = GetProductById(productId);
                if (item != null)
                {
                    item.Quantity = quantity;
                    cart.Add(item);
                }
            }

            HttpContext.Current.Session["Cart"] = cart;
        }

        public static List<CartItem> GetCartSession()
        {
            if (HttpContext.Current.Session["Cart"] == null)
            {
                HttpContext.Current.Session["Cart"] = new List<CartItem>();
            }

            return (List<CartItem>)HttpContext.Current.Session["Cart"];
        }

        public static int GetCartCountSession()
        {
            return GetCartSession().Sum(x => x.Quantity);
        }

        // =========================
        // COMMON PRODUCT FETCH
        // =========================
        public static CartItem GetProductById(int productId)
        {
            CartItem item = null;

            string query = "SELECT ProductID, ProductName, Price, ImageURL FROM Products WHERE ProductID=@ProductID";

            using (SqlConnection conn = new SqlConnection(ConfigurationManager.ConnectionStrings["SerenaDB"].ConnectionString))
            using (SqlCommand cmd = new SqlCommand(query, conn))
            {
                cmd.Parameters.AddWithValue("@ProductID", productId);
                conn.Open();

                SqlDataReader reader = cmd.ExecuteReader();
                if (reader.Read())
                {
                    item = new CartItem
                    {
                        ProductID = Convert.ToInt32(reader["ProductID"]),
                        ProductName = reader["ProductName"].ToString(),
                        Price = Convert.ToDecimal(reader["Price"]),
                        ImageURL = reader["ImageURL"].ToString()
                    };
                }
            }

            return item;
        }

        // =========================
        // MERGE SESSION CART TO DB AFTER LOGIN
        // =========================
        public static void MergeSessionCartToDB(int userId)
        {
            List<CartItem> sessionCart = GetCartSession();

            foreach (var item in sessionCart)
            {
                AddToCartDB(userId, item.ProductID, item.Quantity);
            }

            HttpContext.Current.Session["Cart"] = null;
        }
    }
}