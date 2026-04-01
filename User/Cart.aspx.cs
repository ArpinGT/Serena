using Serena.App_Code;
using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Security.Policy;
using System.Web.UI.WebControls;

namespace Serena.User
{
    public partial class Cart : System.Web.UI.Page
    {
        string connStr = ConfigurationManager.ConnectionStrings["SerenaDB"].ConnectionString;

        public int CartItemCount = 0;
        public decimal CartSubtotal = 0;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadCart();
            }
        }

        private void LoadCart()
        {
            DataTable dt = new DataTable();

            if (SessionHelper.IsLoggedIn())
            {
                dt = GetCartFromDatabase(SessionHelper.UserID());
            }
            else
            {
                dt = GetCartFromSession();
            }

            rptCartItems.DataSource = dt;
            rptCartItems.DataBind();

            CalculateSummary(dt);

            bool hasItems = dt.Rows.Count > 0;
            pnlEmptyCart.Visible = !hasItems;
            cartItemsContainer.Visible = hasItems;
            summaryCard.Visible = hasItems;
        }

        private DataTable GetCartFromDatabase(int userId)
        {
            DataTable dt = new DataTable();

            using (SqlConnection con = new SqlConnection(connStr))
            {
                string query = @"
                    SELECT 
                        c.ProductID,
                        c.Quantity,
                        p.ProductName,
                        p.Description,
                        p.Price,
                        p.ImageURL
                    FROM Cart c
                    INNER JOIN Products p ON c.ProductID = p.ProductID
                    WHERE c.UserID = @UserID";

                using (SqlCommand cmd = new SqlCommand(query, con))
                {
                    cmd.Parameters.AddWithValue("@UserID", userId);
                    using (SqlDataAdapter da = new SqlDataAdapter(cmd))
                    {
                        da.Fill(dt);
                    }
                }
            }

            return dt;
        }

        private DataTable GetCartFromSession()
        {
            DataTable dt = new DataTable();
            dt.Columns.Add("ProductID", typeof(int));
            dt.Columns.Add("Quantity", typeof(int));
            dt.Columns.Add("ProductName", typeof(string));
            dt.Columns.Add("Description", typeof(string));
            dt.Columns.Add("Price", typeof(decimal));
            dt.Columns.Add("ImageURL", typeof(string));

            List<CartItem> sessionCart = Session["Cart"] as List<CartItem>;

            if (sessionCart != null && sessionCart.Count > 0)
            {
                using (SqlConnection con = new SqlConnection(connStr))
                {
                    con.Open();

                    foreach (var item in sessionCart)
                    {
                        string query = @"SELECT ProductID, ProductName, Description, Price, ImageURL 
                                         FROM Products 
                                         WHERE ProductID = @ProductID";

                        using (SqlCommand cmd = new SqlCommand(query, con))
                        {
                            cmd.Parameters.AddWithValue("@ProductID", item.ProductID);

                            using (SqlDataReader dr = cmd.ExecuteReader())
                            {
                                if (dr.Read())
                                {
                                    DataRow row = dt.NewRow();
                                    row["ProductID"] = Convert.ToInt32(dr["ProductID"]);
                                    row["Quantity"] = item.Quantity;
                                    row["ProductName"] = dr["ProductName"].ToString();
                                    row["Description"] = dr["Description"].ToString();
                                    row["Price"] = Convert.ToDecimal(dr["Price"]);
                                    row["ImageURL"] = dr["ImageURL"].ToString();
                                    dt.Rows.Add(row);
                                }
                            }
                        }
                    }
                }
            }

            return dt;
        }

        private void CalculateSummary(DataTable dt)
        {
            CartItemCount = 0;
            CartSubtotal = 0;

            foreach (DataRow row in dt.Rows)
            {
                int qty = Convert.ToInt32(row["Quantity"]);
                decimal price = Convert.ToDecimal(row["Price"]);

                CartItemCount += qty;
                CartSubtotal += qty * price;
            }
        }

        protected void rptCartItems_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            int productId = Convert.ToInt32(e.CommandArgument);

            if (e.CommandName == "IncreaseQty")
            {
                UpdateQuantity(productId, 1);
            }
            else if (e.CommandName == "DecreaseQty")
            {
                UpdateQuantity(productId, -1);
            }
            else if (e.CommandName == "RemoveItem")
            {
                RemoveCartItem(productId);
            }

            LoadCart();

            // Update Master Page cart counter
            Serena.Master.MainLayout master = this.Master as Serena.Master.MainLayout;
            if (master != null)
            {
                master.UpdateCartBadge();
            }
        }

        private void UpdateQuantity(int productId, int change)
        {
            if (SessionHelper.IsLoggedIn())
            {
                int userId = SessionHelper.UserID();

                using (SqlConnection con = new SqlConnection(connStr))
                {
                    con.Open();

                    string getQuery = "SELECT Quantity FROM Cart WHERE UserID=@UserID AND ProductID=@ProductID";
                    using (SqlCommand cmd = new SqlCommand(getQuery, con))
                    {
                        cmd.Parameters.AddWithValue("@UserID", userId);
                        cmd.Parameters.AddWithValue("@ProductID", productId);

                        object result = cmd.ExecuteScalar();

                        if (result != null)
                        {
                            int currentQty = Convert.ToInt32(result);
                            int newQty = currentQty + change;

                            if (newQty <= 0)
                            {
                                string deleteQuery = "DELETE FROM Cart WHERE UserID=@UserID AND ProductID=@ProductID";
                                using (SqlCommand delCmd = new SqlCommand(deleteQuery, con))
                                {
                                    delCmd.Parameters.AddWithValue("@UserID", userId);
                                    delCmd.Parameters.AddWithValue("@ProductID", productId);
                                    delCmd.ExecuteNonQuery();
                                }
                            }
                            else
                            {
                                string updateQuery = "UPDATE Cart SET Quantity=@Quantity WHERE UserID=@UserID AND ProductID=@ProductID";
                                using (SqlCommand updateCmd = new SqlCommand(updateQuery, con))
                                {
                                    updateCmd.Parameters.AddWithValue("@Quantity", newQty);
                                    updateCmd.Parameters.AddWithValue("@UserID", userId);
                                    updateCmd.Parameters.AddWithValue("@ProductID", productId);
                                    updateCmd.ExecuteNonQuery();
                                }
                            }
                        }
                    }
                }
            }
            else
            {
                List<CartItem> cart = Session["Cart"] as List<CartItem> ?? new List<CartItem>();
                var item = cart.FirstOrDefault(x => x.ProductID == productId);

                if (item != null)
                {
                    item.Quantity += change;

                    if (item.Quantity <= 0)
                    {
                        cart.Remove(item);
                    }
                }

                Session["Cart"] = cart;
            }
        }

        private void RemoveCartItem(int productId)
        {
            if (SessionHelper.IsLoggedIn())
            {
                int userId = SessionHelper.UserID();

                using (SqlConnection con = new SqlConnection(connStr))
                {
                    string query = "DELETE FROM Cart WHERE UserID=@UserID AND ProductID=@ProductID";
                    using (SqlCommand cmd = new SqlCommand(query, con))
                    {
                        cmd.Parameters.AddWithValue("@UserID", userId);
                        cmd.Parameters.AddWithValue("@ProductID", productId);
                        con.Open();
                        cmd.ExecuteNonQuery();
                    }
                }
            }
            else
            {
                List<CartItem> cart = Session["Cart"] as List<CartItem> ?? new List<CartItem>();
                var item = cart.FirstOrDefault(x => x.ProductID == productId);

                if (item != null)
                {
                    cart.Remove(item);
                }

                Session["Cart"] = cart;
            }
        }
    }
}