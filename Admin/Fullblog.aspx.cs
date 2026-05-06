using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data.SqlClient;
using System.IO;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class Admin_Fullblog: System.Web.UI.Page
{
    SqlConnection con = new SqlConnection(ConfigurationManager.ConnectionStrings["mycon"].ConnectionString);
    protected void btnSubmit_Click(object sender, EventArgs e)
    {
        // 1️⃣ Server-side validation for mandatory fields
        if (string.IsNullOrWhiteSpace(txtTitle.Text) ||
            string.IsNullOrWhiteSpace(txtContent.Text) ||
            string.IsNullOrWhiteSpace(txtCategory.Text) ||
            string.IsNullOrWhiteSpace(txtAuthor.Text))
        {
            lblMessage.Text = "⚠ Please fill all mandatory fields: Title, Content, Category, Author.";
            lblMessage.ForeColor = System.Drawing.Color.Red;
            return;
        }

        try
        {
            // 2️⃣ Upload image files safely
            string mainImagePath = SaveFile(fuMainImage, "uploads/blogs/");
            string innerImage1Path = SaveFile(fuInnerImage1, "uploads/blogs/");
            string innerImage2Path = SaveFile(fuInnerImage2, "uploads/blogs/");
            string authorImagePath = SaveFile(fuAuthorImage, "uploads/authors/");

            // 3️⃣ Insert into database using 'using' for safety
            string query = @"INSERT INTO Blog 
                        (Title, Content, ImageUrl, InnerImage1, InnerImage2, 
                         QuoteText, QuoteAuthor, Category, Tags, 
                         Author, AuthorBio, AuthorImage) 
                         VALUES 
                        (@Title, @Content, @ImageUrl, @InnerImage1, @InnerImage2, 
                         @QuoteText, @QuoteAuthor, @Category, @Tags, 
                         @Author, @AuthorBio, @AuthorImage)";

            using (SqlConnection con = new SqlConnection(ConfigurationManager.ConnectionStrings["mycon"].ConnectionString))
            using (SqlCommand cmd = new SqlCommand(query, con))
            {
                // Add parameters safely
                cmd.Parameters.AddWithValue("@Title", txtTitle.Text.Trim());
                cmd.Parameters.AddWithValue("@Content", txtContent.Text.Trim());
                cmd.Parameters.AddWithValue("@ImageUrl", mainImagePath ?? "");
                cmd.Parameters.AddWithValue("@InnerImage1", innerImage1Path ?? "");
                cmd.Parameters.AddWithValue("@InnerImage2", innerImage2Path ?? "");
                cmd.Parameters.AddWithValue("@QuoteText", txtQuoteText.Text.Trim());
                cmd.Parameters.AddWithValue("@QuoteAuthor", txtQuoteAuthor.Text.Trim());
                cmd.Parameters.AddWithValue("@Category", txtCategory.Text.Trim());
                cmd.Parameters.AddWithValue("@Tags", txtTags.Text.Trim());
                cmd.Parameters.AddWithValue("@Author", txtAuthor.Text.Trim());
                cmd.Parameters.AddWithValue("@AuthorBio", txtAuthorBio.Text.Trim());
                cmd.Parameters.AddWithValue("@AuthorImage", authorImagePath ?? "");

                con.Open();
                cmd.ExecuteNonQuery();
            }

            // 4️⃣ Success message
            lblMessage.Text = "✅ Blog saved successfully!";
            lblMessage.ForeColor = System.Drawing.Color.Green;

            // 5️⃣ Clear form
            txtTitle.Text = "";
            txtContent.Text = "";
            txtQuoteText.Text = "";
            txtQuoteAuthor.Text = "";
            txtCategory.Text = "";
            txtTags.Text = "";
            txtAuthor.Text = "";
            txtAuthorBio.Text = "";
        }
        catch (Exception ex)
        {
            lblMessage.Text = "❌ Error: " + ex.Message;
            lblMessage.ForeColor = System.Drawing.Color.Red;
        }
    }



    // File Save Helper
    private string SaveFile(System.Web.UI.WebControls.FileUpload fileUpload, string folderPath)
    {
        if (fileUpload.HasFile)
        {
            string fileName = Path.GetFileName(fileUpload.FileName);
            string savePath = Server.MapPath("~/" + folderPath);

            // Create directory if not exists
            if (!Directory.Exists(savePath))
                Directory.CreateDirectory(savePath);

            string fullPath = Path.Combine(savePath, fileName);
            fileUpload.SaveAs(fullPath);

            return folderPath + fileName; // return relative path for DB
        }
        return null;
    }
}
