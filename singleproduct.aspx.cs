using System;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;
using System.Web.UI.WebControls;
using System.Web;

public partial class _singleproduct : System.Web.UI.Page
{
    string connString = ConfigurationManager.ConnectionStrings["mycon"].ConnectionString;
    protected int stockQuantity = 0;

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack && !string.IsNullOrEmpty(Request.QueryString["id"]))
        {
            int productId = Convert.ToInt32(Request.QueryString["id"]);
            LoadProductDetails(productId);
        }

        if (!IsPostBack)
        {
            int productId;
            if (Request.QueryString["id"] != null && int.TryParse(Request.QueryString["id"], out productId))
            {
                LoadProductDetails(productId);
                LoadRelatedProducts(productId);
            }
        }
    }

    private void LoadProductDetails(int productId)
    {
        using (SqlConnection con = new SqlConnection(connString))
        {
            // Load product details
            string query = "SELECT * FROM Products WHERE ProductID=@ProductID";
            SqlCommand cmd = new SqlCommand(query, con);
            cmd.Parameters.AddWithValue("@ProductID", productId);

            con.Open();
            SqlDataReader reader = cmd.ExecuteReader();
            if (reader.Read())
            {
                lblProductName.Text = reader["ProductName"].ToString();
                lblProductNameBreadcrumb.Text = reader["ProductName"].ToString();
                lblDescription.Text = reader["Description"].ToString();
                lblOriginalPrice.Text = reader["OriginalPrice"].ToString();
                lblDiscountedPrice.Text = reader["DiscountedPrice"].ToString();

                // 👇 Dynamic Page Title — add this line
                Page.Title = reader["ProductName"].ToString() + " | Step Into Style";

                // 👇 Add this to show or bind size
                string sizeData = reader["Size"] != DBNull.Value ? reader["Size"].ToString() : "";

                if (!string.IsNullOrEmpty(sizeData))
                {
                    // Agar multiple sizes comma se separated hain: S,M,L,XL
                    string[] sizes = sizeData.Split(',');
                    ddlSize.DataSource = sizes;
                    ddlSize.DataBind();
                }

                decimal original = Convert.ToDecimal(reader["OriginalPrice"]);
                decimal discounted = Convert.ToDecimal(reader["DiscountedPrice"]);
                lblDiscountPercent.Text = ((original - discounted) / original * 100).ToString("0") + "%";

                decimal rating = Convert.ToDecimal(reader["Rating"]);
                litRatingStars.Text = GetStarsHtml(rating);

                stockQuantity = Convert.ToInt32(reader["StockQuantity"]);
                ViewState["StockQuantity"] = stockQuantity;
            }

            reader.Close();

            // Load images with wishlist check
            string imgQuery = @"
                SELECT pi.ImageURL, pi.ProductID,
                       CASE WHEN w.ProductID IS NOT NULL THEN 1 ELSE 0 END AS IsInWishlist
                FROM ProductImages pi
                LEFT JOIN Wishlist w 
                    ON pi.ProductID = w.ProductID AND w.Email = @Email
                WHERE pi.ProductID = @ProductID";

            SqlCommand imgCmd = new SqlCommand(imgQuery, con);
            imgCmd.Parameters.AddWithValue("@ProductID", productId);
            imgCmd.Parameters.AddWithValue("@Email", Session["UserEmail"] ?? "");

            SqlDataAdapter da = new SqlDataAdapter(imgCmd);
            DataTable dtImages = new DataTable();
            da.Fill(dtImages);

            rptProductImages.DataSource = dtImages;
            rptProductImages.DataBind();
        }
    }

    private string GetStarsHtml(decimal rating)
    {
        string html = "";
        int fullStars = (int)Math.Floor(rating);
        for (int i = 0; i < fullStars; i++)
            html += "<li class='list-inline-item'><i class='fa fa-star text-warning'></i></li>";
        for (int i = fullStars; i < 5; i++)
            html += "<li class='list-inline-item'><i class='fa fa-star-o text-warning'></i></li>";
        return html;
    }
    protected void btnAddToCart_Click(object sender, EventArgs e)
    {
        int productId = Convert.ToInt32(Request.QueryString["id"]);
        int quantity = int.Parse(txtQuantity.Text);
        int stockQuantity = Convert.ToInt32(ViewState["StockQuantity"]);

        if (quantity > stockQuantity)
        {
            Response.Write("<script>alert('You can only purchase " + stockQuantity + " items.');</script>");
            return;
        }

        string selectedSize = ddlSize.SelectedValue;

        // ✅ Use guest ID if user is not logged in
        string userEmail = GetUserOrGuestId();

        using (SqlConnection con = new SqlConnection(connString))
        {
            con.Open();

            // Check if product with same size already exists in cart
            string checkQuery = "SELECT COUNT(*) FROM Cart WHERE ProductID=@ProductID AND Email=@Email AND Size=@Size";
            SqlCommand checkCmd = new SqlCommand(checkQuery, con);
            checkCmd.Parameters.AddWithValue("@ProductID", productId);
            checkCmd.Parameters.AddWithValue("@Email", userEmail);
            checkCmd.Parameters.AddWithValue("@Size", selectedSize);

            int count = (int)checkCmd.ExecuteScalar();

            if (count > 0)
            {
                // Update quantity
                string updateQuery = "UPDATE Cart SET Quantity = Quantity + @Quantity WHERE ProductID=@ProductID AND Email=@Email AND Size=@Size";
                SqlCommand updateCmd = new SqlCommand(updateQuery, con);
                updateCmd.Parameters.AddWithValue("@Quantity", quantity);
                updateCmd.Parameters.AddWithValue("@ProductID", productId);
                updateCmd.Parameters.AddWithValue("@Email", userEmail);
                updateCmd.Parameters.AddWithValue("@Size", selectedSize);
                updateCmd.ExecuteNonQuery();
            }
            else
            {
                // Insert new cart item
                string insertQuery = "INSERT INTO Cart (ProductID, Quantity, Email, Size) VALUES (@ProductID, @Quantity, @Email, @Size)";
                SqlCommand insertCmd = new SqlCommand(insertQuery, con);
                insertCmd.Parameters.AddWithValue("@ProductID", productId);
                insertCmd.Parameters.AddWithValue("@Quantity", quantity);
                insertCmd.Parameters.AddWithValue("@Email", userEmail);
                insertCmd.Parameters.AddWithValue("@Size", selectedSize);
                insertCmd.ExecuteNonQuery();
            }
        }

        Response.Write("<script>" +
            "if(confirm('Product added to cart! Do you want to go to your cart now?')) {" +
                "window.location='cart.aspx';" +
            "} else {" +
                "window.location=window.location.href;" +
            "}" +
            "</script>");
    }

    // ---------------------- Get User or Guest ID ----------------------
    private string GetUserOrGuestId()
    {
        if (Session["UserEmail"] != null)
            return Session["UserEmail"].ToString();

        HttpCookie cookie = Request.Cookies["GuestId"];
        if (cookie != null && !string.IsNullOrEmpty(cookie.Value))
            return cookie.Value;

        string shortId = Guid.NewGuid().ToString("N").Substring(0, 5).ToUpper();
        string guestId = "Guest_" + shortId;

        HttpCookie newCookie = new HttpCookie("GuestId", guestId);
        newCookie.Expires = DateTime.Now.AddDays(30);
        Response.Cookies.Add(newCookie);

        return guestId;
    }

    protected void rptProductImages_ItemCommand(object source, RepeaterCommandEventArgs e)
    {
        if (e.CommandName == "ToggleWishlist")
        {
            ToggleWishlist(Convert.ToInt32(e.CommandArgument));
        }
    }

    private void ToggleWishlist(int productId)
    {
        if (Session["UserEmail"] == null)
        {
            Response.Redirect("login.aspx");
            return;
        }

        string userEmail = Session["UserEmail"].ToString();

        using (SqlConnection con = new SqlConnection(connString))
        {
            string checkQuery = "SELECT COUNT(*) FROM Wishlist WHERE ProductID=@ProductID AND Email=@Email";
            SqlCommand checkCmd = new SqlCommand(checkQuery, con);
            checkCmd.Parameters.AddWithValue("@ProductID", productId);
            checkCmd.Parameters.AddWithValue("@Email", userEmail);

            con.Open();
            int exists = (int)checkCmd.ExecuteScalar();

            if (exists > 0)
            {
                string deleteQuery = "DELETE FROM Wishlist WHERE ProductID=@ProductID AND Email=@Email";
                SqlCommand deleteCmd = new SqlCommand(deleteQuery, con);
                deleteCmd.Parameters.AddWithValue("@ProductID", productId);
                deleteCmd.Parameters.AddWithValue("@Email", userEmail);
                deleteCmd.ExecuteNonQuery();
                Response.Write("<script>alert('Removed from wishlist!');</script>");
            }
            else
            {
                string insertQuery = "INSERT INTO Wishlist (Email, ProductID) VALUES (@Email, @ProductID)";
                SqlCommand insertCmd = new SqlCommand(insertQuery, con);
                insertCmd.Parameters.AddWithValue("@Email", userEmail);
                insertCmd.Parameters.AddWithValue("@ProductID", productId);
                insertCmd.ExecuteNonQuery();
                Response.Write("<script>alert('Added to wishlist!');</script>");
            }
        }

        Response.Redirect(Request.RawUrl);
    }

    protected void btnBuyNow_Click(object sender, EventArgs e)
    {
        if (Session["UserEmail"] == null)
        {
            Response.Redirect("login.aspx");
            return;
        }

        int productId = Convert.ToInt32(Request.QueryString["id"]);
        int quantity = int.Parse(txtQuantity.Text);
        int stockQuantity = Convert.ToInt32(ViewState["StockQuantity"]);
        string userEmail = Session["UserEmail"].ToString();

        if (quantity > stockQuantity)
        {
            Response.Write("<script>alert('You can only purchase " + stockQuantity + " items.');</script>");
            return;
        }

        string selectedSize = ddlSize.SelectedValue;

        using (SqlConnection con = new SqlConnection(connString))
        {
            con.Open();

            string checkQuery = "SELECT COUNT(*) FROM Cart WHERE ProductID=@ProductID AND Email=@Email AND Size=@Size";
            SqlCommand checkCmd = new SqlCommand(checkQuery, con);
            checkCmd.Parameters.AddWithValue("@ProductID", productId);
            checkCmd.Parameters.AddWithValue("@Email", userEmail);
            checkCmd.Parameters.AddWithValue("@Size", selectedSize);

            int exists = (int)checkCmd.ExecuteScalar();

            if (exists > 0)
            {
                string updateQuery = "UPDATE Cart SET Quantity = Quantity + @Quantity WHERE ProductID=@ProductID AND Email=@Email AND Size=@Size";
                SqlCommand updateCmd = new SqlCommand(updateQuery, con);
                updateCmd.Parameters.AddWithValue("@Quantity", quantity);
                updateCmd.Parameters.AddWithValue("@ProductID", productId);
                updateCmd.Parameters.AddWithValue("@Email", userEmail);
                updateCmd.Parameters.AddWithValue("@Size", selectedSize);
                updateCmd.ExecuteNonQuery();
            }
            else
            {
                string insertQuery = "INSERT INTO Cart (ProductID, Quantity, Email, Size) VALUES (@ProductID, @Quantity, @Email, @Size)";
                SqlCommand insertCmd = new SqlCommand(insertQuery, con);
                insertCmd.Parameters.AddWithValue("@ProductID", productId);
                insertCmd.Parameters.AddWithValue("@Quantity", quantity);
                insertCmd.Parameters.AddWithValue("@Email", userEmail);
                insertCmd.Parameters.AddWithValue("@Size", selectedSize);
                insertCmd.ExecuteNonQuery();
            }
        }

        Response.Redirect("checkout.aspx");
    }

    private void LoadRelatedProducts(int productId)
    {
        string connStr = ConfigurationManager.ConnectionStrings["mycon"].ConnectionString;

        using (SqlConnection conn = new SqlConnection(connStr))
        {
            string query = @"
            SELECT TOP 4 
                p.ProductID, 
                p.ProductName, 
                p.DiscountedPrice, 
                ISNULL(pi.ImageURL, 'images/no-image.jpg') AS ImageURL
            FROM Products p
            LEFT JOIN ProductImages pi ON p.ProductID = pi.ProductID AND pi.IsPrimary = 1
            WHERE p.CategoryID = (SELECT CategoryID FROM Products WHERE ProductID = @ProductID)
              AND p.ProductID <> @ProductID";

            using (SqlCommand cmd = new SqlCommand(query, conn))
            {
                cmd.Parameters.AddWithValue("@ProductID", productId);

                conn.Open();
                SqlDataAdapter da = new SqlDataAdapter(cmd);
                DataTable dt = new DataTable();
                da.Fill(dt);

                rptRelatedProducts.DataSource = dt;
                rptRelatedProducts.DataBind();
            }
        }
    }
}
