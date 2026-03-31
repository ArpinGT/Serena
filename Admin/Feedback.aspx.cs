using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI.WebControls;

namespace Serena.Admin
{
    public partial class Feedback : System.Web.UI.Page
    {
        string strcon = ConfigurationManager.ConnectionStrings["SerenaDB"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["Role"] == null || Session["Role"].ToString() != "Admin")
            {
                Response.Redirect("~/Default.aspx");
                return;
            }

            if (!IsPostBack)
            {
                BindFeedback();
            }
        }

        private void BindFeedback()
        {
            try
            {
                using (SqlConnection con = new SqlConnection(strcon))
                {
                    // If you don't have a CustomerName in the Feedback table, 
                    // join with Users table as shown in previous examples.
                    string query = "SELECT * FROM Feedback ORDER BY Date DESC";
                    SqlDataAdapter sda = new SqlDataAdapter(query, con);
                    DataTable dt = new DataTable();
                    sda.Fill(dt);
                    gvFeedback.DataSource = dt;
                    gvFeedback.DataBind();
                }
            }
            catch (Exception)
            {
                // Handle error
            }
        }

        protected void gvFeedback_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            int feedbackId = Convert.ToInt32(e.CommandArgument);

            if (e.CommandName == "DeleteFeedback")
            {
                DeleteFeedback(feedbackId);
            }
            else if (e.CommandName == "ReplyFeedback")
            {
                // Logic to open a reply form or redirect to an email client
                string emailQuery = "SELECT Email FROM Feedback WHERE FeedbackID = " + feedbackId;
                // You can redirect to a custom reply page here
                // Response.Redirect("Reply.aspx?id=" + feedbackId);
            }
        }

        private void DeleteFeedback(int id)
        {
            try
            {
                using (SqlConnection con = new SqlConnection(strcon))
                {
                    con.Open();
                    SqlCommand cmd = new SqlCommand("DELETE FROM Feedback WHERE FeedbackID = @id", con);
                    cmd.Parameters.AddWithValue("@id", id);
                    cmd.ExecuteNonQuery();
                    BindFeedback(); // Refresh the list
                }
            }
            catch (Exception)
            {
                // Handle error
            }
        }
    }
}