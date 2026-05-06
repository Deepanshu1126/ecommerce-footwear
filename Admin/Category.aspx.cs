using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data.SqlClient;
using System.IO;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class Admin_Category : System.Web.UI.Page
{
    SqlConnection con = new SqlConnection(ConfigurationManager.ConnectionStrings["mycon"].ConnectionString);

    protected void Page_Load(object sender, EventArgs e)
    {

    }
    protected void btnSave_Click(object sender, EventArgs e)
    {
        try
        {
            string categoryName = txtCategoryName.Text.Trim();
            string fileName = "";

            con.Open();

            // 1. Insert category without image
            string query = "INSERT INTO Category (CategoryName, CreatedDate) VALUES (@CategoryName, GETDATE()); SELECT SCOPE_IDENTITY();";
            SqlCommand cmd = new SqlCommand(query, con);
            cmd.Parameters.AddWithValue("@CategoryName", categoryName);

            // Get the inserted CategoryID
            int categoryId = Convert.ToInt32(cmd.ExecuteScalar());

            // 2. Handle image upload
            if (fuCategoryImage.HasFile)
            {
                string folderPath = Server.MapPath("~/Admin/Uploads/Categories/");
                if (!Directory.Exists(folderPath))
                {
                    Directory.CreateDirectory(folderPath);
                }

                // Save image with CategoryID as filename
                string ext = Path.GetExtension(fuCategoryImage.FileName); // keep original extension
                fileName = categoryId + ext;
                string fullPath = Path.Combine(folderPath, fileName);
                fuCategoryImage.SaveAs(fullPath);

                // 3. Update category with image filename only
                string updateQuery = "UPDATE Category SET CategoryImage = @CategoryImage WHERE CategoryID = @CategoryID";
                SqlCommand updateCmd = new SqlCommand(updateQuery, con);
                updateCmd.Parameters.AddWithValue("@CategoryImage", fileName); // store only filename
                updateCmd.Parameters.AddWithValue("@CategoryID", categoryId);
                updateCmd.ExecuteNonQuery();
            }

            con.Close();

            // 4. Display success message and reset fields
            lblMessage.ForeColor = System.Drawing.Color.Green;
            lblMessage.Text = "Category saved successfully!";
            txtCategoryName.Text = "";
            imgCategoryPreview.ImageUrl = ""; // clear preview
        }
        catch (Exception ex)
        {
            if (con.State == System.Data.ConnectionState.Open)
                con.Close();

            lblMessage.ForeColor = System.Drawing.Color.Red;
            lblMessage.Text = "Error: " + ex.Message;
        }
    }
}
