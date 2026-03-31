using Serena.App_Code;
using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data.SqlClient;
using System.Linq;
using System.Web.UI;

namespace Serena.User
{
    public partial class Cart : Page
    {
        public int CartItemCount = 0;
        public decimal CartSubtotal = 0;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadCartItems();
            }
        }

        private void LoadCartItems()
        {
            List<CartDisplayItem> cartItems = new List<CartDisplayItem>();

            if (Session["UserID"] != null) // Logged-in user
            {
                int userId = Convert.ToInt32(Session["UserID"]);
                cartItems = GetCartItemsFromDatabase(userId);
            }
            else // Guest user
            {
                if (Session["Cart"] != null)
                {
                    List<CartItem> sessionCart = Session["Cart"] as List<CartItem>;
                    if (sessionCart != null)
                    {
                        cartItems = sessionCart.Select(x => new CartDisplayItem
                        {
                            ProductID = x.ProductID,
                            ProductName = x.ProductName,
                            Description = "",
                            Price = x.Price,
                            Quantity = x.Quantity,
                            ImageURL = x.ImageURL
                        }).ToList();
                    }
                }
            }

            rptCartItems.DataSource = cartItems;
            rptCartItems.DataBind();

            CartItemCount = cartItems.Sum(x => x.Quantity);
            CartSubtotal = cartItems.Sum(x => x.Price * x.Quantity);

            pnlEmptyCart.Style["display"] = cartItems.Count == 0 ? "block" : "none";
        }

        private List<CartDisplayItem> GetCartItemsFromDatabase(int userId)
        {
            List<CartDisplayItem> cartItems = new List<CartDisplayItem>();
            string connStr = ConfigurationManager.ConnectionStrings["SerenaDB"].ConnectionString;

            string query = @"
                SELECT 
                    c.ProductID,
                    p.ProductName,
                    p.Description,
                    p.Price,
                    c.Quantity,
                    p.ImageURL
                FROM Cart c
                INNER JOIN Products p ON c.ProductID = p.ProductID
                WHERE c.UserID = @UserID
                ORDER BY c.AddedAt DESC";

            using (SqlConnection conn = new SqlConnection(connStr))
            using (SqlCommand cmd = new SqlCommand(query, conn))
            {
                cmd.Parameters.AddWithValue("@UserID", userId);
                conn.Open();

                using (SqlDataReader reader = cmd.ExecuteReader())
                {
                    while (reader.Read())
                    {
                        cartItems.Add(new CartDisplayItem
                        {
                            ProductID = Convert.ToInt32(reader["ProductID"]),
                            ProductName = reader["ProductName"].ToString(),
                            Description = reader["Description"] == DBNull.Value ? "" : reader["Description"].ToString(),
                            Price = Convert.ToDecimal(reader["Price"]),
                            Quantity = Convert.ToInt32(reader["Quantity"]),
                            ImageURL = reader["ImageURL"] == DBNull.Value || string.IsNullOrEmpty(reader["ImageURL"].ToString())
                                        ? "~/Uploads/Images/Products/no-image.png"
                                        : reader["ImageURL"].ToString()
                        });
                    }
                }
            }

            return cartItems;
        }
    }

    public class CartDisplayItem
    {
        public int ProductID { get; set; }
        public string ProductName { get; set; }
        public string Description { get; set; }
        public decimal Price { get; set; }
        public int Quantity { get; set; }
        public string ImageURL { get; set; }
    }
}