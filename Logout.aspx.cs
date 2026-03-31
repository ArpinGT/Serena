using System;
using System.Web;

namespace Serena
{
    public partial class Logout : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            // 1. Clear all session variables (UserID, FullName, Role, etc.)
            Session.Clear();

            // 2. Destroy the session entirely
            Session.Abandon();

            // 3. Remove the authentication cookie if you are using FormsAuthentication
            if (Request.Cookies["ASP.NET_SessionId"] != null)
            {
                Response.Cookies["ASP.NET_SessionId"].Value = string.Empty;
                Response.Cookies["ASP.NET_SessionId"].Expires = DateTime.Now.AddMonths(-20);
            }

            // 4. Redirect to Register page as requested
            Response.Redirect("Register.aspx");
        }
    }
}