using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data.SqlClient;
using System.IO;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class Admin_Aboutban : System.Web.UI.Page
{
    SqlConnection con = new SqlConnection(ConfigurationManager.ConnectionStrings["mycon"].ConnectionString);

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            // optional: load existing data if needed
        }
    }
    protected void btnSubmit_Click(object sender, EventArgs e)
    {
         try
        {
            string aboutName = txtAboutName.Text.Trim();
            string logoPath = "";

            // check if file uploaded
            if (fuAboutImage.HasFile)
            {
                string folderPath = Server.MapPath("~/Admin/Uploads/About/");

                if (!Directory.Exists(folderPath))
                {
                    Directory.CreateDirectory(folderPath);
                }

                string fileName = Path.GetFileName(fuAboutImage.FileName);
                string savePath = Path.Combine(folderPath, fileName);

                fuAboutImage.SaveAs(savePath);

                // store relative path in DB
                logoPath = "~/Admin/Uploads/About/" + fileName;

                // set preview
                imgPreview.ImageUrl = logoPath;
            }

            // --- FIXED QUERY (table name properly) ---
            string query = "INSERT INTO About (AboutName, AboutLogo) VALUES (@AboutName, @AboutLogo)";
            SqlCommand cmd = new SqlCommand(query, con);
            cmd.Parameters.AddWithValue("@AboutName", aboutName);
            cmd.Parameters.AddWithValue("@AboutLogo", string.IsNullOrEmpty(logoPath) ? (object)DBNull.Value : logoPath);

            con.Open();
            cmd.ExecuteNonQuery();
            con.Close();

            lblMessage.ForeColor = System.Drawing.Color.Green;
            lblMessage.Text = "About info saved successfully ✅";

            // clear fields
            txtAboutName.Text = "";
            imgPreview.ImageUrl = ""; // preview reset
        }
        catch (Exception ex)
        {
            lblMessage.ForeColor = System.Drawing.Color.Red;
            lblMessage.Text = "Error: " + ex.Message;
        }
    }
    }
