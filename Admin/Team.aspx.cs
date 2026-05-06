using System;
using System.Data.SqlClient;
using System.Configuration;
using System.IO;

public partial class Admin_Team : System.Web.UI.Page
{
    string cs = ConfigurationManager.ConnectionStrings["mycon"].ConnectionString;

    protected void Page_Load(object sender, EventArgs e)
    {
        // No need to bind or show data
    }

    protected void btnSubmit_Click(object sender, EventArgs e)
    {
        if (fuImage.HasFile)
        {
            try
            {
                // Save uploaded image
                string folderPath = Server.MapPath("~/Admin/Uploads/Team/");
                if (!Directory.Exists(folderPath))
                {
                    Directory.CreateDirectory(folderPath);
                }

                string fileName = Path.GetFileName(fuImage.PostedFile.FileName);
                string filePath = Path.Combine(folderPath, fileName);
                fuImage.SaveAs(filePath);

                // Insert team member data into database
                using (SqlConnection con = new SqlConnection(cs))
                {
                    string query = @"INSERT INTO Team 
                                     (ImageUrl, MainTitle, SubTitle, Facebook, Twitter, GooglePlus) 
                                     VALUES 
                                     (@ImageUrl, @MainTitle, @SubTitle, @Facebook, @Twitter, @GooglePlus)";

                    using (SqlCommand cmd = new SqlCommand(query, con))
                    {
                        cmd.Parameters.AddWithValue("@ImageUrl", fileName);
                        cmd.Parameters.AddWithValue("@MainTitle", txtMainTitle.Text.Trim());
                        cmd.Parameters.AddWithValue("@SubTitle", txtSubTitle.Text.Trim());
                        cmd.Parameters.AddWithValue("@Facebook", txtFacebook.Text.Trim());
                        cmd.Parameters.AddWithValue("@Twitter", txtTwitter.Text.Trim());
                        cmd.Parameters.AddWithValue("@GooglePlus", txtGooglePlus.Text.Trim());

                        con.Open();
                        cmd.ExecuteNonQuery();
                    }
                }

                lblMessage.ForeColor = System.Drawing.Color.Green;
                lblMessage.Text = "✅ Team member added successfully!";

                // Optional: Clear form fields
                txtMainTitle.Text = "";
                txtSubTitle.Text = "";
                txtFacebook.Text = "";
                txtTwitter.Text = "";
                txtGooglePlus.Text = "";
            }
            catch (Exception ex)
            {
                lblMessage.ForeColor = System.Drawing.Color.Red;
                lblMessage.Text = "❌ Error: " + ex.Message;
            }
        }
        else
        {
            lblMessage.ForeColor = System.Drawing.Color.Red;
            lblMessage.Text = "❌ Please upload an image!";
        }
    }
}
