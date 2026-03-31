using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Serena.Master
{
    public partial class MainLayout : System.Web.UI.MasterPage
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            //phGuest.Visible = false;
            //phMember.Visible = false;
            //phAdmin.Visible = false;

            //if (Session["UserID"] == null)
            //{
            //    phGuest.Visible = true;
            //}
            //else
            //{
            //    string role = Session["Role"].ToString();

            //    if (role == "Admin")
            //        phAdmin.Visible = true;
            //    else
            //        phMember.Visible = true;
            //}
        }
    }
}