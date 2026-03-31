using System;
using System.Configuration;
using System.Data.SqlClient;

namespace Serena
{
    public partial class ProductDetails : System.Web.UI.Page
    {
        string strcon = ConfigurationManager.ConnectionStrings["SerenaDB"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                if (Request.QueryString["id"] != null)
                {
                    GetProductDetails(Request.QueryString["id"]);
                }
                else
                {
                    Response.Redirect("Products.aspx");
                }
            }
        }

        void GetProductDetails(string id)
        {
            try
            {
                using (SqlConnection con = new SqlConnection(strcon))
                {
                    con.Open();
                    string query = "SELECT ProductName, Description, Price, Stock, ImageURL FROM Products WHERE ProductID = @id AND IsActive = 1";
                    SqlCommand cmd = new SqlCommand(query, con);
                    cmd.Parameters.AddWithValue("@id", id);
                    SqlDataReader dr = cmd.ExecuteReader();

                    if (dr.Read())
                    {
                        litProductName.Text = dr["ProductName"].ToString();
                        litDescription.Text = dr["Description"].ToString();
                        litPrice.Text = string.Format("{0:0.00}", dr["Price"]);
                        imgProduct.ImageUrl = dr["ImageURL"].ToString();

                        int stock = Convert.ToInt32(dr["Stock"]);
                        if (stock > 0)
                        {
                            lblStockStatus.Text = "In Stock (" + stock + ")";
                            lblStockStatus.CssClass = "text-success";
                        }
                        else
                        {
                            lblStockStatus.Text = "Out of Stock";
                            lblStockStatus.CssClass = "text-danger";
                            btnAddToCart.Enabled = false;
                            btnAddToCart.Style["background-color"] = "#cbd5e1";
                        }
                    }
                }
            }
            catch (Exception ex)
            {
                Response.Write("<script>alert('" + ex.Message + "');</script>");
            }
        }

        protected void btnAddToCart_Click(object sender, EventArgs e)
        {
            if (Session["UserID"] == null)
            {
                Response.Redirect("Login.aspx");
                return;
            }

            try
            {
                using (SqlConnection con = new SqlConnection(strcon))
                {
                    con.Open();
                    string query = "INSERT INTO Cart (UserID, ProductID, Quantity, AddedAt) VALUES (@uid, @pid, @qty, GETDATE())";
                    SqlCommand cmd = new SqlCommand(query, con);
                    cmd.Parameters.AddWithValue("@uid", Session["UserID"].ToString());
                    cmd.Parameters.AddWithValue("@pid", Request.QueryString["id"]);
                    cmd.Parameters.AddWithValue("@qty", txtQty.Text);

                    cmd.ExecuteNonQuery();
                    lblMsg.Text = "Successfully added to cart!";
                    lblMsg.ForeColor = System.Drawing.Color.Green;
                }
            }
            catch (Exception ex)
            {
                lblMsg.Text = "Error: " + ex.Message;
                lblMsg.ForeColor = System.Drawing.Color.Red;
            }
        }
    }
}