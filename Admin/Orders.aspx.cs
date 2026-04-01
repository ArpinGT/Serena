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

                    string query = @"
                        SELECT 
                            o.OrderID, 
                            u.FullName AS CustomerName, 
                            o.OrderDate, 
                            o.TotalAmount, 
                            o.OrderStatus AS Status
                        FROM Orders o
                        INNER JOIN Users u ON o.UserID = u.UserID";

                    if (statusFilter != "All")
                    {
                        query += " WHERE o.OrderStatus = @status";
                    }

                    query += " ORDER BY o.OrderDate DESC";

                    using (SqlCommand cmd = new SqlCommand(query, con))
                    {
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
            }
            catch (Exception ex)
            {
                Response.Write("<script>alert('Error loading orders: " + ex.Message.Replace("'", "") + "');</script>");
            }
        }

        protected void gvOrders_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            if (e.CommandName == "ViewOrder")
            {
                int orderId = Convert.ToInt32(e.CommandArgument);
                LoadOrderDetails(orderId);
            }
        }

        private void LoadOrderDetails(int orderId)
        {
            using (SqlConnection con = new SqlConnection(strcon))
            {
                string query = @"
                    SELECT 
                        o.OrderID,
                        u.FullName,
                        u.Email,
                        u.Phone,
                        o.OrderDate,
                        o.TotalAmount,
                        o.PaymentMethod,
                        o.OrderStatus,
                        o.DeliveryAddress
                    FROM Orders o
                    INNER JOIN Users u ON o.UserID = u.UserID
                    WHERE o.OrderID = @OrderID";

                using (SqlCommand cmd = new SqlCommand(query, con))
                {
                    cmd.Parameters.AddWithValue("@OrderID", orderId);
                    con.Open();

                    using (SqlDataReader dr = cmd.ExecuteReader())
                    {
                        if (dr.Read())
                        {
                            hfOrderID.Value = dr["OrderID"].ToString();
                            lblOrderID.Text = dr["OrderID"].ToString();
                            lblCustomerName.Text = dr["FullName"].ToString();
                            lblCustomerEmail.Text = dr["Email"].ToString();
                            lblCustomerPhone.Text = dr["Phone"] != DBNull.Value ? dr["Phone"].ToString() : "-";
                            lblOrderDate.Text = Convert.ToDateTime(dr["OrderDate"]).ToString("dd MMM yyyy hh:mm tt");
                            lblPaymentMethod.Text = dr["PaymentMethod"].ToString();
                            lblDeliveryAddress.Text = dr["DeliveryAddress"] != DBNull.Value ? dr["DeliveryAddress"].ToString() : "-";
                            lblTotalAmount.Text = "$" + Convert.ToDecimal(dr["TotalAmount"]).ToString("0.00");

                            // Safe status select
                            string dbStatus = dr["OrderStatus"] != DBNull.Value ? dr["OrderStatus"].ToString().Trim() : "";

                            ddlUpdateStatus.ClearSelection();

                            if (ddlUpdateStatus.Items.FindByValue(dbStatus) != null)
                            {
                                ddlUpdateStatus.SelectedValue = dbStatus;
                            }
                            else
                            {
                                ddlUpdateStatus.SelectedValue = "Pending";
                            }
                        }
                    }
                }
            }

            BindOrderItems(orderId);
            pnlOrderModal.Visible = true;
        }

        private void BindOrderItems(int orderId)
        {
            using (SqlConnection con = new SqlConnection(strcon))
            {
                string query = @"
                    SELECT 
                        p.ProductName,
                        oi.Quantity,
                        oi.UnitPrice,
                        oi.SubTotal
                    FROM OrderItems oi
                    INNER JOIN Products p ON oi.ProductID = p.ProductID
                    WHERE oi.OrderID = @OrderID";

                using (SqlCommand cmd = new SqlCommand(query, con))
                {
                    cmd.Parameters.AddWithValue("@OrderID", orderId);

                    SqlDataAdapter da = new SqlDataAdapter(cmd);
                    DataTable dt = new DataTable();
                    da.Fill(dt);

                    gvOrderItems.DataSource = dt;
                    gvOrderItems.DataBind();
                }
            }
        }

        protected void btnUpdateStatus_Click(object sender, EventArgs e)
        {
            if (string.IsNullOrEmpty(hfOrderID.Value)) return;

            int orderId = Convert.ToInt32(hfOrderID.Value);
            string newStatus = ddlUpdateStatus.SelectedValue;

            using (SqlConnection con = new SqlConnection(strcon))
            {
                string query = "UPDATE Orders SET OrderStatus = @Status WHERE OrderID = @OrderID";

                using (SqlCommand cmd = new SqlCommand(query, con))
                {
                    cmd.Parameters.AddWithValue("@Status", newStatus);
                    cmd.Parameters.AddWithValue("@OrderID", orderId);

                    con.Open();
                    cmd.ExecuteNonQuery();
                }
            }

            pnlOrderModal.Visible = false;
            BindOrders();
        }

        protected void btnCloseModal_Click(object sender, EventArgs e)
        {
            pnlOrderModal.Visible = false;
        }

        protected string GetStatusStyle(string status)
        {
            string baseStyle = "padding:4px 10px; border-radius:20px; font-size:0.75rem; font-weight:600; display:inline-block;";

            switch ((status ?? "").Trim())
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