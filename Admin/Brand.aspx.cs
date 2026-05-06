using System;
using System.Configuration;
using System.Data.SqlClient;
using System.IO;

public partial class Admin_Brand : System.Web.UI.Page
{
    string cs = ConfigurationManager.ConnectionStrings["mycon"].ConnectionString;

    protected void Page_Load(object sender, EventArgs e)
    {

    }

    protected void btnSubmit_Click(object sender, EventArgs e)
    {
        if (string.IsNullOrWhiteSpace(txtBrandName.Text))
        {
            lblMessage.ForeColor = System.Drawing.Color.Red;
            lblMessage.Text = "⚠ Please enter a brand name before submitting!";
            return; // Stop further execution
        }

        try
        {
            string brandName = txtBrandName.Text.Trim();
            string fileName = "";
            string fileExtension = "";

            using (SqlConnection con = new SqlConnection(cs))
            {
                // Step 1: Insert brand name first and get BrandID
                string insertQuery = "INSERT INTO Brand (BrandName) OUTPUT INSERTED.BrandID VALUES (@BrandName)";
                SqlCommand cmd = new SqlCommand(insertQuery, con);
                cmd.Parameters.AddWithValue("@BrandName", brandName);

                con.Open();
                int newBrandID = (int)cmd.ExecuteScalar();
                con.Close();

                if (fuBrandImage.HasFile)
                {
                    fileExtension = Path.GetExtension(fuBrandImage.FileName);
                    fileName = newBrandID + fileExtension;

                    string savePath = Server.MapPath("~/Admin/Uploads/Brand/");

                    if (!Directory.Exists(savePath))
                    {
                        Directory.CreateDirectory(savePath);
                    }

                    fuBrandImage.SaveAs(Path.Combine(savePath, fileName));

                    // Step 3: Update BrandLogo path in the same record
                    string updateQuery = "UPDATE Brand SET BrandLogo = @BrandLogo WHERE BrandID = @BrandID";
                    SqlCommand updateCmd = new SqlCommand(updateQuery, con);
                    updateCmd.Parameters.AddWithValue("@BrandLogo", "Admin/Uploads/Brand/" + fileName);
                    updateCmd.Parameters.AddWithValue("@BrandID", newBrandID);

                    con.Open();
                    updateCmd.ExecuteNonQuery();
                    con.Close();

                    imgPreview.ImageUrl = "Admin/Uploads/Brand/" + fileName;
                }

                lblMessage.ForeColor = System.Drawing.Color.Green;
                lblMessage.Text = "✅ Brand added successfully!";
                txtBrandName.Text = "";
            }
        }
        catch (Exception ex)
        {
            lblMessage.ForeColor = System.Drawing.Color.Red;
            lblMessage.Text = "Error: " + ex.Message;
        }
    }
}
