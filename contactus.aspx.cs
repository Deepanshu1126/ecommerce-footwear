using System;
using System.Configuration;
using System.Data.SqlClient;
using System.Web.UI;

public partial class _contactus : System.Web.UI.Page
{
    string cs = ConfigurationManager.ConnectionStrings["mycon"].ConnectionString;

    protected void Page_Load(object sender, EventArgs e)
    {

    }

    protected void btnSend_Click(object sender, EventArgs e)
    {
        try
        {
            using (SqlConnection con = new SqlConnection(cs))
            {
                string query = "INSERT INTO ContactMessages (Name, Email, Subject, Message) VALUES (@Name, @Email, @Subject, @Message)";
                SqlCommand cmd = new SqlCommand(query, con);

                cmd.Parameters.AddWithValue("@Name", txtName.Text.Trim());
                cmd.Parameters.AddWithValue("@Email", txtEmail.Text.Trim());
                cmd.Parameters.AddWithValue("@Subject", txtSubject.Text.Trim());
                cmd.Parameters.AddWithValue("@Message", txtMessage.Text.Trim());

                con.Open();
                cmd.ExecuteNonQuery();
            }

            lblStatus.Text = "✅ Your message has been sent!";
            lblStatus.ForeColor = System.Drawing.Color.Green;

            txtName.Text = "";
            txtEmail.Text = "";
            txtSubject.Text = "";
            txtMessage.Text = "";
        }
        catch (Exception ex)
        {
            lblStatus.Text = "❌ Error: " + ex.Message;
            lblStatus.ForeColor = System.Drawing.Color.Red;
        }
    }

    protected void btnSubscribe_Click(object sender, EventArgs e)
    {
        if (txtNewsletterEmail.Text.Trim() == "")
        {
            lblNewsletterMsg.Text = "Please enter email!";
            return;
        }

        using (SqlConnection con = new SqlConnection(cs))
        {
            string query = "INSERT INTO ContactMessages (Name, Email, Subject, Message) " +
                           "VALUES (@Name, @Email, @Subject, @Message)";

            SqlCommand cmd = new SqlCommand(query, con);
            cmd.Parameters.AddWithValue("@Name", "Newsletter Subscriber");
            cmd.Parameters.AddWithValue("@Email", txtNewsletterEmail.Text.Trim());
            cmd.Parameters.AddWithValue("@Subject", "Newsletter Subscription");
            cmd.Parameters.AddWithValue("@Message", "Subscribed to newsletter");

            con.Open();
            cmd.ExecuteNonQuery();
            con.Close();
        }

        lblNewsletterMsg.Text = "✅ Subscription successful!";
        txtNewsletterEmail.Text = "";
    }
}
