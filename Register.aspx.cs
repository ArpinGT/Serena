using System;
using System.Data.SqlClient;
using System.Web.UI;

namespace Serena
{
    public partial class Register : Page
    {
        protected void Page_Load(object sender, EventArgs e) { }

        protected void btnRegister_Click(object sender, EventArgs e)
        {
            if (!Page.IsValid) return;

            try
            {
                string email = txtEmail.Text.Trim();
                string password = txtPassword.Text.Trim();
                string fullName = txtFirstName.Text.Trim() + " " + txtLastName.Text.Trim();

                // Check if email exists
                string checkQuery = "SELECT COUNT(*) FROM Users WHERE Email=@Email";
                int exists = (int)Serena.App_Code.DBHelper.ExecuteScalar(checkQuery, new SqlParameter("@Email", email));

                if (exists > 0)
                {
                    lblStatus.Text = "This email is already registered.";
                    lblStatus.Style["color"] = "red";
                    return;
                }

                // Insert with hashed password
                string hashedPassword = Serena.App_Code.PasswordHelper.HashPassword(password);
                string insertQuery = @"INSERT INTO Users (FullName, Email, PasswordHash, Role, IsActive, CreatedAt)
                                       VALUES (@FullName, @Email, @Pass, 'Member', 1, GETDATE())";

                int result = Serena.App_Code.DBHelper.Execute(insertQuery,
                    new SqlParameter("@FullName", fullName),
                    new SqlParameter("@Email", email),
                    new SqlParameter("@Pass", hashedPassword)
                );

                if (result > 0)
                {
                    lblStatus.Text = "Registration successful! Redirecting...";
                    lblStatus.Style["color"] = "green";
                    string script = "setTimeout(function(){ window.location.href='Login.aspx'; }, 2000);";
                    ClientScript.RegisterStartupScript(this.GetType(), "Redirect", script, true);
                }
            }
            catch (Exception ex)
            {
                lblStatus.Text = "Database Error: " + ex.Message;
                lblStatus.Style["color"] = "red";
            }
        }
    }
}