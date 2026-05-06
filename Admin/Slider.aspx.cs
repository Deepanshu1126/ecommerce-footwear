using System;
using System.Configuration;
using System.Data.SqlClient;
using System.IO;

public partial class Admin_Slider : System.Web.UI.Page
{
    string cs = ConfigurationManager.ConnectionStrings["mycon"].ConnectionString;

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            lblMessage.Text = "";
        }
    }

    protected void btnSubmit_Click(object sender, EventArgs e)
    {
        try
        {
            string fileName = "";
            if (fuImage.HasFile)
            {
                fileName = Path.GetFileName(fuImage.PostedFile.FileName);
                string folderPath = Server.MapPath("~/Foot-Wear/Admin/Uploads/Slider/");

                if (!Directory.Exists(folderPath))
                {
                    Directory.CreateDirectory(folderPath);
                }

                string filePath = Path.Combine(folderPath, fileName);
                fuImage.SaveAs(filePath);
            }

            using (SqlConnection con = new SqlConnection(cs))
            {
                string query = @"INSERT INTO Sliders 
                                (PromoTitle, MainTitle, SubTitle, ImagePath, RedirectUrl, CssClass,CreatedAt) 
                                VALUES (@PromoTitle, @MainTitle, @SubTitle, @ImagePath, @RedirectUrl, @CssClass, GETDATE())";

                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@PromoTitle", txtPromoTitle.Text.Trim());
                cmd.Parameters.AddWithValue("@MainTitle", txtMainTitle.Text.Trim());
                cmd.Parameters.AddWithValue("@SubTitle", txtSubTitle.Text.Trim());
                cmd.Parameters.AddWithValue("@ImagePath", "/Foot-Wear/Admin/Uploads/Slider/" + fileName);
                cmd.Parameters.AddWithValue("@RedirectUrl", txtUrl.Text.Trim());
                cmd.Parameters.AddWithValue("@CssClass", txtCssClass.Text.Trim());

                con.Open();
                cmd.ExecuteNonQuery();
            }

            lblMessage.ForeColor = System.Drawing.Color.Green;
            lblMessage.Text = "✅ Slider added successfully!";
            ClearForm();
        }
        catch (Exception ex)
        {
            lblMessage.ForeColor = System.Drawing.Color.Red;
            lblMessage.Text = "❌ Error: " + ex.Message;
        }
    }

    private void ClearForm()
    {
        txtPromoTitle.Text = "";
        txtMainTitle.Text = "";
        txtSubTitle.Text = "";
        txtUrl.Text = "";
        txtCssClass.Text = "";
    }
}
