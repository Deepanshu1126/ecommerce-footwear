using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;

public partial class _About : System.Web.UI.Page
{
    string cs = ConfigurationManager.ConnectionStrings["mycon"].ConnectionString;

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            BindTeamMembers();
            BindBrands();
            BindAbout();
            BindTestimonials();
        }
    }

    private void BindTestimonials()
    {
        using (SqlConnection con = new SqlConnection(cs))
        {
            string query = "SELECT ClientName, ClientImage, Feedback FROM testimonial ORDER BY DisplayOrder ASC";
            SqlDataAdapter da = new SqlDataAdapter(query, con);
            DataTable dt = new DataTable();
            da.Fill(dt);

            rptTestimonials.DataSource = dt;
            rptTestimonials.DataBind();
        }
    }

    private void BindTeamMembers()
    {
        using (SqlConnection con = new SqlConnection(cs))
        {
            string query = "SELECT * FROM Team ORDER BY TeamId DESC";
            SqlDataAdapter da = new SqlDataAdapter(query, con);
            DataTable dt = new DataTable();
            da.Fill(dt);

            rptTeam.DataSource = dt;
            rptTeam.DataBind();
        }
    }

    private void BindBrands()
    {
        using (SqlConnection con = new SqlConnection(cs))
        {
            string query = "SELECT * FROM Brand ORDER BY BrandId DESC";
            SqlDataAdapter da = new SqlDataAdapter(query, con);
            DataTable dt = new DataTable();
            da.Fill(dt);

            rptBrands.DataSource = dt;
            rptBrands.DataBind();
        }
    }

    private void BindAbout()
    {
        using (SqlConnection con = new SqlConnection(cs))
        {
            string query = "SELECT * FROM About ORDER BY AboutId DESC";
            SqlDataAdapter da = new SqlDataAdapter(query, con);
            DataTable dt = new DataTable();
            da.Fill(dt);

            rptAbout.DataSource = dt;
            rptAbout.DataBind();
        }
    }

    protected void btnSubscribe_Click(object sender, EventArgs e)
    {
        if (txtNewsletterEmail.Text.Trim() == "")
        {
            lblNewsletterMsg.Text = "Please enter email!";
            return;
        }

        using (SqlConnection con = new SqlConnection(cs))  // ✅ fixed here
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
