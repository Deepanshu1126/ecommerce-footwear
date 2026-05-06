using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Text;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class _Index : System.Web.UI.Page
{
    string cs = ConfigurationManager.ConnectionStrings["mycon"].ConnectionString;

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            LoadBanner();
            BindSlider();
            BindBlogs();
            BindBanners();
            BindProducts();
            BindBrands();
            BindStaticBanner();
            LoadStores();
        }
    }

    private void LoadStores()
    {
        using (SqlConnection con = new SqlConnection(cs))
        {
            SqlCommand cmd = new SqlCommand("SELECT * FROM Stores ORDER BY StoreId", con);
            SqlDataAdapter da = new SqlDataAdapter(cmd);
            DataTable dt = new DataTable();
            da.Fill(dt);

            StringBuilder html = new StringBuilder();

            if (dt.Rows.Count > 0)
            {
                for (int i = 0; i < dt.Rows.Count; i++)
                {
                    string activeClass = i == 0 ? "active" : "";
                    string imageUrl = dt.Rows[i]["ImageUrl"].ToString();
                    string city = dt.Rows[i]["CityName"].ToString();

                    html.Append(
                        "<div class='carousel-item " + activeClass + "'>" +
                            "<div class='store-card position-relative'>" +
                                "<img src='" + imageUrl + "' class='store-img d-block w-100' alt='" + city + " Store' />" +
                                "<div class='store-overlay'>" +
                                    "<h3 class='city-name text-white'>" + city.ToUpper() + "</h3>" +
                                "</div>" +
                            "</div>" +
                        "</div>");
                }
            }
            else
            {
                html.Append("<div class='text-muted'>No stores available.</div>");
            }

            carouselInner.InnerHtml = html.ToString();
        }
    }

    private void BindBrands()
    {
        using (SqlConnection con = new SqlConnection(cs))
        {
            string query = "SELECT * FROM Brand ORDER BY BrandId DESC";
            SqlDataAdapter da = new SqlDataAdapter(query, con);
            DataTable dt = new DataTable();
            da.Fill(dt);

            rptBrands.DataSource = dt;
            rptBrands.DataBind();
        }
    }

    private void BindProducts()
    {
        string query = @"SELECT TOP 10 p.ProductID, p.ProductName, p.OriginalPrice, p.DiscountedPrice, 
                            p.Rating, p.IsNew, p.IsOnSale, pi.ImageURL
                         FROM Products p
                         LEFT JOIN ProductImages pi ON p.ProductID = pi.ProductID AND pi.IsPrimary = 1
                         ORDER BY p.CreatedDate DESC";

        using (SqlConnection con = new SqlConnection(cs))
        {
            SqlCommand cmd = new SqlCommand(query, con);
            con.Open();
            SqlDataReader dr = cmd.ExecuteReader();
            lvProducts.DataSource = dr;
            lvProducts.DataBind();
        }
    }

    protected string GetStars(object ratingObj)
    {
        int stars = 0;
        if (ratingObj != DBNull.Value && ratingObj != null)
            stars = Convert.ToInt32(Math.Round(Convert.ToDecimal(ratingObj)));

        string html = "";
        for (int i = 1; i <= 5; i++)
        {
            html += i <= stars
                ? "<li><i class='ion ion-md-star'></i></li>"
                : "<li><i class='ion ion-md-star-outline'></i></li>";
        }
        return html;
    }

    private void BindBanners()
    {
        using (SqlConnection con = new SqlConnection(cs))
        using (SqlCommand cmd = new SqlCommand("SELECT BannerId, BannerTitle, BannerImage FROM inbanner ORDER BY CreatedDate DESC", con))
        {
            con.Open();
            SqlDataReader dr = cmd.ExecuteReader();
            rptBanners.DataSource = dr;
            rptBanners.DataBind();
        }
    }

    private void BindBlogs()
    {
        using (SqlConnection con = new SqlConnection(cs))
        {
            string query = @"
                SELECT TOP 3
                    BlogID, 
                    Title, 
                    ImageUrl, 
                    Category, 
                    Content, 
                    PublishedDate, 
                    Author 
                FROM Blog 
                ORDER BY PublishedDate DESC";

            SqlCommand cmd = new SqlCommand(query, con);
            con.Open();
            SqlDataReader dr = cmd.ExecuteReader();
            rptBlogs.DataSource = dr;
            rptBlogs.DataBind();
        }
    }

    private void LoadBanner()
    {
        using (SqlConnection con = new SqlConnection(cs))
        {
            string query = "SELECT TOP 1 BannerId, BannerTitle, Description, BannerImage, RedirectUrl FROM Banners ORDER BY BannerId DESC";
            SqlCommand cmd = new SqlCommand(query, con);
            con.Open();
            SqlDataReader dr = cmd.ExecuteReader();
            lvBanner.DataSource = dr;
            lvBanner.DataBind();
        }

        BindSlider();
    }

    private void BindSlider()
    {
        using (SqlConnection con = new SqlConnection(cs))
        {
            string query = "SELECT PromoTitle, MainTitle, SubTitle, ImagePath, RedirectUrl, CssClass FROM Sliders ORDER BY CreatedAt";
            SqlDataAdapter da = new SqlDataAdapter(query, con);
            DataTable dt = new DataTable();
            da.Fill(dt);

            rptSlider.DataSource = dt;
            rptSlider.DataBind();
        }
    }

    private void BindStaticBanner()
    {
        using (SqlConnection con = new SqlConnection(cs))
        {
            string query = "SELECT TOP 1 Title, Subtitle, ImagePath, ButtonText, ButtonLink FROM staticBanner ORDER BY BannerId DESC";
            SqlCommand cmd = new SqlCommand(query, con);
            con.Open();
            SqlDataReader dr = cmd.ExecuteReader();
            rptStaticBanner.DataSource = dr;
            rptStaticBanner.DataBind();
        }
    }
}
