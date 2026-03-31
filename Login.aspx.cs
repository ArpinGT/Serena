using System;
using System.Data.SqlClient;
using System.Web.UI;

namespace Serena
{
    public partial class Login : Page
    {
        protected void Page_Load(object sender, EventArgs e) { }

        protected void btnLogin_Click(object sender, EventArgs e)
        {
            try
            {
                string email = txtEmail.Text.Trim();
                string password = txtPassword.Text.Trim();

                string query = "SELECT UserID, FullName, PasswordHash, Role, IsActive FROM Users WHERE Email=@Email";

                using (SqlDataReader dr = DBHelper.GetData(query, new SqlParameter("@Email", email)).CreateDataReader())
                {
                    if (dr.Read())
                    {
                        string storedHash = dr["PasswordHash"].ToString();
                        bool isActive = Convert.ToBoolean(dr["IsActive"]);

                        if (!isActive)
                        {
                            lblMessage.Text = "Your account is inactive.";
                            lblMessage.ForeColor = System.Drawing.Color.Red;
                            return;
                        }

                        if (PasswordHelper.VerifyPassword(password, storedHash))
                        {
                            // Set session
                            Session["UserID"] = dr["UserID"];
                            Session["FullName"] = dr["FullName"];
                            Session["Role"] = dr["Role"];

                            Response.Redirect("Default.aspx", false);
                            Context.ApplicationInstance.CompleteRequest();
                        }
                        else
                        {
                            lblMessage.Text = "Invalid Email or Password.";
                            lblMessage.ForeColor = System.Drawing.Color.Red;
                        }
                    }
                    else
                    {
                        lblMessage.Text = "Invalid Email or Password.";
                        lblMessage.ForeColor = System.Drawing.Color.Red;
                    }
                }
            }
            catch (Exception ex)
            {
                lblMessage.Text = "Error: " + ex.Message;
                lblMessage.ForeColor = System.Drawing.Color.Red;
            }
        }
    }
}