using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.IO;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Serena.Admin
{
    public partial class Products : System.Web.UI.Page
    {
        string strcon = ConfigurationManager.ConnectionStrings["SerenaDB"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["Role"] == null || Session["Role"].ToString() != "Admin")
                Response.Redirect("~/Default.aspx");

            if (!IsPostBack) BindProducts();
        }

        private void BindProducts()
        {
            using (SqlConnection con = new SqlConnection(strcon))
            {
                SqlDataAdapter sda = new SqlDataAdapter("SELECT * FROM Products ORDER BY ProductID DESC", con);
                DataTable dt = new DataTable();
                sda.Fill(dt);
                gvProducts.DataSource = dt;
                gvProducts.DataBind();
            }
        }

        protected void btnOpenAdd_Click(object sender, EventArgs e)
        {
            ClearForm();
            litModalTitle.Text = "Add New Product";
            pnlModal.Visible = true;
        }

        protected void btnSave_Click(object sender, EventArgs e)
        {
            string imgFileName = hfProductID.Value != "" ? "" : "no-image.png"; // Placeholder

            if (fuProductImage.HasFile)
            {
                imgFileName = Guid.NewGuid() + Path.GetExtension(fuProductImage.FileName);
                fuProductImage.SaveAs(Server.MapPath("~/Uploads/") + imgFileName);
            }

            using (SqlConnection con = new SqlConnection(strcon))
            {
                string query = hfProductID.Value == ""
                    ? "INSERT INTO Products (ProductName, Price, Stock, Category, ImageURL) VALUES (@name, @price, @stock, @cat, @img)"
                    : "UPDATE Products SET ProductName=@name, Price=@price, Stock=@stock, Category=@cat" + (fuProductImage.HasFile ? ", ImageURL=@img" : "") + " WHERE ProductID=@id";

                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@name", txtProductName.Text.Trim());
                cmd.Parameters.AddWithValue("@price", Convert.ToDecimal(txtPrice.Text));
                cmd.Parameters.AddWithValue("@stock", Convert.ToInt32(txtStock.Text));
                cmd.Parameters.AddWithValue("@cat", ddlCategory.SelectedValue);
                if (fuProductImage.HasFile || hfProductID.Value == "") cmd.Parameters.AddWithValue("@img", imgFileName);
                if (hfProductID.Value != "") cmd.Parameters.AddWithValue("@id", hfProductID.Value);

                con.Open();
                cmd.ExecuteNonQuery();
            }
            pnlModal.Visible = false;
            BindProducts();
        }

        protected void gvProducts_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            int id = Convert.ToInt32(e.CommandArgument);
            if (e.CommandName == "EditProduct")
            {
                LoadProductForEdit(id);
            }
            else if (e.CommandName == "DeleteProduct")
            {
                DeleteProduct(id);
            }
        }

        private void LoadProductForEdit(int id)
        {
            using (SqlConnection con = new SqlConnection(strcon))
            {
                SqlCommand cmd = new SqlCommand("SELECT * FROM Products WHERE ProductID=@id", con);
                cmd.Parameters.AddWithValue("@id", id);
                con.Open();
                SqlDataReader dr = cmd.ExecuteReader();
                if (dr.Read())
                {
                    hfProductID.Value = dr["ProductID"].ToString();
                    txtProductName.Text = dr["ProductName"].ToString();
                    txtPrice.Text = dr["Price"].ToString();
                    txtStock.Text = dr["Stock"].ToString();
                    ddlCategory.SelectedValue = dr["Category"].ToString();
                    litModalTitle.Text = "Edit Product";
                    pnlModal.Visible = true;
                }
            }
        }

        private void DeleteProduct(int id)
        {
            using (SqlConnection con = new SqlConnection(strcon))
            {
                SqlCommand cmd = new SqlCommand("DELETE FROM Products WHERE ProductID=@id", con);
                cmd.Parameters.AddWithValue("@id", id);
                con.Open();
                cmd.ExecuteNonQuery();
            }
            BindProducts();
        }

        protected void btnCancel_Click(object sender, EventArgs e) { pnlModal.Visible = false; }

        private void ClearForm()
        {
            hfProductID.Value = "";
            txtProductName.Text = "";
            txtPrice.Text = "";
            txtStock.Text = "";
            ddlCategory.SelectedIndex = 0;
        }
    }
}