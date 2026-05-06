using System;
using System.Data.SqlClient;
using System.Web.UI;

public partial class Admin_login : System.Web.UI.Page
{
    // ✅ Connection string
    string connectionString = @"Data Source=ASUSTUF\SQLEXPRESS;Initial Catalog=Footwear;Integrated Security=True";

    protected void Page_Load(object sender, EventArgs e)
    {
        // ✅ If already logged in, redirect to dashboard directly
        if (Session["Email"] != null)
        {
            Response.Redirect("~/Admin/Dashboard.aspx");
        }
    }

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
                        // ✅ Save session
                        Session["Email"] = email;

                        // ✅ Check if ReturnUrl exists (user came from another page)
                        string returnUrl = Request.QueryString["ReturnUrl"];
                        if (!string.IsNullOrEmpty(returnUrl))
                        {
                            Response.Redirect(returnUrl);
                        }
                        else
                        {
                            Response.Redirect("~/Admin/Dashboard.aspx");
                        }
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
