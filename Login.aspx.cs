using System;
using System.Data.SqlClient;
using System.Web.UI;
using Serena.App_Code;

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

                // Get data using DBHelper
                using (System.Data.DataTableReader dr = DBHelper.GetData(query, new SqlParameter("@Email", email)).CreateDataReader())
                {
                    if (dr.Read())
                    {
                        string storedHash = dr["PasswordHash"].ToString();
                        bool isActive = Convert.ToBoolean(dr["IsActive"]);

                        if (!isActive)
                        {
                            ShowMessage("Your account is inactive.");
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
                            ShowMessage("Invalid Email or Password.");
                        }
                    }
                    else
                    {
                        ShowMessage("Invalid Email or Password.");
                    }
                }
            }
            catch (Exception ex)
            {
                ShowMessage("Error: " + ex.Message);
            }
        }

        // Helper to show messages
        private void ShowMessage(string message)
        {
            lblMessage.Text = message;
            lblMessage.ForeColor = System.Drawing.Color.Red;
        }
    }
}