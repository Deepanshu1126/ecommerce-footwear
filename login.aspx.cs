using System;
using System.Data;
using System.Data.SqlClient;
using System.Web;
using System.Web.UI;

public partial class _login : Page
{
    string connectionString = @"Data Source=ASUSTUF\SQLEXPRESS;Initial Catalog=Footwear;Integrated Security=True";

    protected void login_Click(object sender, EventArgs e)
    {
        string email = txtemail.Text.Trim();
        string password = txtCurrentPassword.Text;

        if (string.IsNullOrEmpty(email) || string.IsNullOrEmpty(password))
        {
            Response.Write("<script>alert('Please enter both email and password.');</script>");
            return;
        }

        try
        {
            using (SqlConnection conn = new SqlConnection(connectionString))
            {
                conn.Open();

                string query = "SELECT COUNT(*) FROM Users WHERE Email = @Email AND Password = @Password";
                using (SqlCommand cmd = new SqlCommand(query, conn))
                {
                    cmd.Parameters.AddWithValue("@Email", email);
                    cmd.Parameters.AddWithValue("@Password", password);

                    int result = (int)cmd.ExecuteScalar();

                    if (result > 0)
                    {
                        Session["UserEmail"] = email;

                        // Merge guest cart into user cart safely
                        MergeGuestCartToUser(email);

                        Response.Write("<script>alert('Login successful!'); window.location='Index.aspx';</script>");
                    }
                    else
                    {
                        Response.Write("<script>alert('Invalid email or password.');</script>");
                    }
                }
            }
        }
        catch (Exception ex)
        {
            Response.Write("<script>alert('Error: " + ex.Message.Replace("'", "") + "');</script>");
        }
    }

    // ---------------------- Merge Guest Cart Safely ----------------------
    private void MergeGuestCartToUser(string userEmail)
    {
        HttpCookie cookie = Request.Cookies["GuestId"];
        if (cookie == null || string.IsNullOrEmpty(cookie.Value))
            return;

        string guestId = cookie.Value;

        using (SqlConnection conn = new SqlConnection(connectionString))
        {
            conn.Open();

            // Read all guest cart items into DataTable
            string selectQuery = "SELECT ProductID, Quantity, Size FROM Cart WHERE Email=@GuestId";
            SqlCommand selectCmd = new SqlCommand(selectQuery, conn);
            selectCmd.Parameters.AddWithValue("@GuestId", guestId);

            DataTable dtGuestCart = new DataTable();
            using (SqlDataAdapter da = new SqlDataAdapter(selectCmd))
            {
                da.Fill(dtGuestCart);
            }

            // Loop through rows
            foreach (DataRow row in dtGuestCart.Rows)
            {
                int productId = row["ProductID"] != DBNull.Value ? Convert.ToInt32(row["ProductID"]) : 0;
                int quantity = row["Quantity"] != DBNull.Value ? Convert.ToInt32(row["Quantity"]) : 1;
                string size = row["Size"] != DBNull.Value ? row["Size"].ToString() : "";

                if (productId == 0) continue;

                // Check if user already has same product+size
                string checkQuery = "SELECT COUNT(*) FROM Cart WHERE Email=@Email AND ProductID=@ProductID AND Size=@Size";
                SqlCommand checkCmd = new SqlCommand(checkQuery, conn);
                checkCmd.Parameters.AddWithValue("@Email", userEmail);
                checkCmd.Parameters.AddWithValue("@ProductID", productId);
                checkCmd.Parameters.AddWithValue("@Size", size);

                int exists = (int)checkCmd.ExecuteScalar();

                if (exists > 0)
                {
                    string updateQuery = "UPDATE Cart SET Quantity = Quantity + @Quantity WHERE Email=@Email AND ProductID=@ProductID AND Size=@Size";
                    SqlCommand updateCmd = new SqlCommand(updateQuery, conn);
                    updateCmd.Parameters.AddWithValue("@Quantity", quantity);
                    updateCmd.Parameters.AddWithValue("@Email", userEmail);
                    updateCmd.Parameters.AddWithValue("@ProductID", productId);
                    updateCmd.Parameters.AddWithValue("@Size", size);
                    updateCmd.ExecuteNonQuery();
                }
                else
                {
                    string insertQuery = "INSERT INTO Cart (Email, ProductID, Quantity, Size) VALUES (@Email, @ProductID, @Quantity, @Size)";
                    SqlCommand insertCmd = new SqlCommand(insertQuery, conn);
                    insertCmd.Parameters.AddWithValue("@Email", userEmail);
                    insertCmd.Parameters.AddWithValue("@ProductID", productId);
                    insertCmd.Parameters.AddWithValue("@Quantity", quantity);
                    insertCmd.Parameters.AddWithValue("@Size", size);
                    insertCmd.ExecuteNonQuery();
                }
            }

            // Delete guest cart
            string deleteGuestCart = "DELETE FROM Cart WHERE Email=@GuestId";
            SqlCommand delCmd = new SqlCommand(deleteGuestCart, conn);
            delCmd.Parameters.AddWithValue("@GuestId", guestId);
            delCmd.ExecuteNonQuery();
        }

        // Delete guest cookie
        cookie.Expires = DateTime.Now.AddDays(-1);
        Response.Cookies.Add(cookie);
    }


    // ✅ Forgot password logic
    protected void forgotPassword_Click(object sender, EventArgs e)
    {
        string email = txtForgotEmail.Text.Trim();
        string newPassword = txtNewPassword.Text.Trim();
        string confirmPassword = txtConfirmNewPassword.Text.Trim();

        if (string.IsNullOrEmpty(email) || string.IsNullOrEmpty(newPassword) || string.IsNullOrEmpty(confirmPassword))
        {
            Response.Write("<script>alert('Please fill all fields.');</script>");
            return;
        }

        if (newPassword != confirmPassword)
        {
            Response.Write("<script>alert('New password and confirm password do not match.');</script>");
            return;
        }

        try
        {
            using (SqlConnection conn = new SqlConnection(connectionString))
            {
                conn.Open();

                string checkQuery = "SELECT COUNT(*) FROM Users WHERE Email = @Email";
                using (SqlCommand checkCmd = new SqlCommand(checkQuery, conn))
                {
                    checkCmd.Parameters.AddWithValue("@Email", email);
                    int exists = (int)checkCmd.ExecuteScalar();

                    if (exists > 0)
                    {
                        string updateQuery = "UPDATE Users SET Password = @Password WHERE Email = @Email";
                        using (SqlCommand updateCmd = new SqlCommand(updateQuery, conn))
                        {
                            updateCmd.Parameters.AddWithValue("@Password", newPassword);
                            updateCmd.Parameters.AddWithValue("@Email", email);
                            updateCmd.ExecuteNonQuery();

                            Response.Write("<script>alert('Password reset successful! Please login with new password.'); toggleForms();</script>");
                        }
                    }
                    else
                    {
                        Response.Write("<script>alert('Email not found. Please register first.');</script>");
                    }
                }
            }
        }
        catch (Exception ex)
        {
            Response.Write("<script>alert('Error: " + ex.Message.Replace("'", "") + "');</script>");
        }
    }
}
