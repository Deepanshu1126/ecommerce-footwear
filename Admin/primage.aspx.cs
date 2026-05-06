using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data.SqlClient;
using System.IO;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class Admin_primage : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            using (SqlConnection con = new SqlConnection(ConfigurationManager.ConnectionStrings["mycon"].ConnectionString))
            {
                string query = "SELECT ProductID, ProductName FROM Products";
                SqlCommand cmd = new SqlCommand(query, con);
                con.Open();

                SqlDataReader dr = cmd.ExecuteReader();
                ddlProducts.DataSource = dr;
                ddlProducts.DataTextField = "ProductName";   // show product name
                ddlProducts.DataValueField = "ProductID";    // value = product id
                ddlProducts.DataBind();

                con.Close();
            }
        }
    }

    protected void btnSubmit_Click(object sender, EventArgs e)
    {
        if (fuProductImage.HasFile)
        {
            string folderPath = Server.MapPath("~/assets/images/products/new/");

            if (!Directory.Exists(folderPath))
            {
                Directory.CreateDirectory(folderPath);
            }

            string fileName = Path.GetFileName(fuProductImage.PostedFile.FileName);
            string filePath = Path.Combine(folderPath, fileName);
            fuProductImage.SaveAs(filePath);

            // ✅ Database me relative path store karo
            string dbPath = "assets/images/products/new/" + fileName;



            using (SqlConnection con = new SqlConnection(ConfigurationManager.ConnectionStrings["mycon"].ConnectionString))
            {
                string query = "INSERT INTO ProductImages (ProductID, ImageURL, IsPrimary) VALUES (@ProductID, @ImageURL, @IsPrimary)";
                SqlCommand cmd = new SqlCommand(query, con);

                // ✅ use dropdown value instead of textbox
                cmd.Parameters.AddWithValue("@ProductID", Convert.ToInt32(ddlProducts.SelectedValue));
                cmd.Parameters.AddWithValue("@ImageURL", dbPath);
                cmd.Parameters.AddWithValue("@IsPrimary", chkIsPrimary.Checked ? 1 : 0);

                con.Open();
                cmd.ExecuteNonQuery();
                con.Close();
            }

            imgPreview.ImageUrl = dbPath;
            lblMessage.Text = "Product image uploaded successfully!";
            lblMessage.ForeColor = System.Drawing.Color.Green;
        }
        else
        {
            lblMessage.Text = "Please select an image.";
            lblMessage.ForeColor = System.Drawing.Color.Red;
        }
    }
}
