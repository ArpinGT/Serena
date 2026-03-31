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
            Button btn = (Button)sender;
            int productId = Convert.ToInt32(btn.CommandArgument);

            if (Session["UserID"] != null)
            {
                int userId = Convert.ToInt32(Session["UserID"]);
                CartHelper.AddToCartDB(userId, productId, 1);
            }
            else
            {
                CartHelper.AddToCartSession(productId, 1);
            }

            Response.Redirect("/Cart.aspx");
        }


    }
}