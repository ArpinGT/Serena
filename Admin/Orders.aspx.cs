using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI.WebControls;

namespace Serena.Admin
{
    public partial class Orders : System.Web.UI.Page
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
                BindOrders();
            }
        }

        protected void ddlStatus_SelectedIndexChanged(object sender, EventArgs e)
        {
            BindOrders();
        }

        private void BindOrders()
        {
            try
            {
                using (SqlConnection con = new SqlConnection(strcon))
                {
                    string statusFilter = ddlStatus.SelectedValue;
                    string query = @"SELECT o.OrderID, u.FullName as CustomerName, o.OrderDate, o.TotalAmount, o.OrderStatus as Status 
                                     FROM Orders o 
                                     JOIN Users u ON o.UserID = u.UserID";

                    if (statusFilter != "All")
                    {
                        query += " WHERE o.OrderStatus = @status";
                    }
                    query += " ORDER BY o.OrderDate DESC";

                    SqlCommand cmd = new SqlCommand(query, con);
                    if (statusFilter != "All")
                    {
                        cmd.Parameters.AddWithValue("@status", statusFilter);
                    }

                    SqlDataAdapter sda = new SqlDataAdapter(cmd);
                    DataTable dt = new DataTable();
                    sda.Fill(dt);
                    gvOrders.DataSource = dt;
                    gvOrders.DataBind();
                }
            }
            catch (Exception) { /* Log error */ }
        }

        protected void gvOrders_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            if (e.CommandName == "ViewOrder")
            {
                string orderId = e.CommandArgument.ToString();
                Response.Redirect("OrderDetails.aspx?id=" + orderId);
            }
        }

        // Shared Style Helper
        protected string GetStatusStyle(string status)
        {
            string baseStyle = "padding:4px 10px; border-radius:20px; font-size:0.75rem; font-weight:600; display:inline-block;";
            switch (status?.Trim())
            {
                case "Pending":
                    return "color:#b45309; background-color:#fff7ed; border:1px solid #fed7aa; " + baseStyle;
                case "Processing":
                    return "color:#1d4ed8; background-color:#eff6ff; border:1px solid #dbeafe; " + baseStyle;
                case "Completed":
                    return "color:#15803d; background-color:#f0fdf4; border:1px solid #bbf7d0; " + baseStyle;
                case "Cancelled":
                    return "color:#b91c1c; background-color:#fef2f2; border:1px solid #fecaca; " + baseStyle;
                default:
                    return "color:#475569; background-color:#f8fafc; border:1px solid #e2e8f0; " + baseStyle;
            }
        }
    }
}