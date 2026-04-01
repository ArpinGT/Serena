using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI.WebControls;

namespace Serena.User
{
    public partial class Orders : System.Web.UI.Page
    {
        string connStr = ConfigurationManager.ConnectionStrings["SerenaDB"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadUserOrders();
            }
        }

        private void LoadUserOrders()
        {
            if (Session["UserID"] == null)
            {
                lblMessage.Text = "Please login to view your orders.";
                rptOrders.Visible = false;
                pnlNoOrders.Visible = true;
                return;
            }

            int userId = Convert.ToInt32(Session["UserID"]);

            using (SqlConnection con = new SqlConnection(connStr))
            {
                string query = @"SELECT * FROM Orders 
                                 WHERE UserID=@userId 
                                 ORDER BY OrderDate DESC";

                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@userId", userId);

                SqlDataAdapter da = new SqlDataAdapter(cmd);
                DataTable dtOrders = new DataTable();
                da.Fill(dtOrders);

                if (dtOrders.Rows.Count > 0)
                {
                    rptOrders.DataSource = dtOrders;
                    rptOrders.DataBind();
                    pnlNoOrders.Visible = false;
                    rptOrders.Visible = true;
                }
                else
                {
                    pnlNoOrders.Visible = true;
                    rptOrders.Visible = false;
                }
            }
        }

        protected void rptOrders_ItemDataBound(object sender, RepeaterItemEventArgs e)
        {
            if (e.Item.ItemType == ListItemType.Item || e.Item.ItemType == ListItemType.AlternatingItem)
            {
                DataRowView drv = (DataRowView)e.Item.DataItem;
                int orderId = Convert.ToInt32(drv["OrderID"]);

                Repeater rptOrderItems = (Repeater)e.Item.FindControl("rptOrderItems");

                using (SqlConnection con = new SqlConnection(connStr))
                {
                    string query = @"SELECT oi.Quantity, oi.UnitPrice, oi.SubTotal, p.ProductName
                                     FROM OrderItems oi
                                     INNER JOIN Products p ON oi.ProductID = p.ProductID
                                     WHERE oi.OrderID=@orderId";

                    SqlCommand cmd = new SqlCommand(query, con);
                    cmd.Parameters.AddWithValue("@orderId", orderId);

                    SqlDataAdapter da = new SqlDataAdapter(cmd);
                    DataTable dtItems = new DataTable();
                    da.Fill(dtItems);

                    rptOrderItems.DataSource = dtItems;
                    rptOrderItems.DataBind();
                }
            }
        }
    }
}