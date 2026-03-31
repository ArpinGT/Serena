using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;

namespace Serena.Admin
{
    public partial class Dashboard : System.Web.UI.Page
    {
        private string strcon = ConfigurationManager.ConnectionStrings["SerenaDB"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            // Security: Ensure only Admin can access
            if (Session["Role"] == null || Session["Role"].ToString() != "Admin")
            {
                Response.Redirect("~/Default.aspx");
                return;
            }

            if (!IsPostBack)
            {
                LoadDashboardData();
            }
        }

        private void LoadDashboardData()
        {
            try
            {
                using (SqlConnection con = new SqlConnection(strcon))
                {
                    con.Open();

                    // 1. Fetch Counts
                    string countQuery = @"
                        SELECT 
                            (SELECT COUNT(*) FROM Products) as PCount,
                            (SELECT COUNT(*) FROM Orders) as OCount,
                            (SELECT COUNT(*) FROM Users) as UCount,
                            (SELECT COUNT(*) FROM Feedback) as FCount";

                    using (SqlCommand cmd = new SqlCommand(countQuery, con))
                    {
                        SqlDataReader dr = cmd.ExecuteReader();
                        if (dr.Read())
                        {
                            litTotalProducts.Text = dr["PCount"].ToString();
                            litTotalOrders.Text = dr["OCount"].ToString();
                            litTotalUsers.Text = dr["UCount"].ToString();
                            litTotalFeedback.Text = dr["FCount"].ToString();
                        }
                        dr.Close();
                    }

                    // 2. Fetch Recent Orders
                    string orderQuery = @"
                        SELECT TOP 5 o.OrderID, u.FullName, o.OrderDate, o.TotalAmount, o.OrderStatus 
                        FROM Orders o 
                        JOIN Users u ON o.UserID = u.UserID 
                        ORDER BY o.OrderDate DESC";

                    using (SqlDataAdapter sda = new SqlDataAdapter(orderQuery, con))
                    {
                        DataTable dt = new DataTable();
                        sda.Fill(dt);
                        gvOrders.DataSource = dt;
                        gvOrders.DataBind();
                    }
                }
            }
            catch (Exception)
            {
                // In production, log this error
            }
        }

        // Fixes the "Missing Colon" CSS error by moving logic to C#
        protected string GetStatusStyle(string status)
        {
            string baseStyle = "padding:4px 10px; border-radius:20px; font-size:0.75rem; font-weight:600; display:inline-block;";

            switch (status?.Trim())
            {
                case "Pending":
                    return "color:#b45309; background-color:#fff7ed; border:1px solid #fed7aa; " + baseStyle;
                case "Completed":
                case "Delivered":
                    return "color:#15803d; background-color:#f0fdf4; border:1px solid #bbf7d0; " + baseStyle;
                case "Cancelled":
                    return "color:#b91c1c; background-color:#fef2f2; border:1px solid #fecaca; " + baseStyle;
                default:
                    return "color:#475569; background-color:#f8fafc; border:1px solid #e2e8f0; " + baseStyle;
            }
        }
    }
}