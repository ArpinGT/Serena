using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI.WebControls;

namespace Serena.Admin
{
    public partial class Users : System.Web.UI.Page
    {
        string strcon = ConfigurationManager.ConnectionStrings["SerenaDB"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["Role"] == null || Session["Role"].ToString() != "Admin")
                Response.Redirect("~/Default.aspx");

            if (!IsPostBack) BindUsers();
        }

        private void BindUsers()
        {
            using (SqlConnection con = new SqlConnection(strcon))
            {
                SqlDataAdapter sda = new SqlDataAdapter("SELECT * FROM Users ORDER BY UserID DESC", con);
                DataTable dt = new DataTable();
                sda.Fill(dt);
                gvUsers.DataSource = dt;
                gvUsers.DataBind();
            }
        }

        protected void btnOpenAddUser_Click(object sender, EventArgs e)
        {
            litUserModalTitle.Text = "Register New User";
            hfUserID.Value = "";
            txtFullName.Text = "";
            txtEmail.Text = "";
            ddlRole.SelectedValue = "Member";
            chkIsActive.Checked = true;
            pnlUserModal.Visible = true;
        }

        protected void gvUsers_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            int id = Convert.ToInt32(e.CommandArgument);
            if (e.CommandName == "EditUser")
            {
                using (SqlConnection con = new SqlConnection(strcon))
                {
                    SqlCommand cmd = new SqlCommand("SELECT * FROM Users WHERE UserID=@id", con);
                    cmd.Parameters.AddWithValue("@id", id);
                    con.Open();
                    SqlDataReader dr = cmd.ExecuteReader();
                    if (dr.Read())
                    {
                        hfUserID.Value = dr["UserID"].ToString();
                        txtFullName.Text = dr["FullName"].ToString();
                        txtEmail.Text = dr["Email"].ToString();
                        ddlRole.SelectedValue = dr["Role"].ToString();
                        chkIsActive.Checked = Convert.ToBoolean(dr["IsActive"]);
                        litUserModalTitle.Text = "Edit User Account";
                        pnlUserModal.Visible = true;
                    }
                }
            }
            else if (e.CommandName == "DeleteUser")
            {
                using (SqlConnection con = new SqlConnection(strcon))
                {
                    SqlCommand cmd = new SqlCommand("UPDATE Users SET IsActive=0 WHERE UserID=@id", con);
                    cmd.Parameters.AddWithValue("@id", id);
                    con.Open();
                    cmd.ExecuteNonQuery();
                }
                BindUsers();
            }
        }

        protected void btnUserSave_Click(object sender, EventArgs e)
        {
            using (SqlConnection con = new SqlConnection(strcon))
            {
                SqlCommand cmd = new SqlCommand();
                cmd.Connection = con;

                if (hfUserID.Value == "")
                {
                    // New user: insert with hashed password
                    string defaultPassword = "user123";
                    string hashedPassword = Serena.App_Code.PasswordHelper.HashPassword(defaultPassword);

                    cmd.CommandText = @"INSERT INTO Users (FullName, Email, PasswordHash, Role, IsActive, CreatedAt)
                                        VALUES (@name, @email, @pass, @role, @active, GETDATE())";
                    cmd.Parameters.AddWithValue("@pass", hashedPassword);
                }
                else
                {
                    // Existing user: update
                    cmd.CommandText = "UPDATE Users SET FullName=@name, Email=@email, Role=@role, IsActive=@active WHERE UserID=@id";
                    cmd.Parameters.AddWithValue("@id", hfUserID.Value);
                }

                cmd.Parameters.AddWithValue("@name", txtFullName.Text.Trim());
                cmd.Parameters.AddWithValue("@email", txtEmail.Text.Trim());
                cmd.Parameters.AddWithValue("@role", ddlRole.SelectedValue);
                cmd.Parameters.AddWithValue("@active", chkIsActive.Checked);

                con.Open();
                cmd.ExecuteNonQuery();
            }

            pnlUserModal.Visible = false;
            BindUsers();
        }

        protected void btnUserCancel_Click(object sender, EventArgs e)
        {
            pnlUserModal.Visible = false;
        }

        protected string GetUserStatusStyle(string isActive)
        {
            // Avoid shorthand 'border:1px solid;' without a color to prevent CSS parse errors.
            string baseStyle = "padding:4px 10px; border-radius:6px; font-size:0.75rem; font-weight:600; display:inline-block; border-width:1px; border-style:solid;";
            return isActive == "True"
                ? "color:#16a34a; background-color:#f0fdf4; border-color:#dcfce7; " + baseStyle
                : "color:#dc2626; background-color:#fef2f2; border-color:#fee2e2; " + baseStyle;
        }
        protected string GetUserStatusText(string isActive)
        {
            return isActive == "True" ? "Active" : "Inactive";
        }
    }
}