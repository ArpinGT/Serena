using Serena.App_Code;
using System;
using System.Data.SqlClient;
using System.Web;
using System.Web.UI;
using System.Collections.Generic;
using System.Linq;

namespace Serena
{
    public partial class Login : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            // If user is already logged in, redirect
            if (Session["UserID"] != null)
            {
                RedirectBasedOnRole();
            }
        }

        protected void btnLogin_Click(object sender, EventArgs e)
        {
            try
            {
                string email = txtEmail.Text.Trim();
                string password = txtPassword.Text.Trim();

                if (string.IsNullOrEmpty(email) || string.IsNullOrEmpty(password))
                {
                    ShowMessage("Please enter both email and password.");
                    return;
                }

                string query = "SELECT UserID, FullName, PasswordHash, Role, IsActive FROM Users WHERE Email=@Email";

                using (var dr = DBHelper.GetData(query, new SqlParameter("@Email", email)).CreateDataReader())
                {
                    if (dr.Read())
                    {
                        string storedHash = dr["PasswordHash"].ToString();
                        bool isActive = Convert.ToBoolean(dr["IsActive"]);

                        if (!isActive)
                        {
                            ShowMessage("Your account is inactive. Please contact support.");
                            return;
                        }

                        if (PasswordHelper.VerifyPassword(password, storedHash))
                        {
                            int userId = Convert.ToInt32(dr["UserID"]);
                            string fullName = dr["FullName"].ToString();
                            string role = dr["Role"].ToString();

                            // Set session variables
                            Session["UserID"] = userId;
                            Session["FullName"] = fullName;
                            Session["Role"] = role;
                            Session["LoginTime"] = DateTime.Now;

                            // Merge guest cart into DB if exists
                            CartHelper.MergeSessionCartToDB(userId);

                            // Redirect based on role
                            string redirectUrl = GetRedirectUrl(role);
                            ShowMessageAndRedirect("Login successful! Welcome back, " + fullName + "!", redirectUrl, 2000);
                        }
                        else
                        {
                            ShowMessage("Invalid email or password.");
                        }
                    }
                    else
                    {
                        ShowMessage("Invalid email or password.");
                    }
                }
            }
            catch (SqlException sqlEx)
            {
                // Log database error
                System.Diagnostics.Debug.WriteLine($"Database error: {sqlEx.Message}");
                ShowMessage("A database error occurred. Please try again later.");
            }
            catch (Exception ex)
            {
                // Log general error
                System.Diagnostics.Debug.WriteLine($"Login error: {ex.Message}");
                ShowMessage("An error occurred during login. Please try again.");
            }
        }

        private void MergeGuestCartToDatabase(int userId)
        {
            try
            {
                // Check if there's a guest cart in session
                var guestCart = Session["Cart"] as List<CartItem>;

                if (guestCart == null || !guestCart.Any())
                {
                    return;
                }

                string connStr = System.Configuration.ConfigurationManager.ConnectionStrings["SerenaDB"].ConnectionString;

                using (SqlConnection conn = new SqlConnection(connStr))
                {
                    conn.Open();
                    using (SqlTransaction transaction = conn.BeginTransaction())
                    {
                        try
                        {
                            foreach (var item in guestCart)
                            {
                                if (item == null || item.ProductID <= 0 || item.Quantity <= 0)
                                    continue;

                                // Check if product already exists in user's cart
                                string checkQuery = "SELECT Quantity FROM Cart WHERE UserID = @UserID AND ProductID = @ProductID";
                                using (SqlCommand checkCmd = new SqlCommand(checkQuery, conn, transaction))
                                {
                                    checkCmd.Parameters.AddWithValue("@UserID", userId);
                                    checkCmd.Parameters.AddWithValue("@ProductID", item.ProductID);

                                    object result = checkCmd.ExecuteScalar();

                                    if (result != null && result != DBNull.Value)
                                    {
                                        // Product exists, update quantity
                                        int existingQuantity = Convert.ToInt32(result);
                                        string updateQuery = "UPDATE Cart SET Quantity = @Quantity, UpdatedAt = GETDATE() WHERE UserID = @UserID AND ProductID = @ProductID";
                                        using (SqlCommand updateCmd = new SqlCommand(updateQuery, conn, transaction))
                                        {
                                            updateCmd.Parameters.AddWithValue("@Quantity", existingQuantity + item.Quantity);
                                            updateCmd.Parameters.AddWithValue("@UserID", userId);
                                            updateCmd.Parameters.AddWithValue("@ProductID", item.ProductID);
                                            updateCmd.ExecuteNonQuery();
                                        }
                                    }
                                    else
                                    {
                                        // Insert new cart item
                                        string insertQuery = "INSERT INTO Cart (UserID, ProductID, Quantity, CreatedAt) VALUES (@UserID, @ProductID, @Quantity, GETDATE())";
                                        using (SqlCommand insertCmd = new SqlCommand(insertQuery, conn, transaction))
                                        {
                                            insertCmd.Parameters.AddWithValue("@UserID", userId);
                                            insertCmd.Parameters.AddWithValue("@ProductID", item.ProductID);
                                            insertCmd.Parameters.AddWithValue("@Quantity", item.Quantity);
                                            insertCmd.ExecuteNonQuery();
                                        }
                                    }
                                }
                            }

                            transaction.Commit();

                            // Clear guest cart only after successful merge
                            Session.Remove("Cart");
                        }
                        catch
                        {
                            transaction.Rollback();
                            throw;
                        }
                    }
                }
            }
            catch (Exception ex)
            {
                // Log error but don't block login
                System.Diagnostics.Debug.WriteLine($"Error merging cart: {ex.Message}");
                // Optional: Show warning message
                // ShowMessage("Your cart could not be merged, but you have been logged in successfully.");
            }
        }

        private string GetRedirectUrl(string role)
        {
            return role.Equals("Admin", StringComparison.OrdinalIgnoreCase)
                ? "~/Admin/Dashboard.aspx"
                : "~/Products.aspx";
        }

        private void RedirectBasedOnRole()
        {
            string role = Session["Role"]?.ToString();
            string redirectUrl = GetRedirectUrl(role);
            Response.Redirect(redirectUrl);
        }

        private void ShowMessage(string message)
        {
            lblMessage.Text = message;
            lblMessage.ForeColor = System.Drawing.Color.Red;
            lblMessage.Visible = true;
        }

        private void ShowMessageAndRedirect(string message, string url, int delayMilliseconds)
        {
            lblMessage.Text = message;
            lblMessage.ForeColor = System.Drawing.Color.Green;
            lblMessage.Visible = true;

            string script = $"setTimeout(function(){{ window.location='{ResolveUrl(url)}'; }}, {delayMilliseconds});";
            ScriptManager.RegisterStartupScript(this, GetType(), "redirect", script, true);
        }
    }
}