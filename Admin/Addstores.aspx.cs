using System;
using System.Data.SqlClient;
using System.Configuration;
using System.IO;

public partial class Admin_Addstores : System.Web.UI.Page
{
    SqlConnection con = new SqlConnection(ConfigurationManager.ConnectionStrings["mycon"].ConnectionString);

    protected void btnSubmit_Click(object sender, EventArgs e)
    {
        try
        {
            // ✅ Validate file
            if (!fuImage.HasFile)
            {
                lblMessage.Text = "⚠️ Please select an image to upload.";
                lblMessage.CssClass = "text-danger fw-bold";
                return;
            }

            // ✅ Validate city name
            string cityName = txtCityName.Text.Trim();
            if (string.IsNullOrEmpty(cityName))
            {
                lblMessage.Text = "⚠️ Please enter a city name.";
                lblMessage.CssClass = "text-danger fw-bold";
                return;
            }

            int newStoreId;

            // ✅ Step 1: Insert store (without image yet)
            using (SqlCommand cmdInsert = new SqlCommand(
                "INSERT INTO Stores (CityName, ImageUrl) OUTPUT INSERTED.StoreId VALUES (@CityName, '')", con))
            {
                cmdInsert.Parameters.AddWithValue("@CityName", cityName);

                con.Open();
                newStoreId = Convert.ToInt32(cmdInsert.ExecuteScalar());
                con.Close();
            }

            // ✅ Step 2: Define folder path for image saving
            string folderPath = Server.MapPath("~/Admin/Uploads/Stores/");
            if (!Directory.Exists(folderPath))
            {
                Directory.CreateDirectory(folderPath);
            }

            // ✅ Step 3: Get file extension
            string extension = Path.GetExtension(fuImage.FileName);

            // ✅ Step 4: Set image name = StoreId + extension
            string newFileName = newStoreId + extension;
            string filePath = Path.Combine(folderPath, newFileName);

            // ✅ Step 5: Save the file
            fuImage.SaveAs(filePath);

            // ✅ Step 6: Relative path for DB
            string dbPath = "Admin/Uploads/Stores/" + newFileName;

            // ✅ Step 7: Update record with image path
            using (SqlCommand cmdUpdate = new SqlCommand(
                "UPDATE Stores SET ImageUrl = @ImageUrl WHERE StoreId = @StoreId", con))
            {
                cmdUpdate.Parameters.AddWithValue("@ImageUrl", dbPath);
                cmdUpdate.Parameters.AddWithValue("@StoreId", newStoreId);

                con.Open();
                cmdUpdate.ExecuteNonQuery();
                con.Close();
            }

            // ✅ Step 8: Success message
            lblMessage.Text = "✅ Store added successfully!";
            lblMessage.CssClass = "text-success fw-bold";
            txtCityName.Text = "";
        }
        catch (Exception ex)
        {
            if (con.State == System.Data.ConnectionState.Open)
                con.Close();

            lblMessage.Text = "❌ Error: " + ex.Message;
            lblMessage.CssClass = "text-danger fw-bold";
        }
    }
}
