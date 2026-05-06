using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI.WebControls;

public partial class _blog : System.Web.UI.Page
{
    SqlConnection con = new SqlConnection(ConfigurationManager.ConnectionStrings["mycon"].ConnectionString);
    int pageSize = 6; // blogs per page

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            BindBlogs(1);
        }
    }

    private void BindBlogs(int pageIndex)
    {
        int skip = (pageIndex - 1) * pageSize;

        string query = @"
            SELECT BlogId, Title, Content, ImageUrl, Category, Author, PublishedDate 
            FROM Blog 
            ORDER BY BlogId DESC
            OFFSET @Skip ROWS FETCH NEXT @PageSize ROWS ONLY;

            SELECT COUNT(*) FROM Blog;";

        SqlCommand cmd = new SqlCommand(query, con);
        cmd.Parameters.AddWithValue("@Skip", skip);
        cmd.Parameters.AddWithValue("@PageSize", pageSize);

        SqlDataAdapter da = new SqlDataAdapter(cmd);
        DataSet ds = new DataSet();
        da.Fill(ds);

        rptBlogs.DataSource = ds.Tables[0];
        rptBlogs.DataBind();

        int totalRecords = Convert.ToInt32(ds.Tables[1].Rows[0][0]);
        CreatePager(totalRecords, pageIndex);
    }

    private void CreatePager(int totalRecords, int currentPage)
    {
        int totalPages = (int)Math.Ceiling((double)totalRecords / pageSize);
        DataTable dt = new DataTable();

        dt.Columns.Add("PageNumber");
        dt.Columns.Add("PageText");
        dt.Columns.Add("Active");

        for (int i = 1; i <= totalPages; i++)
        {
            DataRow dr = dt.NewRow();
            dr["PageNumber"] = i;
            dr["PageText"] = i.ToString();
            dr["Active"] = (i == currentPage);
            dt.Rows.Add(dr);
        }

        rptPager.DataSource = dt;
        rptPager.DataBind();
    }

    protected void rptPager_ItemCommand(object source, RepeaterCommandEventArgs e)
    {
        if (e.CommandName == "Page")
        {
            BindBlogs(Convert.ToInt32(e.CommandArgument));
        }
    }
}
