using System;
using System.Data.SqlClient;
using System.Configuration;
using System.IO;

public partial class Admin_testimonial : System.Web.UI.Page
{
    SqlConnection con = new SqlConnection(ConfigurationManager.ConnectionStrings["mycon"].ConnectionString);

    protected void Page_Load(object sender, EventArgs e)
    {
    }

    protected void btnSubmit_Click(object sender, EventArgs e)
    {
        try
        {
            string fileName = "";
            string filePath = "";

            // Save uploaded image
            if (fuClientImage.HasFile)
            {
                fileName = Path.GetFileName(fuClientImage.FileName);

                // Yeh DB aur <img src> ke liye save hoga
                filePath = "/Foot-wear/Admin/Uploads/testimonial/" + fileName;

                // Yeh physical path ke liye (server pe save karne ke liye)
                string serverPath = Server.MapPath("~" + filePath);

                // Ensure directory exists
                string directory = Path.GetDirectoryName(serverPath);
                if (!Directory.Exists(directory))
                {
                    Directory.CreateDirectory(directory);
                }

                fuClientImage.SaveAs(serverPath);
            }



            // SQL insert
            string query = @"INSERT INTO testimonial
                            (ClientName, ClientImage, Feedback, DisplayOrder, CreatedDate) 
                            VALUES (@ClientName, @ClientImage, @Feedback, @DisplayOrder, GETDATE())";

            SqlCommand cmd = new SqlCommand(query, con);
            cmd.Parameters.AddWithValue("@ClientName", txtClientName.Text.Trim());
            cmd.Parameters.AddWithValue("@ClientImage", filePath); 
            cmd.Parameters.AddWithValue("@Feedback", txtFeedback.Text.Trim());
            cmd.Parameters.AddWithValue("@DisplayOrder", string.IsNullOrEmpty(txtDisplayOrder.Text) ? 0 : Convert.ToInt32(txtDisplayOrder.Text));

            con.Open();
            cmd.ExecuteNonQuery();
            con.Close();

            lblMessage.Text = "✅ Testimonial added successfully!";
            lblMessage.ForeColor = System.Drawing.Color.Green;

            // clear fields
            txtClientName.Text = "";
            txtDesignation.Text = "";
            txtFeedback.Text = "";
            txtDisplayOrder.Text = "0";
        }
        catch (Exception ex)
        {
            lblMessage.Text = "❌ Error: " + ex.Message;
            lblMessage.ForeColor = System.Drawing.Color.Red;
        }
    }
}
