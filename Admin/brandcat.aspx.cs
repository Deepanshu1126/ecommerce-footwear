using System;
using System.Configuration;
using System.Data.SqlClient;
using System.Web.UI;

public partial class Admin_brandcat : System.Web.UI.Page
{
    // Get connection string from Web.config
    SqlConnection con = new SqlConnection(ConfigurationManager.ConnectionStrings["mycon"].ConnectionString);

    protected void Page_Load(object sender, EventArgs e)
    {

    }

    protected void btnSave_Click(object sender, EventArgs e)
    {
        try
        {
            string brandcatName = txtBrandcatName.Text.Trim();

            if (string.IsNullOrEmpty(brandcatName))
            {
                lblMessage.ForeColor = System.Drawing.Color.Red;
                lblMessage.Text = "Please enter a brand category name.";
                return;
            }

            // Check if the category already exists
            string checkQuery = "SELECT COUNT(*) FROM Brandcat WHERE BrandcatName = @BrandcatName";
            SqlCommand checkCmd = new SqlCommand(checkQuery, con);
            checkCmd.Parameters.AddWithValue("@BrandcatName", brandcatName);

            con.Open();
            int count = (int)checkCmd.ExecuteScalar();
            con.Close();

            if (count > 0)
            {
                lblMessage.ForeColor = System.Drawing.Color.Red;
                lblMessage.Text = "This brand category already exists.";
                return;
            }

            // Insert new Brandcat
            string insertQuery = "INSERT INTO Brandcat (BrandcatName) VALUES (@BrandcatName)";
            SqlCommand cmd = new SqlCommand(insertQuery, con);
            cmd.Parameters.AddWithValue("@BrandcatName", brandcatName);

            con.Open();
            cmd.ExecuteNonQuery();
            con.Close();

            lblMessage.ForeColor = System.Drawing.Color.Green;
            lblMessage.Text = "Brand category added successfully!";

            // Clear textbox
            txtBrandcatName.Text = "";
        }
        catch (Exception ex)
        {
            lblMessage.ForeColor = System.Drawing.Color.Red;
            lblMessage.Text = "Error: " + ex.Message;
        }
        finally
        {
            if (con.State == System.Data.ConnectionState.Open)
                con.Close();
        }
    }
}
