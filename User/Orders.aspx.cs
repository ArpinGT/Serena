using Serena.App_Code;
using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Serena.User
{
    public partial class Orders : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["UserID"] == null)
            {
                Response.Redirect("~/Login.aspx");
                return;
            }

            if (!IsPostBack) { return; }
            {
                LoadOrders();
            }
        }

        private void LoadOrders()
        {
            try
            {
                int userId = Convert.ToInt32(Session["UserID"]);

                string query = @"
                    SELECT OrderID, OrderDate, TotalAmount, PaymentMethod, OrderStatus, DeliveryAddress
                    FROM Orders
                    WHERE UserID = @UserID
                    ORDER BY OrderDate DESC";

                DataTable dtOrders = DBHelper.GetData(query, new SqlParameter("@UserID", userId));

                if (dtOrders.Rows.Count > 0)
                {
                    rptOrders.DataSource = dtOrders;
                    rptOrders.DataBind();
                    pnlNoOrders.Visible = false;
                }
                else
                {
                    rptOrders.DataSource = null;
                    rptOrders.DataBind();
                    pnlNoOrders.Visible = true;
                }
            }
            catch (Exception ex)
            {
                lblMessage.Text = "Error loading orders: " + ex.Message;
            }
        }

        protected void rptOrders_ItemDataBound(object sender, RepeaterItemEventArgs e)
        {
            if (e.Item.ItemType == ListItemType.Item || e.Item.ItemType == ListItemType.AlternatingItem)
            {
                int orderId = Convert.ToInt32(DataBinder.Eval(e.Item.DataItem, "OrderID"));
                Repeater rptOrderItems = (Repeater)e.Item.FindControl("rptOrderItems");

                string query = @"
                    SELECT 
                        oi.OrderItemID,
                        oi.OrderID,
                        oi.ProductID,
                        oi.Quantity,
                        oi.UnitPrice,
                        oi.SubTotal,
                        p.ProductName
                    FROM OrderItems oi
                    INNER JOIN Products p ON oi.ProductID = p.ProductID
                    WHERE oi.OrderID = @OrderID";

                DataTable dtItems = DBHelper.GetData(query, new SqlParameter("@OrderID", orderId));

                rptOrderItems.DataSource = dtItems;
                rptOrderItems.DataBind();
            }
        }

        public string GetStatusClass(string status)
        {
            switch (status.ToLower())
            {
                case "pending":
                    return "status-pending";
                case "processing":
                    return "status-processing";
                case "shipped":
                    return "status-shipped";
                case "delivered":
                    return "status-delivered";
                case "cancelled":
                    return "status-cancelled";
                default:
                    return "status-default";
            }
        }
    }
}