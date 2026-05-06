using System;
using System.Configuration;
using System.Data.SqlClient;
using System.IO;
using System.Drawing;
using System.Drawing.Drawing2D;
using System.Drawing.Imaging;

public partial class Admin_Banner : System.Web.UI.Page
{
    private void SaveResizedImage(Stream sourceStream, string path, int width, int height)
    {
        try
        {
            if (!sourceStream.CanSeek)
            {
                throw new Exception("Stream cannot seek. Invalid image stream.");
            }

            sourceStream.Position = 0; // Reset the stream

            using (System.Drawing.Image originalImage = System.Drawing.Image.FromStream(sourceStream))
            {
                using (Bitmap resizedImage = new Bitmap(width, height))
                {
                    using (Graphics g = Graphics.FromImage(resizedImage))
                    {
                        g.SmoothingMode = SmoothingMode.AntiAlias;
                        g.InterpolationMode = InterpolationMode.HighQualityBicubic;
                        g.PixelOffsetMode = PixelOffsetMode.HighQuality;
                        g.Clear(Color.White);
                        g.DrawImage(originalImage, 0, 0, width, height);
                    }

                    string fullPath = Server.MapPath(path);
                    resizedImage.Save(fullPath, ImageFormat.Jpeg);
                }
            }
        }
        catch (Exception ex)
        {
            throw new Exception("Image resize failed: " + ex.Message);
        }
    }

    protected void btnSubmit_Click(object sender, EventArgs e)
    {
        try
        {
            string connStr = ConfigurationManager.ConnectionStrings["mycon"].ConnectionString;
            int nextId = 1;

            // 🔹 Step 1: Get next ID (MAX(Id) + 1)
            using (SqlConnection con = new SqlConnection(connStr))
            {
                string idQuery = "SELECT ISNULL(MAX(  BannerId), 0) + 1 FROM Banners"; // adjust column name if different
                using (SqlCommand cmd = new SqlCommand(idQuery, con))
                {
                    con.Open();
                    nextId = Convert.ToInt32(cmd.ExecuteScalar());
                }
            }

            // 🔹 Step 2: Create filename using nextId
            string img = "banner" + nextId + ".jpg";
            string folderPath = "~/Admin/Uploads/Banners/";
            string dbImagePath = folderPath + img;

            // 🔹 Step 3: Save and resize image
            if (fuImage.HasFile && fuImage.PostedFile.ContentLength > 0)
            {
                if (fuImage.PostedFile.ContentType.StartsWith("image"))
                {
                    SaveResizedImage(fuImage.PostedFile.InputStream, dbImagePath, 1920, 750);
                }
                else
                {
                    lblMessage.Text = "❌ Please upload a valid image file!";
                    return;
                }
            }
            else
            {
                lblMessage.Text = "❌ No image selected!";
                return;
            }

            // 🔹 Step 4: Insert into DB
            using (SqlConnection con = new SqlConnection(connStr))
            {
                string query = "INSERT INTO Banners (BannerTitle, Description, BannerImage, RedirectUrl) " +
                               "VALUES (@Title, @Desc, @Image, @Url)";
                using (SqlCommand cmd = new SqlCommand(query, con))
                {
                    cmd.Parameters.AddWithValue("@Title", txtTitle.Text.Trim());
                    cmd.Parameters.AddWithValue("@Desc", txtDescription.Text.Trim());
                    cmd.Parameters.AddWithValue("@Image", img); // store "bannerX.jpg"
                    cmd.Parameters.AddWithValue("@Url", txtUrl.Text.Trim());

                    con.Open();
                    cmd.ExecuteNonQuery();
                }
            }

            lblMessage.ForeColor = System.Drawing.Color.Green;
            lblMessage.Text = "✅ Banner added successfully!";
            txtTitle.Text = "";
            txtDescription.Text = "";
            txtUrl.Text = "";
        }
        catch (Exception ex)
        {
            lblMessage.ForeColor = System.Drawing.Color.Red;
            lblMessage.Text = "❌ Error: " + ex.Message;
        }
    }
}
