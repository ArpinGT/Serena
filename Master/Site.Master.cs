using Serena.App_Code;
using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.Linq;
using System.Web.UI;

namespace Serena.Master
{
    public partial class MainLayout : System.Web.UI.MasterPage
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
                UpdateCartBadge();
            UpdateMenuBasedOnSession();
        }

        private void UpdateMenuBasedOnSession()
        {
            phGuest.Visible = false;
            phMember.Visible = false;
            phAdmin.Visible = false;

            var userId = Session["UserID"];
            var role = Session["Role"]?.ToString();

            if (userId == null)
                phGuest.Visible = true;
            else if (!string.IsNullOrEmpty(role) && role.Equals("Admin", StringComparison.OrdinalIgnoreCase))
                phAdmin.Visible = true;
            else
                phMember.Visible = true;
        }

        public void UpdateCartBadge()
        {
            int count = 0;

            if (Session["UserID"] != null)
            {
                int userId = Convert.ToInt32(Session["UserID"]);
                count = CartHelper.GetCartCountDB(userId);
            }
            else if (Session["Cart"] != null)
            {
                List<CartItem> cart = (List<CartItem>)Session["Cart"];
                count = cart.Sum(x => x.Quantity);
            }

            lblCartCount.InnerText = count.ToString();
        }
    }
}