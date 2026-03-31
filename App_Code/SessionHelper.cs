using System;
using System.Web;
namespace Serena.App_Code
{
    public static class SessionHelper
    {
        public static bool IsLoggedIn()
        {
            return HttpContext.Current.Session["UserID"] != null;
        }

        public static bool IsAdmin()
        {
            object role = HttpContext.Current.Session["Role"];
            return role != null && role.ToString() == "Admin";
        }

        public static int UserID()
        {
            object userId = HttpContext.Current.Session["UserID"];
            return userId != null ? Convert.ToInt32(userId) : 0;
        }

        public static string UserName()
        {
            object fullName = HttpContext.Current.Session["FullName"];
            return fullName != null ? fullName.ToString() : string.Empty;
        }

        public static string UserRole()
        {
            object role = HttpContext.Current.Session["Role"];
            return role != null ? role.ToString() : string.Empty;
        }

        public static void Logout()
        {
            HttpContext.Current.Session.Clear();
            HttpContext.Current.Session.Abandon();
        }
    }
}