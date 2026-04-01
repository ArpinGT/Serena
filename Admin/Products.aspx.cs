using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.IO;
using System.Web.UI;

namespace Serena.Admin
{
    public partial class Products : System.Web.UI.Page
    {
        string connStr = ConfigurationManager.ConnectionStrings["SerenaDB"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadProducts();
            }
        }

        // Load only active products
        private void LoadProducts()
        {
            using (SqlConnection con = new SqlConnection(connStr))
            {
                string query = "SELECT * FROM Products WHERE IsActive=1 ORDER BY CreatedAt DESC";
                SqlDataAdapter da = new SqlDataAdapter(query, con);
                DataTable dt = new DataTable();
                da.Fill(dt);

                gvProducts.DataSource = dt;
                gvProducts.DataBind();
            }
        }

        // Open Add Modal
        protected void btnOpenAdd_Click(object sender, EventArgs e)
        {
            pnlModal.Visible = true;
            litModalTitle.Text = "Add New Product";
            hfProductID.Value = "";
            txtProductName.Text = "";
            txtPrice.Text = "";
            txtStock.Text = "";
            ddlCategory.SelectedIndex = 0;
        }

        // Cancel modal
        protected void btnCancel_Click(object sender, EventArgs e)
        {
            pnlModal.Visible = false;
        }

        // Save Product (Add or Edit)
        protected void btnSave_Click(object sender, EventArgs e)
        {
            string productName = txtProductName.Text.Trim();
            decimal price = string.IsNullOrEmpty(txtPrice.Text) ? 0 : Convert.ToDecimal(txtPrice.Text);
            int stock = string.IsNullOrEmpty(txtStock.Text) ? 0 : Convert.ToInt32(txtStock.Text);
            string category = ddlCategory.SelectedValue;
            string imageUrl = "";

            // Handle File Upload
            if (fuProductImage.HasFile)
            {
                string extension = Path.GetExtension(fuProductImage.FileName);
                string filename = Path.GetFileNameWithoutExtension(fuProductImage.FileName)
                                  .Replace(" ", "_") + "_" + DateTime.Now.Ticks + extension;

                string uploadsFolder = Server.MapPath("~/Upload/images/product/");
                Directory.CreateDirectory(uploadsFolder);

                string savePath = Path.Combine(uploadsFolder, filename);
                fuProductImage.SaveAs(savePath);

                imageUrl = filename;
            }

            using (SqlConnection con = new SqlConnection(connStr))
            {
                con.Open();
                SqlCommand cmd = new SqlCommand();
                cmd.Connection = con;

                if (string.IsNullOrEmpty(hfProductID.Value))
                {
                    // INSERT
                    cmd.CommandText = @"INSERT INTO Products (ProductName, Price, Stock, ImageURL, IsActive)
                                        VALUES (@name, @price, @stock, @img, 1)";
                }
                else
                {
                    // UPDATE
                    cmd.CommandText = @"UPDATE Products SET ProductName=@name, Price=@price, Stock=@stock
                                        {0} IsActive=1 WHERE ProductID=@id";
                    if (!string.IsNullOrEmpty(imageUrl))
                        cmd.CommandText = string.Format(cmd.CommandText, ", ImageURL=@img");
                    else
                        cmd.CommandText = string.Format(cmd.CommandText, "");

                    cmd.Parameters.AddWithValue("@id", hfProductID.Value);
                }

                cmd.Parameters.AddWithValue("@name", productName);
                cmd.Parameters.AddWithValue("@price", price);
                cmd.Parameters.AddWithValue("@stock", stock);
                if (!string.IsNullOrEmpty(imageUrl))
                    cmd.Parameters.AddWithValue("@img", imageUrl);

                cmd.ExecuteNonQuery();
                con.Close();
            }

            pnlModal.Visible = false;
            LoadProducts();
        }

        // GridView Commands (Edit / Delete)
        protected void gvProducts_RowCommand(object sender, System.Web.UI.WebControls.GridViewCommandEventArgs e)
        {
            int productId = Convert.ToInt32(e.CommandArgument);

            if (e.CommandName == "EditProduct")
            {
                // Load product data into modal
                using (SqlConnection con = new SqlConnection(connStr))
                {
                    string query = "SELECT * FROM Products WHERE ProductID=@id";
                    SqlCommand cmd = new SqlCommand(query, con);
                    cmd.Parameters.AddWithValue("@id", productId);
                    con.Open();
                    SqlDataReader dr = cmd.ExecuteReader();
                    if (dr.Read())
                    {
                        hfProductID.Value = dr["ProductID"].ToString();
                        txtProductName.Text = dr["ProductName"].ToString();
                        txtPrice.Text = dr["Price"].ToString();
                        txtStock.Text = dr["Stock"].ToString();
                        ddlCategory.SelectedIndex = 0; // Extend if you store category in DB
                    }
                    con.Close();
                }

                litModalTitle.Text = "Edit Product";
                pnlModal.Visible = true;
            }
            else if (e.CommandName == "DeleteProduct")
            {
                // Soft Delete
                using (SqlConnection con = new SqlConnection(connStr))
                {
                    string query = "UPDATE Products SET IsActive=0 WHERE ProductID=@id";
                    SqlCommand cmd = new SqlCommand(query, con);
                    cmd.Parameters.AddWithValue("@id", productId);
                    con.Open();
                    cmd.ExecuteNonQuery();
                    con.Close();
                }

                LoadProducts();
            }
        }
    }
}