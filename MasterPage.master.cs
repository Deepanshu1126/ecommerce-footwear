using System;
using System.Configuration;
using System.Data.SqlClient;
using System.Web;
using System.Web.UI;

public partial class MasterPage : System.Web.UI.MasterPage
{
    // Connection string from Web.config
    private readonly string connStr = ConfigurationManager.ConnectionStrings["mycon"].ConnectionString;

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            BindBrandCategories();

            // ✅ Show cart count (guest or user)
            BindCartCount();

            // ✅ Show/hide login/logout links
            if (Session["UserEmail"] != null)
            {
                liLogin.Visible = false;
                liRegister.Visible = false;
                liLogout.Visible = true;
            }
            else
            {
                liLogin.Visible = true;
                liRegister.Visible = true;
                liLogout.Visible = false;
            }
        }
    }

    // ---------------------- Logout ----------------------
    protected void btnLogout_Click(object sender, EventArgs e)
    {
        Session.Clear();
        Session.Abandon();
        Response.Redirect("index.aspx");
    }

    // ---------------------- Brand Category Binding ----------------------
    private void BindBrandCategories()
    {
        using (SqlConnection con = new SqlConnection(connStr))
        {
            string query = "SELECT BrandcatID, BrandcatName FROM Brandcat ORDER BY BrandcatName ASC";
            SqlCommand cmd = new SqlCommand(query, con);
            con.Open();

            SqlDataReader dr = cmd.ExecuteReader();
            rptBrandCategories.DataSource = dr;
            rptBrandCategories.DataBind();
        }
    }

    // ---------------------- Cart Item Count ----------------------
    private void BindCartCount()
    {
        string userEmail = GetUserOrGuestId(); // Guest or logged-in user

        using (SqlConnection con = new SqlConnection(connStr))
        {
            string query = "SELECT COUNT(DISTINCT ProductID) FROM Cart WHERE Email = @Email";
            SqlCommand cmd = new SqlCommand(query, con);
            cmd.Parameters.AddWithValue("@Email", userEmail);
            con.Open();

            int totalProducts = Convert.ToInt32(cmd.ExecuteScalar());
            lblCartCount.Text = totalProducts.ToString();
        }
    }

    // ---------------------- Search Functionality ----------------------
    protected void btnSearch_Click(object sender, EventArgs e)
    {
        string keyword = txtSearch.Text.Trim();

        if (!string.IsNullOrEmpty(keyword))
        {
            Response.Redirect("search.aspx?query=" + Server.UrlEncode(keyword));
        }
    }

    // ---------------------- Get User or Guest ID ----------------------
    private string GetUserOrGuestId()
    {
        // ✅ Logged-in user
        if (Session["UserEmail"] != null)
            return Session["UserEmail"].ToString();

        // ✅ Guest cookie
        HttpCookie cookie = Request.Cookies["GuestId"];
        if (cookie != null && !string.IsNullOrEmpty(cookie.Value))
            return cookie.Value;

        // ✅ Generate new guest ID
        string shortId = Guid.NewGuid().ToString("N").Substring(0, 5).ToUpper();
        string guestId = "Guest_" + shortId;

        HttpCookie newCookie = new HttpCookie("GuestId", guestId);
        newCookie.Expires = DateTime.Now.AddDays(30);
        Response.Cookies.Add(newCookie);

        return guestId;
    }
}
