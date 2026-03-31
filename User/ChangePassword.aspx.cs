using System;
using System.Configuration;
using System.Data.SqlClient;

namespace Serena.User
{
    public partial class ChangePassword : System.Web.UI.Page
    {
        string strcon = ConfigurationManager.ConnectionStrings["SerenaDB"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            // Security Check: Redirect to login if session expired
            if (Session["UserID"] == null)
            {
                Response.Redirect("~/Login.aspx");
            }
        }

        protected void btnChangePassword_Click(object sender, EventArgs e)
        {
            if (Page.IsValid)
            {
                try
                {
                    using (SqlConnection con = new SqlConnection(strcon))
                    {
                        con.Open();

                        // 1. Verify if the Current Password is correct
                        string checkQuery = "SELECT COUNT(*) FROM Users WHERE UserID = @uid AND PasswordHash = @oldPass";
                        SqlCommand cmdCheck = new SqlCommand(checkQuery, con);
                        cmdCheck.Parameters.AddWithValue("@uid", Session["UserID"].ToString());
                        cmdCheck.Parameters.AddWithValue("@oldPass", txtCurrentPass.Text.Trim());

                        int isValid = (int)cmdCheck.ExecuteScalar();

                        if (isValid > 0)
                        {
                            // 2. Current password matches, now update to the new one
                            string updateQuery = "UPDATE Users SET PasswordHash = @newPass WHERE UserID = @uid";
                            SqlCommand cmdUpdate = new SqlCommand(updateQuery, con);
                            cmdUpdate.Parameters.AddWithValue("@newPass", txtNewPass.Text.Trim());
                            cmdUpdate.Parameters.AddWithValue("@uid", Session["UserID"].ToString());

                            int result = cmdUpdate.ExecuteNonQuery();

                            if (result > 0)
                            {
                                lblStatus.Text = "Password updated successfully!";
                                lblStatus.ForeColor = System.Drawing.Color.Green;

                                // Clear fields
                                txtCurrentPass.Text = "";
                                txtNewPass.Text = "";
                                txtConfirmPass.Text = "";
                            }
                        }
                        else
                        {
                            lblStatus.Text = "Current password is incorrect.";
                            lblStatus.ForeColor = System.Drawing.Color.Red;
                        }
                    }
                }
                catch (Exception ex)
                {
                    lblStatus.Text = "Error: " + ex.Message;
                    lblStatus.ForeColor = System.Drawing.Color.Red;
                }
            }
        }
    }
}