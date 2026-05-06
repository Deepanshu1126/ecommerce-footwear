using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;

public partial class _faq : System.Web.UI.Page
{
    string cs = ConfigurationManager.ConnectionStrings["mycon"].ConnectionString;

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            BindFAQ();
        }
    }

    // ✅ Load FAQs from DB
    private void BindFAQ()
    {
        using (SqlConnection con = new SqlConnection(cs))
        {
            string query = "SELECT FAQ_ID, Question, Answer FROM FAQ WHERE IsActive = 1 ORDER BY FAQ_ID DESC";
            SqlDataAdapter da = new SqlDataAdapter(query, con);
            DataTable dt = new DataTable();
            da.Fill(dt);

            rptFAQ.DataSource = dt;
            rptFAQ.DataBind();
        }
    }

    // ✅ Newsletter Insert Code
    protected void btnSubscribe_Click(object sender, EventArgs e)
    {
        if (txtNewsletterEmail.Text.Trim() == "")
        {
            lblNewsletterMsg.Text = "Please enter email!";
            lblNewsletterMsg.ForeColor = System.Drawing.Color.Red;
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
        }

        lblNewsletterMsg.Text = "✅ Subscription successful!";
        lblNewsletterMsg.ForeColor = System.Drawing.Color.Green;
        txtNewsletterEmail.Text = "";
    }
}
