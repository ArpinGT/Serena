using System;
using System.Configuration;
using System.Data.SqlClient;

namespace Serena.User
{
    public partial class Profile : System.Web.UI.Page
    {
        string strcon = ConfigurationManager.ConnectionStrings["SerenaDB"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["UserID"] == null)
            {
                Response.Redirect("~/Login.aspx");
                return;
            }

            if (!IsPostBack)
            {
                LoadUserProfile();
            }
        }

        private void LoadUserProfile()
        {
            try
            {
                using (SqlConnection con = new SqlConnection(strcon))
                {
                    con.Open();
                    string query = "SELECT FullName, Email, Phone, Address, Role, CreatedAt FROM Users WHERE UserID = @uid";
                    SqlCommand cmd = new SqlCommand(query, con);
                    cmd.Parameters.AddWithValue("@uid", Session["UserID"].ToString());
                    SqlDataReader dr = cmd.ExecuteReader();

                    if (dr.Read())
                    {
                        string name = dr["FullName"].ToString();
                        txtFullName.Text = name;
                        txtPhone.Text = dr["Phone"].ToString();
                        txtAddress.Text = dr["Address"].ToString();

                        // Static Sidebar Info
                        litSideName.Text = name;
                        litEmailStatic.Text = dr["Email"].ToString();
                        litRole.Text = dr["Role"].ToString();
                        litJoined.Text = Convert.ToDateTime(dr["CreatedAt"]).ToString("MMMM dd, yyyy");
                        litInitial.Text = name.Substring(0, 1).ToUpper();
                    }
                }
            }
            catch (Exception ex)
            {
                lblMsg.Text = "Error loading profile: " + ex.Message;
                lblMsg.ForeColor = System.Drawing.Color.Red;
            }
        }

        protected void btnUpdateProfile_Click(object sender, EventArgs e)
        {
            try
            {
                using (SqlConnection con = new SqlConnection(strcon))
                {
                    con.Open();
                    string query = "UPDATE Users SET FullName = @name, Phone = @phone, Address = @address WHERE UserID = @uid";
                    SqlCommand cmd = new SqlCommand(query, con);
                    cmd.Parameters.AddWithValue("@name", txtFullName.Text.Trim());
                    cmd.Parameters.AddWithValue("@phone", txtPhone.Text.Trim());
                    cmd.Parameters.AddWithValue("@address", txtAddress.Text.Trim());
                    cmd.Parameters.AddWithValue("@uid", Session["UserID"].ToString());

                    int rows = cmd.ExecuteNonQuery();
                    if (rows > 0)
                    {
                        lblMsg.Text = "Profile updated successfully!";
                        lblMsg.ForeColor = System.Drawing.Color.Green;

                        // Update Session Name in case it changed
                        Session["FullName"] = txtFullName.Text.Trim();
                        litSideName.Text = txtFullName.Text.Trim();
                    }
                }
            }
            catch (Exception ex)
            {
                lblMsg.Text = "Update failed: " + ex.Message;
                lblMsg.ForeColor = System.Drawing.Color.Red;
            }
        }
    }
}