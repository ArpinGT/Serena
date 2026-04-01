using Serena.App_Code;
using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI.WebControls;

namespace Serena
{
    public partial class Products : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                BindProducts();
            }
        }

        private void BindProducts()
        {
            string search = txtSearch.Text.Trim();
            decimal maxPrice = 0;
            if (!string.IsNullOrEmpty(txtMaxPrice.Text))
            {
                decimal.TryParse(txtMaxPrice.Text, out maxPrice);
            }

            string connStr = ConfigurationManager.ConnectionStrings["SerenaDB"].ConnectionString;
            using (SqlConnection con = new SqlConnection(connStr))
            {
                con.Open();
                string query = @"SELECT * FROM Products WHERE IsActive = 1";

                if (!string.IsNullOrEmpty(search))
                {
                    query += " AND (ProductName LIKE @Search OR Description LIKE @Search)";
                }

                if (maxPrice > 0)
                {
                    query += " AND Price <= @MaxPrice";
                }

                using (SqlCommand cmd = new SqlCommand(query, con))
                {
                    if (!string.IsNullOrEmpty(search))
                        cmd.Parameters.AddWithValue("@Search", "%" + search + "%");

                    if (maxPrice > 0)
                        cmd.Parameters.AddWithValue("@MaxPrice", maxPrice);

                    using (SqlDataAdapter da = new SqlDataAdapter(cmd))
                    {
                        DataTable dt = new DataTable();
                        da.Fill(dt);
                        rptProducts.DataSource = dt;
                        rptProducts.DataBind();
                        lblResultCount.Text = dt.Rows.Count.ToString();
                    }
                }
            }
        }

        // Triggered when search text or price changes
        protected void FilterChanged(object sender, EventArgs e)
        {
            BindProducts();
        }

        // Reset filters
        protected void ResetFilters_ServerClick(object sender, EventArgs e)
        {
            txtSearch.Text = "";
            txtMaxPrice.Text = "";
            BindProducts();
        }

        // Add to Cart button
        protected void btnAddCart_Click(object sender, EventArgs e)
        {
            // Check if user is logged in
            int userId = SessionHelper.UserID();
            if (userId <= 0) // assuming 0 or -1 means not logged in
            {
                Response.Redirect("/Login.aspx?ReturnUrl=" + Server.UrlEncode(Request.RawUrl));
                return;
            }

            // Get the product ID from the button's CommandArgument
            int productId = Convert.ToInt32(((System.Web.UI.WebControls.Button)sender).CommandArgument);
            int quantity = 1;

            string connStr = ConfigurationManager.ConnectionStrings["SerenaDB"].ConnectionString;
            using (SqlConnection conn = new SqlConnection(connStr))
            {
                string query = @"
            IF EXISTS (SELECT 1 FROM Cart WHERE UserID=@UserID AND ProductID=@ProductID)
                UPDATE Cart SET Quantity = Quantity + @Quantity WHERE UserID=@UserID AND ProductID=@ProductID
            ELSE
                INSERT INTO Cart (UserID, ProductID, Quantity) VALUES (@UserID, @ProductID, @Quantity)";

                using (SqlCommand cmd = new SqlCommand(query, conn))
                {
                    cmd.Parameters.AddWithValue("@UserID", userId);
                    cmd.Parameters.AddWithValue("@ProductID", productId);
                    cmd.Parameters.AddWithValue("@Quantity", quantity);
                    conn.Open();
                    cmd.ExecuteNonQuery();
                }
            }

            // Update Master Page cart counter
            Serena.Master.MainLayout master = this.Master as Serena.Master.MainLayout;
            if (master != null)
            {
                master.UpdateCartBadge();
            }

            // Optional: feedback message
            // Response.Write("<script>alert('Product added to cart!');</script>");
        }

    }
}