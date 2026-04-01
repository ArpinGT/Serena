using Serena.App_Code;
using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data.SqlClient;
using System.Linq;
using System.Web.UI;

namespace Serena.User
{
    public partial class Checkout : System.Web.UI.Page
    {
        string connStr = ConfigurationManager.ConnectionStrings["SerenaDB"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                // Optional: Load cart summary if needed
            }
        }

        protected void btnPlaceOrder_Click(object sender, EventArgs e)
        {
            if (!SessionHelper.IsLoggedIn())
            {
                Response.Redirect("~/Login.aspx");
                return;
            }

            int userId = SessionHelper.UserID();
            string paymentMethod = GetSelectedPaymentMethod();

            // 1. Get cart items
            List<CartItem> cartItems = GetCartFromDatabase(userId);
            if (cartItems.Count == 0)
            {
                Response.Write("<script>alert('Your cart is empty!');</script>");
                return;
            }

            decimal totalAmount = cartItems.Sum(x => x.Price * x.Quantity);

            using (SqlConnection con = new SqlConnection(connStr))
            {
                con.Open();
                SqlTransaction tran = con.BeginTransaction();

                try
                {
                    // 2. Insert order into Orders table
                    string orderQuery = @"
                        INSERT INTO Orders (UserID, TotalAmount, PaymentMethod, DeliveryAddress, OrderDate)
                        VALUES (@UserID, @TotalAmount, @PaymentMethod, @DeliveryAddress, GETDATE());
                        SELECT SCOPE_IDENTITY();";

                    int orderId;
                    using (SqlCommand cmd = new SqlCommand(orderQuery, con, tran))
                    {
                        cmd.Parameters.AddWithValue("@UserID", userId);
                        cmd.Parameters.AddWithValue("@TotalAmount", totalAmount);
                        cmd.Parameters.AddWithValue("@PaymentMethod", paymentMethod);
                        cmd.Parameters.AddWithValue("@DeliveryAddress", "Serena Address, 4331 Pairmord Street, Camrada, UN");

                        orderId = Convert.ToInt32(cmd.ExecuteScalar());
                    }

                    // 3. Insert each item into OrderItems table
                    foreach (var item in cartItems)
                    {
                        string itemQuery = @"
                            INSERT INTO OrderItems (OrderID, ProductID, Quantity, UnitPrice, SubTotal)
                            VALUES (@OrderID, @ProductID, @Quantity, @UnitPrice, @SubTotal)";
                        using (SqlCommand cmd = new SqlCommand(itemQuery, con, tran))
                        {
                            cmd.Parameters.AddWithValue("@OrderID", orderId);
                            cmd.Parameters.AddWithValue("@ProductID", item.ProductID);
                            cmd.Parameters.AddWithValue("@Quantity", item.Quantity);
                            cmd.Parameters.AddWithValue("@UnitPrice", item.Price);
                            cmd.Parameters.AddWithValue("@SubTotal", item.Price * item.Quantity);
                            cmd.ExecuteNonQuery();
                        }
                    }

                    // 4. Clear user's cart
                    string clearCartQuery = "DELETE FROM Cart WHERE UserID=@UserID";
                    using (SqlCommand cmd = new SqlCommand(clearCartQuery, con, tran))
                    {
                        cmd.Parameters.AddWithValue("@UserID", userId);
                        cmd.ExecuteNonQuery();
                    }

                    tran.Commit();

                    // 5. Update Master Page cart badge
                    Serena.Master.MainLayout master = this.Master as Serena.Master.MainLayout;
                    master?.UpdateCartBadge();

                    // 6. Redirect to confirmation page
                    Response.Redirect("~/User/OrderConfirmation.aspx?orderId=" + orderId);
                }
                catch (Exception ex)
                {
                    tran.Rollback();
                    Response.Write("<script>alert('Error placing order: " + ex.Message + "');</script>");
                }
            }
        }

        private string GetSelectedPaymentMethod()
        {
            // Determine selected payment method from the form toggle
            if (Request.Form["optCOD"] != null)
                return "Cash on Delivery";
            return "Credit Card";
        }

        private List<CartItem> GetCartFromDatabase(int userId)
        {
            List<CartItem> cartItems = new List<CartItem>();
            using (SqlConnection con = new SqlConnection(connStr))
            {
                string query = @"
                    SELECT c.ProductID, c.Quantity, p.ProductName, p.Price, p.ImageURL
                    FROM Cart c
                    INNER JOIN Products p ON c.ProductID = p.ProductID
                    WHERE c.UserID=@UserID";
                using (SqlCommand cmd = new SqlCommand(query, con))
                {
                    cmd.Parameters.AddWithValue("@UserID", userId);
                    con.Open();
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
            return cartItems;
        }
    }
}