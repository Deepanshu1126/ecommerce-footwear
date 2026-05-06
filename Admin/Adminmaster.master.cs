using System;
using System.Web;
using System.Web.UI;

public partial class Admin_Adminmaster : System.Web.UI.MasterPage
{
    protected void Page_Load(object sender, EventArgs e)
    {
        // ✅ Check if admin is logged in
        if (Session["Email"] == null)
        {
            string currentUrl = Request.RawUrl;

            // Prevent redirect loop (skip if already on login page)
            string currentPage = System.IO.Path.GetFileName(Request.Path);
            if (!currentPage.Equals("login.aspx", StringComparison.OrdinalIgnoreCase))
            {
                Response.Redirect("~/Admin/login.aspx?ReturnUrl=" + Server.UrlEncode(currentUrl));
            }
        }
    }
}
