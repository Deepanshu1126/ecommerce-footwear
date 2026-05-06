using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data.SqlClient;
using System.IO;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class Admin_inbanner : System.Web.UI.Page
{
    SqlConnection con = new SqlConnection(ConfigurationManager.ConnectionStrings["mycon"].ConnectionString);

    protected void Page_Load(object sender, EventArgs e)
    {

    }
    protected void btnSubmit_Click(object sender, EventArgs e)
    {
        try
        {
            if (fuBannerImage.HasFile)
            {
                string folderPath = Server.MapPath("~/Admin/Uploads/Banners/");
                if (!Directory.Exists(folderPath))
                {
                    Directory.CreateDirectory(folderPath);
                }

                string fileName = Path.GetFileName(fuBannerImage.FileName);
                string filePath = folderPath + fileName;
                fuBannerImage.SaveAs(filePath);

                string dbPath = "~/Admin/Uploads/Banners/" + fileName;

                using (SqlCommand cmd = new SqlCommand("INSERT INTO inbanner (BannerTitle, BannerImage) VALUES (@Title, @Image)", con))
                {
                    cmd.Parameters.AddWithValue("@Title", txtBannerTitle.Text.Trim());
                    cmd.Parameters.AddWithValue("@Image", dbPath);

                    con.Open();
                    cmd.ExecuteNonQuery();
                    con.Close();
                }

                // Server-side update (in case user refreshes)
                imgPreview.ImageUrl = dbPath;
                lblMessage.ForeColor = System.Drawing.Color.Green;
                lblMessage.Text = "Banner saved successfully ✅";
            }
            else
            {
                lblMessage.ForeColor = System.Drawing.Color.Red;
                lblMessage.Text = "Please select a banner image!";
            }
        }
        catch (Exception ex)
        {
            lblMessage.ForeColor = System.Drawing.Color.Red;
            lblMessage.Text = "Error: " + ex.Message;
        }
    }
}
