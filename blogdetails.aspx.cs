using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;

public partial class _blogdetails : System.Web.UI.Page
{
    SqlConnection con = new SqlConnection(ConfigurationManager.ConnectionStrings["mycon"].ConnectionString);

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            if (Request.QueryString["id"] != null)
            {
                int blogId = Convert.ToInt32(Request.QueryString["id"]);
                GetBlog(blogId);
            }
            else
            {
                // If no id, go back to blog listing page
                Response.Redirect("blog.aspx");
            }
        }
    }

    private void GetBlog(int id)
    {
        try
        {
            string query = "SELECT * FROM Blog WHERE BlogID = @BlogID";
            SqlCommand cmd = new SqlCommand(query, con);
            cmd.Parameters.AddWithValue("@BlogID", id);

            SqlDataAdapter da = new SqlDataAdapter(cmd);
            DataTable dt = new DataTable();
            da.Fill(dt);

            if (dt.Rows.Count > 0)
            {
                rptBlog.DataSource = dt;
                rptBlog.DataBind();

                string blogTitle = dt.Rows[0]["Title"].ToString();
                Page.Title = blogTitle + " | Blog Details";
            }
            else
            {
                Response.Redirect("blog.aspx");
            }
        }
        catch (Exception ex)
        {
            Response.Write("<script>alert('Error: " + ex.Message + "');</script>");
        }
    }
}
