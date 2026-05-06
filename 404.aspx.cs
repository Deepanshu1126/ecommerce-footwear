using System;
using System.Data.SqlClient;  // ✅ Add this
using System.Web.UI;

public partial class _404 : System.Web.UI.Page
{
    // ✅ Make sure your connection string name matches Web.config
    string cs = System.Configuration.ConfigurationManager.ConnectionStrings["mycon"].ConnectionString;

    protected void Page_Load(object sender, EventArgs e)
    {
    }

    protected void btnSubscribe_Click(object sender, EventArgs e)
    {
        if (txtNewsletterEmail.Text.Trim() == "")
        {
            lblNewsletterMsg.Text = "Please enter email!";
            lblNewsletterMsg.ForeColor = System.Drawing.Color.Red;
            return;
        }

        try
        {
            using (SqlConnection con = new SqlConnection(cs))
            {
                string query = "INSERT INTO Newsletter (Email) VALUES (@Email)";
                // ✅ Use Newsletter table, not ContactMessages

                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@Email", txtNewsletterEmail.Text.Trim());

                con.Open();
                cmd.ExecuteNonQuery();
            }

            lblNewsletterMsg.Text = "✅ Subscription successful!";
            lblNewsletterMsg.ForeColor = System.Drawing.Color.Green;
            txtNewsletterEmail.Text = "";
        }
        catch (Exception ex)
        {
            lblNewsletterMsg.Text = "Something went wrong! Please try again.";
            lblNewsletterMsg.ForeColor = System.Drawing.Color.Red;
        }
    }
}
