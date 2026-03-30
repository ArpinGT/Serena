using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Xml.Linq;

namespace Serena
{
    public partial class Feedback : System.Web.UI.Page
    {
        // Ensure "SerenaDB" matches your Web.config connection string name
        string strcon = ConfigurationManager.ConnectionStrings["SerenaDB"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                // If user is logged in, auto-fill their name and email
                if (Session["UserID"] != null)
                {
                    txtName.Text = Session["FullName"]?.ToString();
                    // If you stored email in session during login, uncomment below:
                    // txtEmail.Text = Session["Email"]?.ToString();
                }
            }
        }

        protected void btnSubmitFeedback_Click(object sender, EventArgs e)
        {
            if (Page.IsValid)
            {
                try
                {
                    using (SqlConnection con = new SqlConnection(strcon))
                    {
                        con.Open();
                        string query = "INSERT INTO Feedback (UserID, Name, Email, Message, SubmittedAt) " +
                                       "VALUES (@UserID, @Name, @Email, @Message, GETDATE())";

                        using (SqlCommand cmd = new SqlCommand(query, con))
                        {
                            // If user is logged in, use their ID. Otherwise, send NULL.
                            if (Session["UserID"] != null)
                            {
                                cmd.Parameters.AddWithValue("@UserID", Session["UserID"].ToString());
                            }
                            else
                            {
                                cmd.Parameters.AddWithValue("@UserID", DBNull.Value);
                            }

                            cmd.Parameters.AddWithValue("@Name", txtName.Text.Trim());
                            cmd.Parameters.AddWithValue("@Email", txtEmail.Text.Trim());
                            cmd.Parameters.AddWithValue("@Message", txtMessage.Text.Trim());

                            int rows = cmd.ExecuteNonQuery();

                            if (rows > 0)
                            {
                                lblStatus.Text = "Feedback submitted successfully!";
                                lblStatus.ForeColor = System.Drawing.Color.Green;

                                // Clear the message box after success
                                txtMessage.Text = "";
                                if (Session["UserID"] == null)
                                {
                                    txtName.Text = "";
                                    txtEmail.Text = "";
                                }
                            }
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