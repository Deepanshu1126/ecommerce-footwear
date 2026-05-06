using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data.SqlClient;
using System.IO;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class Admin_Product : System.Web.UI.Page
{
    SqlConnection con = new SqlConnection(ConfigurationManager.ConnectionStrings["mycon"].ConnectionString);

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            BindCategories();
            BindBrandcats(); // ✅ Bind brand categories
        }
    }

    // Bind Categories
    private void BindCategories()
    {
        string query = "SELECT CategoryID, CategoryName FROM Category";
        SqlCommand cmd = new SqlCommand(query, con);
        con.Open();
        SqlDataReader dr = cmd.ExecuteReader();
        ddlCategory.DataSource = dr;
        ddlCategory.DataTextField = "CategoryName";
        ddlCategory.DataValueField = "CategoryID";
        ddlCategory.DataBind();
        con.Close();
        ddlCategory.Items.Insert(0, new ListItem("--Select Category--", "0"));
    }

    // Bind Brand Categories
    private void BindBrandcats()
    {
        string query = "SELECT BrandcatID, BrandcatName FROM Brandcat";
        SqlCommand cmd = new SqlCommand(query, con);
        con.Open();
        SqlDataReader dr = cmd.ExecuteReader();
        ddlBrandcat.DataSource = dr;
        ddlBrandcat.DataTextField = "BrandcatName";
        ddlBrandcat.DataValueField = "BrandcatID";
        ddlBrandcat.DataBind();
        con.Close();
        ddlBrandcat.Items.Insert(0, new ListItem("--Select Brand Category--", "0"));
    }

    protected void btnSaveProduct_Click(object sender, EventArgs e)
    {
        try
        {
            string fileName = null;

            // Upload image if available
            if (fuProductImage.HasFile)
            {
                string folderPath = Server.MapPath("~/Admin/Uploads/Products/");
                if (!Directory.Exists(folderPath)) Directory.CreateDirectory(folderPath);
                fileName = Path.GetFileName(fuProductImage.FileName);
                fuProductImage.SaveAs(Path.Combine(folderPath, fileName));
            }

            // Insert product including BrandcatID
            string query = @"INSERT INTO Products
                        (CategoryID, BrandcatID, ProductName,Size, Description, OriginalPrice, DiscountedPrice, Rating, TotalReviews, IsNew, IsOnSale, StockQuantity, ImageURL, CreatedDate, UpdatedDate)
                        VALUES
                        (@CategoryID, @BrandcatID, @ProductName,@Size, @Description, @OriginalPrice, @DiscountedPrice, @Rating, @TotalReviews, @IsNew, @IsOnSale, @StockQuantity, @ImageURL, GETDATE(), GETDATE())";

            using (SqlCommand cmd = new SqlCommand(query, con))
            {
                cmd.Parameters.AddWithValue("@CategoryID", ddlCategory.SelectedValue);
                cmd.Parameters.AddWithValue("@BrandcatID", ddlBrandcat.SelectedValue); // ✅ Add BrandcatID
                cmd.Parameters.AddWithValue("@ProductName", txtProductName.Text.Trim());
                cmd.Parameters.AddWithValue("@Size", txtSize.Text); // 👈 New line
                cmd.Parameters.AddWithValue("@Description", txtDescription.Text.Trim());
                cmd.Parameters.AddWithValue("@OriginalPrice", string.IsNullOrEmpty(txtOriginalPrice.Text) ? 0 : Convert.ToDecimal(txtOriginalPrice.Text));
                cmd.Parameters.AddWithValue("@DiscountedPrice", string.IsNullOrEmpty(txtDiscountedPrice.Text) ? (object)DBNull.Value : Convert.ToDecimal(txtDiscountedPrice.Text));
                cmd.Parameters.AddWithValue("@Rating", string.IsNullOrEmpty(txtRating.Text) ? 0 : Convert.ToDecimal(txtRating.Text));
                cmd.Parameters.AddWithValue("@TotalReviews", string.IsNullOrEmpty(txtTotalReviews.Text) ? 0 : Convert.ToInt32(txtTotalReviews.Text));
                cmd.Parameters.AddWithValue("@IsNew", chkIsNew.Checked ? 1 : 0);
                cmd.Parameters.AddWithValue("@IsOnSale", chkIsOnSale.Checked ? 1 : 0);
                cmd.Parameters.AddWithValue("@StockQuantity", string.IsNullOrEmpty(txtStockQuantity.Text) ? 0 : Convert.ToInt32(txtStockQuantity.Text));
                cmd.Parameters.AddWithValue("@ImageURL", fileName ?? (object)DBNull.Value);

                con.Open();
                int rows = cmd.ExecuteNonQuery();
                con.Close();

                if (rows > 0)
                {
                    lblMessage.ForeColor = System.Drawing.Color.Green;
                    lblMessage.Text = "Product saved successfully!";
                    ClearForm();
                }
                else
                {
                    lblMessage.ForeColor = System.Drawing.Color.Red;
                    lblMessage.Text = "Error while saving product.";
                }
            }
        }
        catch (Exception ex)
        {
            lblMessage.ForeColor = System.Drawing.Color.Red;
            lblMessage.Text = "Error: " + ex.Message;
        }
    }

    private void ClearForm()
    {
        ddlCategory.SelectedIndex = 0;
        ddlBrandcat.SelectedIndex = 0; // ✅ Reset Brandcat
        txtProductName.Text = "";
        txtDescription.Text = "";
        txtOriginalPrice.Text = "";
        txtDiscountedPrice.Text = "";
        txtRating.Text = "";
        txtTotalReviews.Text = "";
        txtStockQuantity.Text = "";
        chkIsNew.Checked = false;
        chkIsOnSale.Checked = false;
    }
}
