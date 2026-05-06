using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Net;
using System.Net.Mail;
using System.Text.RegularExpressions;
using System.Web;
using System.Web.UI;

public partial class _register : System.Web.UI.Page
{
    string conStr = ConfigurationManager.ConnectionStrings["mycon"].ConnectionString;

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            if (Session["UserName"] != null)
            {
                Response.Redirect("index.aspx");
            }

            btnRegister.Enabled = false; // Disable register button until OTP verified
        }
    }

    // Password strength check
    private bool IsStrongPassword(string password)
    {
        string pattern = @"^(?=.*[a-z])(?=.*[A-Z])(?=.*\d)(?=.*[@$!%*?&])[A-Za-z\d@$!%*?&]{8,}$";
        return Regex.IsMatch(password, pattern);
    }

    // Send OTP button click
    protected void btnSendOTP_Click(object sender, EventArgs e)
    {
        string email = txtEmail.Text.Trim().ToLower();
        if (string.IsNullOrEmpty(email))
        {
            lblOtpStatus.Text = "⚠ Please enter your email.";
            lblOtpStatus.ForeColor = System.Drawing.Color.Red;
            return;
        }

        // Check if email is already registered
        using (SqlConnection con = new SqlConnection(conStr))
        {
            con.Open();
            using (SqlCommand cmd = new SqlCommand("SELECT COUNT(*) FROM Users WHERE Email=@Email", con))
            {
                cmd.Parameters.AddWithValue("@Email", email);
                int exists = (int)cmd.ExecuteScalar();
                if (exists > 0)
                {
                    lblOtpStatus.Text = "⚠ This email is already registered!";
                    lblOtpStatus.ForeColor = System.Drawing.Color.Red;
                    return;
                }
            }
        }

        // Generate OTP
        string otp = new Random().Next(100000, 999999).ToString();
        Session["RegisterOTP"] = otp;
        Session["RegisterOTPEmail"] = email;
        Session["RegisterOTPExpiry"] = DateTime.UtcNow.AddMinutes(10);

        // Send OTP via email
        try
        {
            using (MailMessage mm = new MailMessage("deepanshuchhipa11@gmail.com", email))
            {
                mm.Subject = "Your OTP Code";
                mm.Body = "Your OTP for registration is: " + otp + "\nThis OTP is valid for 10 minutes.";
                mm.IsBodyHtml = false;

                using (SmtpClient smtp = new SmtpClient("smtp.gmail.com", 587))
                {
                    smtp.Credentials = new NetworkCredential("deepanshuchhipa11@gmail.com", "dguihluczqnfmhhb"); // app password
                    smtp.EnableSsl = true;
                    smtp.Send(mm);
                }
            }

            lblOtpStatus.Text = "✅ OTP sent to email.";
            lblOtpStatus.ForeColor = System.Drawing.Color.Green;
        }
        catch (Exception ex)
        {
            lblOtpStatus.Text = "❌ Failed to send OTP: " + ex.Message;
            lblOtpStatus.ForeColor = System.Drawing.Color.Red;
        }
    }

    // Verify OTP button click
    protected void Button1_Click(object sender, EventArgs e)
    {
        string email = txtEmail.Text.Trim().ToLower();
        string enteredOtp = txtOTP.Text.Trim();

        if (Session["RegisterOTP"] == null || Session["RegisterOTPEmail"] == null || Session["RegisterOTPExpiry"] == null)
        {
            lblOtpStatus.Text = "⚠ Please request OTP first.";
            lblOtpStatus.ForeColor = System.Drawing.Color.Red;
            return;
        }

        string sessionOtp = Session["RegisterOTP"].ToString();
        string sessionEmail = Session["RegisterOTPEmail"].ToString();
        DateTime expiry = (DateTime)Session["RegisterOTPExpiry"];

        if (DateTime.UtcNow > expiry)
        {
            lblOtpStatus.Text = "⚠ OTP expired. Request a new one.";
            lblOtpStatus.ForeColor = System.Drawing.Color.Red;
            return;
        }

        if (enteredOtp == sessionOtp && email.Equals(sessionEmail, StringComparison.OrdinalIgnoreCase))
        {
            lblOtpStatus.Text = "✅ OTP verified successfully!";
            lblOtpStatus.ForeColor = System.Drawing.Color.Green;

            btnRegister.Enabled = true; // Enable register button
        }
        else
        {
            lblOtpStatus.Text = "❌ Invalid OTP.";
            lblOtpStatus.ForeColor = System.Drawing.Color.Red;
            btnRegister.Enabled = false;
        }
    }

    // Register button click
    protected void btnRegister_Click(object sender, EventArgs e)
    {
        if (!btnRegister.Enabled)
        {
            lblOtpStatus.Text = "⚠ Verify OTP first!";
            lblOtpStatus.ForeColor = System.Drawing.Color.Red;
            return;
        }

        string firstName = txtFirstName.Text.Trim();
        string lastName = txtLastName.Text.Trim();
        string email = txtEmail.Text.Trim().ToLower();
        string password = txtPassword.Text.Trim();
        string confirmPassword = txtConfirmPassword.Text.Trim();
        object birthDateValue = DBNull.Value;
        if (!string.IsNullOrWhiteSpace(txtBirthdate.Text))
            birthDateValue = txtBirthdate.Text;

        if (password != confirmPassword)
        {
            lblOtpStatus.Text = "⚠ Passwords do not match!";
            lblOtpStatus.ForeColor = System.Drawing.Color.Red;
            return;
        }

        if (!IsStrongPassword(password))
        {
            lblOtpStatus.Text = "⚠ Password must be at least 8 characters, include uppercase, lowercase, digit, and special character!";
            lblOtpStatus.ForeColor = System.Drawing.Color.Red;
            return;
        }

        using (SqlConnection con = new SqlConnection(conStr))
        {
            con.Open();

            // Double-check email
            using (SqlCommand checkCmd = new SqlCommand("SELECT COUNT(*) FROM Users WHERE Email=@Email", con))
            {
                checkCmd.Parameters.AddWithValue("@Email", email);
                int exists = (int)checkCmd.ExecuteScalar();
                if (exists > 0)
                {
                    lblOtpStatus.Text = "⚠ This email is already registered!";
                    lblOtpStatus.ForeColor = System.Drawing.Color.Red;
                    return;
                }
            }

            string insertQuery = @"INSERT INTO Users 
                (FirstName, LastName, Email, Password, ConfirmPassword, Birthdate, IsVerified) 
                VALUES (@FirstName, @LastName, @Email, @Password, @ConfirmPassword, @Birthdate, @IsVerified)";

            using (SqlCommand cmd = new SqlCommand(insertQuery, con))
            {
                cmd.Parameters.AddWithValue("@FirstName", firstName);
                cmd.Parameters.AddWithValue("@LastName", lastName);
                cmd.Parameters.AddWithValue("@Email", email);
                cmd.Parameters.AddWithValue("@Password", password); // ⚠ Hash recommended
                cmd.Parameters.AddWithValue("@ConfirmPassword", confirmPassword);
                cmd.Parameters.AddWithValue("@Birthdate", birthDateValue);
                cmd.Parameters.AddWithValue("@IsVerified", 1);
                cmd.ExecuteNonQuery();
            }
        }

        // Clear OTP session
        Session.Remove("RegisterOTP");
        Session.Remove("RegisterOTPEmail");
        Session.Remove("RegisterOTPExpiry");

        // Set session for logged-in user
        Session["UserName"] = firstName + " " + lastName;
        Session["UserEmail"] = email;

        // Merge guest cart into new user cart
        MergeGuestCartToUser(email);

        // Redirect to homepage
        Response.Redirect("Index.aspx");
    }

    // ---------------------- Merge Guest Cart ----------------------
    private void MergeGuestCartToUser(string userEmail)
    {
        HttpCookie cookie = Request.Cookies["GuestId"];
        if (cookie == null || string.IsNullOrEmpty(cookie.Value))
            return;

        string guestId = cookie.Value;

        using (SqlConnection conn = new SqlConnection(conStr))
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
}
