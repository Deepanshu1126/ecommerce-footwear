using System;
using System.Data.SqlClient;

public partial class Admin_Adminlogin : System.Web.UI.Page
{
    string connectionString = @"Data Source=ASUSTUF\SQLEXPRESS;Initial Catalog=Footwear;Integrated Security=True";

    protected void btnLogin_Click(object sender, EventArgs e)
    {
        string email = txtEmail.Text.Trim();
        string password = txtPassword.Text.Trim();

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

                string query = "SELECT COUNT(*) FROM Admin WHERE Email=@Email AND Password=@Password";
                using (SqlCommand cmd = new SqlCommand(query, conn))
                {
                    cmd.Parameters.AddWithValue("@Email", email);
                    cmd.Parameters.AddWithValue("@Password", password);

                    int count = (int)cmd.ExecuteScalar();

                    if (count > 0)
                    {
                        Session["AdminEmail"] = email;
                        Response.Write("<script>alert('Login successful! Redirecting...'); window.location='Dashboard.aspx';</script>");
                    }
                    else
                    {
                        Response.Write("<script>alert('Invalid admin email or password.');</script>");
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
