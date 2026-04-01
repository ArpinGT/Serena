using Serena.App_Code;
using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data.SqlClient;
using System.Web.UI;

namespace Serena.Master
{
    public partial class MainLayout : System.Web.UI.MasterPage
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
                UpdateCartBadge();

            UpdateMenuBasedOnSession();
        }

        private void UpdateMenuBasedOnSession()
        {
            phGuest.Visible = false;
            phMember.Visible = false;
            phAdmin.Visible = false;

            var userId = Session["UserID"];
            var role = Session["Role"]?.ToString();

            if (userId == null)
                phGuest.Visible = true;
            else if (!string.IsNullOrEmpty(role) && role.Equals("Admin", StringComparison.OrdinalIgnoreCase))
                phAdmin.Visible = true;
            else
                phMember.Visible = true;
        }

        public void UpdateCartBadge()
        {
            int userId = SessionHelper.UserID();
            int cartCount = 0;
            List<CartItem> cartItems = new List<CartItem>();

            if (userId > 0)
            {
                string connStr = ConfigurationManager.ConnectionStrings["SerenaDB"].ConnectionString;
                using (SqlConnection conn = new SqlConnection(connStr))
                {
                    conn.Open();

                    // Get cart count
                    string countQuery = "SELECT ISNULL(SUM(Quantity),0) FROM Cart WHERE UserID=@UserID";
                    using (SqlCommand cmd = new SqlCommand(countQuery, conn))
                    {
                        cmd.Parameters.AddWithValue("@UserID", userId);
                        cartCount = Convert.ToInt32(cmd.ExecuteScalar());
                    }

                    // Get cart items
                    string itemsQuery = @"SELECT c.ProductID, c.Quantity, p.ProductName, p.Price, p.ImageURL
                                          FROM Cart c
                                          INNER JOIN Products p ON c.ProductID = p.ProductID
                                          WHERE c.UserID=@UserID";
                    using (SqlCommand cmd = new SqlCommand(itemsQuery, conn))
                    {
                        cmd.Parameters.AddWithValue("@UserID", userId);
                        using (SqlDataReader dr = cmd.ExecuteReader())
                        {
                            while (dr.Read())
                            {
                                cartItems.Add(new CartItem
                                {
                                    ProductID = Convert.ToInt32(dr["ProductID"]),
                                    Quantity = Convert.ToInt32(dr["Quantity"]),
                                    ProductName = dr["ProductName"].ToString(),
                                    Price = Convert.ToDecimal(dr["Price"]),
                                    ImageURL = dr["ImageURL"].ToString()
                                });
                            }
                        }
                    }
                }
            }

            // Update the correct badge based on visible placeholder
            if (phGuest.Visible)
                lblCartCount.InnerText = cartCount.ToString();
            else if (phMember.Visible)
                Span1.InnerText = cartCount.ToString();
            else if (phAdmin.Visible)
                Span2.InnerText = cartCount.ToString();

            // Save cart items in session
            Session["CartItems"] = cartItems;
        }
    }
}