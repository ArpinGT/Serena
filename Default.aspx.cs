using Serena.App_Code;
using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
//using System.Security.Policy;
using System.Web.UI.WebControls;
using System.Linq;
using Serena;

namespace Serena
{
    public partial class Default : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadFeaturedProducts();
            }
        }

        private void LoadFeaturedProducts()
        {
            string connStr = ConfigurationManager.ConnectionStrings["SerenaDB"].ConnectionString;

            using (SqlConnection conn = new SqlConnection(connStr))
            {
                string query = "SELECT TOP 8 ProductID, ProductName, Description, Price, ImageURL FROM Products WHERE IsActive = 1 ORDER BY CreatedAt DESC";
                SqlDataAdapter da = new SqlDataAdapter(query, conn);
                DataTable dt = new DataTable();
                da.Fill(dt);

                rptProducts.DataSource = dt;
                rptProducts.DataBind();
            }
        }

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