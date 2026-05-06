using System;
using System.Data.SqlClient;
using System.Configuration;
using System.IO;

public partial class Admin_Staticbann : System.Web.UI.Page
{
    SqlConnection con = new SqlConnection(ConfigurationManager.ConnectionStrings["mycon"].ConnectionString);

    protected void btnSubmit_Click(object sender, EventArgs e)
    {
        try
        {
            if (fuImage.HasFile)
            {
                string folderPath = Server.MapPath("~/Admin/Uploads/Slider/");
                if (!Directory.Exists(folderPath))
                    Directory.CreateDirectory(folderPath);

                string fileName = Path.GetFileName(fuImage.FileName);
                string filePath = "Admin/Uploads/Slider/" + fileName;
                fuImage.SaveAs(folderPath + fileName);

                SqlCommand cmd = new SqlCommand(@"INSERT INTO staticBanner (Title, Subtitle, ImagePath, ButtonText, ButtonLink)
                                                  VALUES (@Title, @Subtitle, @ImagePath, @ButtonText, @ButtonLink)", con);
                cmd.Parameters.AddWithValue("@Title", txtTitle.Text);
                cmd.Parameters.AddWithValue("@Subtitle", txtSubtitle.Text);
                cmd.Parameters.AddWithValue("@ImagePath", filePath);
                cmd.Parameters.AddWithValue("@ButtonText", txtButtonText.Text);
                cmd.Parameters.AddWithValue("@ButtonLink", txtButtonLink.Text);

                con.Open();
                cmd.ExecuteNonQuery();
                con.Close();

                lblMessage.Text = "✅ Banner added successfully!";
                lblMessage.CssClass = "text-success fw-bold";

                txtTitle.Text = txtSubtitle.Text = txtButtonText.Text = txtButtonLink.Text = "";
            }
            else
            {
                lblMessage.Text = "⚠️ Please select an image to upload.";
                lblMessage.CssClass = "text-danger fw-bold";
            }
        }
        catch (Exception ex)
        {
            lblMessage.Text = "❌ Error: " + ex.Message;
            lblMessage.CssClass = "text-danger fw-bold";
        }
    }
}
