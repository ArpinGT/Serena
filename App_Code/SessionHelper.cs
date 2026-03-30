using System;
using System.Web;

public static class SessionHelper
{
    // Check if a user is logged in
    public static bool IsLoggedIn()
    {
        return HttpContext.Current.Session["UserID"] != null;
    }

    // Check if the logged-in user is an admin
    public static bool IsAdmin()
    {
        object role = HttpContext.Current.Session["Role"];
        return role != null && role.ToString() == "Admin";
    }

    // Get the User ID, return 0 if not logged in
    public static int UserID()
    {
        object userId = HttpContext.Current.Session["UserID"];
        if (userId != null)
            return Convert.ToInt32(userId);
        else
            return 0;
    }

    // Get the User Name, return empty string if not set
    public static string UserName()
    {
        object fullName = HttpContext.Current.Session["FullName"];
        if (fullName != null)
            return fullName.ToString();
        else
            return string.Empty;
    }
}