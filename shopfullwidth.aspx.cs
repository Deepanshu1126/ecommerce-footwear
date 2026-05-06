using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Collections.Generic;

using System.Text;
using System.Web;
using System.Web.Services;
using System.Web.UI.WebControls;

public partial class _shopfullwidth : System.Web.UI.Page
{
    private string connStr = ConfigurationManager.ConnectionStrings["mycon"].ConnectionString;

    protected void Page_Load(object sender, EventArgs e)
    {


        if (!IsPostBack)
        {
            string sortBy = ddlSortBy.SelectedValue;
            BindProducts(sortBy);
        }
        if (!IsPostBack)
        {
            BindCategory();
            BindBrandcat();

            // Brandcat filter first priority
            if (!string.IsNullOrEmpty(Request.QueryString["brandcat"]))
            {
                int brandcatId;
                if (int.TryParse(Request.QueryString["brandcat"], out brandcatId))
                {
                    BindProductsByBrandcat(brandcatId);
                    return;
                }
            }

            // Category filter second
            if (!string.IsNullOrEmpty(Request.QueryString["category"]))
            {
                int categoryId;
                if (int.TryParse(Request.QueryString["category"], out categoryId))
                {
                    BindProductsByCategory(categoryId);
                    return;
                }
            }

            // Default products
            BindProducts("trending");
        }
    }

    // Bind Categories
    private void BindCategory()
    {
        using (SqlConnection con = new SqlConnection(connStr))
        {
            string query = @"
                SELECT c.CategoryID, c.CategoryName, COUNT(p.ProductID) AS ProductCount
                FROM Category c
                LEFT JOIN Products p ON c.CategoryID = p.CategoryID
                GROUP BY c.CategoryID, c.CategoryName
                ORDER BY c.CategoryName ASC";

            DataTable dt = new DataTable();
            try
            {
                SqlDataAdapter da = new SqlDataAdapter(query, con);
                da.Fill(dt);
            }
            catch { }

            rptCategories.DataSource = dt;
            rptCategories.DataBind();
        }
    }

    // Bind Brand Categories
    private void BindBrandcat()
    {
        using (SqlConnection con = new SqlConnection(connStr))
        {
            string query = "SELECT BrandcatID, BrandcatName FROM Brandcat ORDER BY BrandcatName ASC";
            DataTable dt = new DataTable();
            try
            {
                SqlDataAdapter da = new SqlDataAdapter(query, con);
                da.Fill(dt);
            }
            catch { }

            rptBrandcats.DataSource = dt;
            rptBrandcats.DataBind();
        }
    }

    // Bind all products (default or sorted)
    private int PageSize = 6; // Products per page
    private int CurrentPage
    {
        get
        {
            if (ViewState["CurrentPage"] != null)
                return (int)ViewState["CurrentPage"];
            return 1;
        }
        set
        {
            ViewState["CurrentPage"] = value;
        }
    }

    protected void rptPager_ItemCommand(object source, RepeaterCommandEventArgs e)
    {
        if (e.CommandName == "ChangePage")
        {
            CurrentPage = Convert.ToInt32(e.CommandArgument);
            string sortBy = ddlSortBy.SelectedValue;
            BindProducts(sortBy);
        }
    }


    private void BindProducts(string sortBy)
    {
        using (SqlConnection con = new SqlConnection(connStr))
        {
            con.Open();

            string query = @"
            SELECT p.ProductID, p.ProductName, p.OriginalPrice, p.DiscountedPrice, 
                   p.Description, p.IsNew, p.IsOnSale, p.Rating, p.ImageURL
            FROM Products p
            LEFT JOIN ProductImages pi ON p.ProductID = pi.ProductID AND pi.IsPrimary = 1";

            switch (sortBy)
            {
                case "name-asc": query += " ORDER BY p.ProductName ASC"; break;
                case "name-desc": query += " ORDER BY p.ProductName DESC"; break;
                case "price-asc": query += " ORDER BY p.DiscountedPrice ASC"; break;
                case "price-desc": query += " ORDER BY p.DiscountedPrice DESC"; break;
                case "rating": query += " ORDER BY p.Rating DESC"; break;
                case "new": query += " ORDER BY p.IsNew DESC, p.ProductID DESC"; break;
                default: query += " ORDER BY p.ProductID DESC"; break;
            }

            DataTable dt = new DataTable();
            SqlDataAdapter da = new SqlDataAdapter(query, con);
            da.Fill(dt);

            AddWishlistFlag(dt, con);
            AddCartFlag(dt, con);

            // --- Pagination setup ---
            PagedDataSource pds = new PagedDataSource();
            pds.DataSource = dt.DefaultView;
            pds.AllowPaging = true;
            pds.PageSize = PageSize;
            pds.CurrentPageIndex = CurrentPage - 1;

            // Bind products
            rptProducts.DataSource = pds;
            rptProducts.DataBind();

            rptProductsList.DataSource = pds;
            rptProductsList.DataBind();

            // Pager
            int totalItems = dt.Rows.Count;
            int totalPages = (int)Math.Ceiling((double)totalItems / PageSize);
            BindPager(totalPages);
        }
    }
    private void BindPager(int totalPages)
    {
        List<object> pages = new List<object>();

        if (totalPages > 1)
        {
            // Previous button
            if (CurrentPage > 1)
            {
                pages.Add(new { PageNumber = CurrentPage - 1, Text = "« Prev", CssClass = "" });
            }

            // Page numbers
            for (int i = 1; i <= totalPages; i++)
            {
                pages.Add(new
                {
                    PageNumber = i,
                    Text = i.ToString(),  // ✅ shows 1, 2, 3...
                    CssClass = i == CurrentPage ? "active" : ""
                });
            }

            // Next button
            if (CurrentPage < totalPages)
            {
                pages.Add(new { PageNumber = CurrentPage + 1, Text = "Next »", CssClass = "" });
            }
        }

        rptPager.DataSource = pages;
        rptPager.DataBind();
    }

    // Bind Products by Category
    private void BindProductsByCategory(int categoryId)
    {
        using (SqlConnection con = new SqlConnection(connStr))
        {
            con.Open();
            string query = @"
        SELECT p.ProductID, p.ProductName, p.OriginalPrice, p.DiscountedPrice,
               p.Description, p.IsNew, p.IsOnSale, p.Rating, p.ImageURL
        FROM Products p
        WHERE p.CategoryID = @CategoryID
        ORDER BY p.ProductName ASC";

            SqlCommand cmd = new SqlCommand(query, con);
            cmd.Parameters.AddWithValue("@CategoryID", categoryId);

            DataTable dt = new DataTable();
            SqlDataAdapter da = new SqlDataAdapter(cmd);
            da.Fill(dt);

            AddWishlistFlag(dt, con);
            AddCartFlag(dt, con); // ✅ added here

            rptProducts.DataSource = dt;
            rptProducts.DataBind();

            rptProductsList.DataSource = dt;
            rptProductsList.DataBind();
        }
    }

    // Bind Products by Brand Category
    private void BindProductsByBrandcat(int brandcatId)
    {
        using (SqlConnection con = new SqlConnection(connStr))
        {
            con.Open();
            string query = @"
        SELECT DISTINCT p.ProductID, p.ProductName, p.OriginalPrice, p.DiscountedPrice,
               p.Description, p.IsNew, p.IsOnSale, p.Rating, p.ImageURL
        FROM Products p
        LEFT JOIN ProductImages pi ON p.ProductID = pi.ProductID AND pi.IsPrimary = 1
        WHERE p.BrandcatID = @BrandcatID
        ORDER BY p.ProductName ASC";

            SqlCommand cmd = new SqlCommand(query, con);
            cmd.Parameters.AddWithValue("@BrandcatID", brandcatId);

            DataTable dt = new DataTable();
            SqlDataAdapter da = new SqlDataAdapter(cmd);
            da.Fill(dt);

            AddWishlistFlag(dt, con);
            AddCartFlag(dt, con); // ✅ added here

            rptProducts.DataSource = dt;
            rptProducts.DataBind();

            rptProductsList.DataSource = dt;
            rptProductsList.DataBind();
        }
    }

    // Bind products by price
    private void BindProductsByPrice(decimal minPrice, decimal maxPrice)
    {
        using (SqlConnection con = new SqlConnection(connStr))
        {
            con.Open();
            string query = @"
        SELECT p.ProductID, p.ProductName, p.OriginalPrice, p.DiscountedPrice, 
               p.Description, p.IsNew, p.IsOnSale, p.Rating, p.ImageURL
        FROM Products p
        WHERE p.DiscountedPrice BETWEEN @MinPrice AND @MaxPrice";

            if (!string.IsNullOrEmpty(Request.QueryString["category"]))
                query += " AND p.CategoryID=@CategoryID";

            if (!string.IsNullOrEmpty(Request.QueryString["brandcat"]))
                query += " AND p.BrandcatID=@BrandcatID";

            query += " ORDER BY p.DiscountedPrice ASC";

            SqlCommand cmd = new SqlCommand(query, con);
            cmd.Parameters.AddWithValue("@MinPrice", minPrice);
            cmd.Parameters.AddWithValue("@MaxPrice", maxPrice);

            if (!string.IsNullOrEmpty(Request.QueryString["category"]))
                cmd.Parameters.AddWithValue("@CategoryID", Convert.ToInt32(Request.QueryString["category"]));

            if (!string.IsNullOrEmpty(Request.QueryString["brandcat"]))
                cmd.Parameters.AddWithValue("@BrandcatID", Convert.ToInt32(Request.QueryString["brandcat"]));

            DataTable dt = new DataTable();
            SqlDataAdapter da = new SqlDataAdapter(cmd);
            da.Fill(dt);

            AddWishlistFlag(dt, con);
            AddCartFlag(dt, con); // ✅ added here

            rptProducts.DataSource = dt;
            rptProducts.DataBind();

            rptProductsList.DataSource = dt;
            rptProductsList.DataBind();
        }
    }

    // Wishlist helper function
    private void AddWishlistFlag(DataTable dt, SqlConnection con)
    {
        string userEmail = Session["UserEmail"] != null ? Session["UserEmail"].ToString() : "";

        dt.Columns.Add("IsInWishlist", typeof(bool));
        foreach (DataRow row in dt.Rows)
            row["IsInWishlist"] = false;

        if (!string.IsNullOrEmpty(userEmail))
        {
            string wishlistQuery = "SELECT ProductID FROM Wishlist WHERE Email=@Email";
            SqlDataAdapter daWishlist = new SqlDataAdapter(wishlistQuery, con);
            daWishlist.SelectCommand.Parameters.AddWithValue("@Email", userEmail);
            DataTable dtWishlist = new DataTable();
            daWishlist.Fill(dtWishlist);

            foreach (DataRow row in dt.Rows)
            {
                int pid = Convert.ToInt32(row["ProductID"]);
                row["IsInWishlist"] = dtWishlist.AsEnumerable().Any(r => r.Field<int>("ProductID") == pid);
            }
        }
    }

    // Get star ratings HTML
    protected string GetRatingStars(decimal rating)
    {
        StringBuilder sb = new StringBuilder();
        int fullStars = (int)Math.Floor(rating);
        bool hasHalfStar = (rating - fullStars) >= 0.5m;
        int emptyStars = 5 - fullStars - (hasHalfStar ? 1 : 0);

        for (int i = 0; i < fullStars; i++)
            sb.Append("<li><i class='ion ion-md-star'></i></li>");
        if (hasHalfStar)
            sb.Append("<li><i class='ion ion-md-star-half'></i></li>");
        for (int i = 0; i < emptyStars; i++)
            sb.Append("<li><i class='ion ion-md-star-outline'></i></li>");

        return sb.ToString();
    }

    // Sorting dropdown change
    protected void ddlSortBy_SelectedIndexChanged(object sender, EventArgs e)
    {
        string selectedValue = ((DropDownList)sender).SelectedValue;
        BindProducts(selectedValue);
    }

    // Toggle Wishlist via AJAX
    [WebMethod(EnableSession = true)]
    public static bool ToggleWishlist(int productId)
    {
        bool added = false;
        string userEmail = System.Web.HttpContext.Current.Session["UserEmail"] != null ?
            System.Web.HttpContext.Current.Session["UserEmail"].ToString() : "";

        if (string.IsNullOrEmpty(userEmail)) return false;

        string connStr = ConfigurationManager.ConnectionStrings["mycon"].ConnectionString;
        using (SqlConnection con = new SqlConnection(connStr))
        {
            con.Open();
            string checkQuery = "SELECT COUNT(*) FROM Wishlist WHERE Email=@Email AND ProductID=@ProductID";
            SqlCommand cmdCheck = new SqlCommand(checkQuery, con);
            cmdCheck.Parameters.AddWithValue("@Email", userEmail);
            cmdCheck.Parameters.AddWithValue("@ProductID", productId);

            int exists = (int)cmdCheck.ExecuteScalar();

            if (exists > 0)
            {
                string delQuery = "DELETE FROM Wishlist WHERE Email=@Email AND ProductID=@ProductID";
                SqlCommand cmdDel = new SqlCommand(delQuery, con);
                cmdDel.Parameters.AddWithValue("@Email", userEmail);
                cmdDel.Parameters.AddWithValue("@ProductID", productId);
                cmdDel.ExecuteNonQuery();
                added = false;
            }
            else
            {
                string insertQuery = "INSERT INTO Wishlist (Email, ProductID) VALUES (@Email, @ProductID)";
                SqlCommand cmdInsert = new SqlCommand(insertQuery, con);
                cmdInsert.Parameters.AddWithValue("@Email", userEmail);
                cmdInsert.Parameters.AddWithValue("@ProductID", productId);
                cmdInsert.ExecuteNonQuery();
                added = true;
            }
        }

        return added;
    }



    // ---------------------- Cart helper ----------------------
    private void AddCartFlag(DataTable dt, SqlConnection con)
    {
        string userEmail = GetUserOrGuestId(); // Guest or logged-in user

        dt.Columns.Add("IsInCart", typeof(bool));
        foreach (DataRow row in dt.Rows)
            row["IsInCart"] = false;

        if (!string.IsNullOrEmpty(userEmail))
        {
            string cartQuery = "SELECT ProductID FROM Cart WHERE Email=@Email";
            SqlDataAdapter daCart = new SqlDataAdapter(cartQuery, con);
            daCart.SelectCommand.Parameters.AddWithValue("@Email", userEmail);

            DataTable dtCart = new DataTable();
            daCart.Fill(dtCart);

            foreach (DataRow row in dt.Rows)
            {
                int pid = Convert.ToInt32(row["ProductID"]);
                row["IsInCart"] = dtCart.AsEnumerable().Any(r => r.Field<int>("ProductID") == pid);
            }
        }
    }

    // ---------------------- Guest or User ID ----------------------
    private string GetUserOrGuestId()
    {
        // ✅ Logged-in user
        if (Session["UserEmail"] != null)
            return Session["UserEmail"].ToString();

        // ✅ Guest cookie
        HttpCookie cookie = Request.Cookies["GuestId"];
        if (cookie != null && !string.IsNullOrEmpty(cookie.Value))
            return cookie.Value;

        // ✅ Generate new guest ID
        string shortId = Guid.NewGuid().ToString("N").Substring(0, 5).ToUpper();
        string guestId = "Guest_" + shortId;

        HttpCookie newCookie = new HttpCookie("GuestId", guestId);
        newCookie.Expires = DateTime.Now.AddDays(30);
        Response.Cookies.Add(newCookie);

        return guestId;
    }

    // ---------------------- Static version for WebMethod ----------------------
    public static string GetUserOrGuestId(HttpContext context)
    {
        // ✅ Logged-in user
        if (context.Session["UserEmail"] != null)
            return context.Session["UserEmail"].ToString();

        // ✅ Guest cookie
        HttpCookie cookie = context.Request.Cookies["GuestId"];
        if (cookie != null && !string.IsNullOrEmpty(cookie.Value))
            return cookie.Value;

        // ✅ Generate new guest ID
        string shortId = Guid.NewGuid().ToString("N").Substring(0, 5).ToUpper();
        string guestId = "Guest_" + shortId;

        HttpCookie newCookie = new HttpCookie("GuestId", guestId);
        newCookie.Expires = DateTime.Now.AddDays(30);
        context.Response.Cookies.Add(newCookie);

        return guestId;
    }

    // ---------------------- ToggleCart WebMethod ----------------------
    [WebMethod(EnableSession = true)]
    public static bool ToggleCart(int productId)
    {
        HttpContext context = HttpContext.Current;
        string userEmail = context.Session["UserEmail"] != null
            ? context.Session["UserEmail"].ToString()
            : GetUserOrGuestId(context); // Guest or user

        if (string.IsNullOrEmpty(userEmail))
            return false;

        bool added = false;
        string connStr = ConfigurationManager.ConnectionStrings["mycon"].ConnectionString;

        using (SqlConnection con = new SqlConnection(connStr))
        {
            con.Open();

            string checkQuery = "SELECT COUNT(*) FROM Cart WHERE Email=@Email AND ProductID=@ProductID";
            SqlCommand cmdCheck = new SqlCommand(checkQuery, con);
            cmdCheck.Parameters.AddWithValue("@Email", userEmail);
            cmdCheck.Parameters.AddWithValue("@ProductID", productId);

            int exists = Convert.ToInt32(cmdCheck.ExecuteScalar());

            if (exists > 0)
            {
                string deleteQuery = "DELETE FROM Cart WHERE Email=@Email AND ProductID=@ProductID";
                SqlCommand cmdDel = new SqlCommand(deleteQuery, con);
                cmdDel.Parameters.AddWithValue("@Email", userEmail);
                cmdDel.Parameters.AddWithValue("@ProductID", productId);
                cmdDel.ExecuteNonQuery();
                added = false;
            }
            else
            {
                string insertQuery = "INSERT INTO Cart (Email, ProductID, Quantity) VALUES (@Email, @ProductID, 1)";
                SqlCommand cmdInsert = new SqlCommand(insertQuery, con);
                cmdInsert.Parameters.AddWithValue("@Email", userEmail);
                cmdInsert.Parameters.AddWithValue("@ProductID", productId);
                cmdInsert.ExecuteNonQuery();
                added = true;
            }
        }

        return added;
    }



    // Price filter click
    protected void PriceFilter_Click(object sender, EventArgs e)
    {
        LinkButton btn = (LinkButton)sender;
        string[] range = btn.CommandArgument.Split('-');

        decimal minPrice = 0, maxPrice = 0;
        if (decimal.TryParse(range[0], out minPrice) && decimal.TryParse(range[1], out maxPrice))
        {
            ViewState["MinPrice"] = minPrice;
            ViewState["MaxPrice"] = maxPrice;
            BindProductsByPrice(minPrice, maxPrice);
        }
    }

    // Bind products by price
    protected void PriceCheckBox_Changed(object sender, EventArgs e)
    {
        // Use Tuple for broad compatibility
        List<Tuple<decimal, decimal>> priceRanges = new List<Tuple<decimal, decimal>>();

        // Make sure these CheckBox controls exist with the same IDs in the .aspx file
        if (chk500_1000 != null && chk500_1000.Checked) priceRanges.Add(Tuple.Create(500m, 1000m));
        if (chk1001_2000 != null && chk1001_2000.Checked) priceRanges.Add(Tuple.Create(1001m, 2000m));
        if (chk2001_3000 != null && chk2001_3000.Checked) priceRanges.Add(Tuple.Create(2001m, 3000m));
        if (chk3001_5000 != null && chk3001_5000.Checked) priceRanges.Add(Tuple.Create(3001m, 5000m));
        if (chk5001_10000 != null && chk5001_10000.Checked) priceRanges.Add(Tuple.Create(5001m, 10000m));

        if (priceRanges.Count == 0)
        {
            // No price filters selected -> show default (or keep previous filter logic)
            BindProducts("trending");
            return;
        }

        // Call method to bind products for multiple ranges
        BindProductsByMultiplePrices(priceRanges);
    }

    private void BindProductsByMultiplePrices(List<Tuple<decimal, decimal>> ranges)
    {
        if (ranges == null || ranges.Count == 0)
        {
            BindProducts("trending");
            return;
        }

        using (SqlConnection con = new SqlConnection(connStr))
        {
            con.Open();

            // Build the price-range WHERE clause safely (no string interpolation)
            StringBuilder rangeWhere = new StringBuilder();
            for (int i = 0; i < ranges.Count; i++)
            {
                if (i > 0) rangeWhere.Append(" OR ");
                rangeWhere.Append("(p.DiscountedPrice BETWEEN @Min" + i.ToString() + " AND @Max" + i.ToString() + ")");
            }

            // Build additional filters (category/brand) as needed
            string additionalFilters = "";
            if (!string.IsNullOrEmpty(Request.QueryString["category"]))
                additionalFilters += " AND p.CategoryID = @CategoryID";
            if (!string.IsNullOrEmpty(Request.QueryString["brandcat"]))
                additionalFilters += " AND p.BrandcatID = @BrandcatID";

            // Compose final SQL WITHOUT using string interpolation to avoid accidental '{' chars
            string query = "SELECT DISTINCT p.ProductID, p.ProductName, p.OriginalPrice, p.DiscountedPrice, " +
                           "p.Description, p.IsNew, p.IsOnSale, p.Rating, p.ImageURL " +
                           "FROM Products p " +
                           "LEFT JOIN ProductImages pi ON p.ProductID = pi.ProductID AND pi.IsPrimary = 1 " +
                           "WHERE (" + rangeWhere.ToString() + ") " + additionalFilters + " " +
                           "ORDER BY p.DiscountedPrice ASC";

            // Debug: write the final SQL to Output (helps see if any '{' or bad characters exist)
            System.Diagnostics.Debug.WriteLine("BindProductsByMultiplePrices - SQL:\n" + query);

            using (SqlCommand cmd = new SqlCommand(query, con))
            {
                // Add price parameters
                for (int i = 0; i < ranges.Count; i++)
                {
                    cmd.Parameters.AddWithValue("@Min" + i.ToString(), ranges[i].Item1);
                    cmd.Parameters.AddWithValue("@Max" + i.ToString(), ranges[i].Item2);
                }

                // Add category/brand parameters if present
                if (!string.IsNullOrEmpty(Request.QueryString["category"]))
                    cmd.Parameters.AddWithValue("@CategoryID", Convert.ToInt32(Request.QueryString["category"]));
                if (!string.IsNullOrEmpty(Request.QueryString["brandcat"]))
                    cmd.Parameters.AddWithValue("@BrandcatID", Convert.ToInt32(Request.QueryString["brandcat"]));

                DataTable dt = new DataTable();
                using (SqlDataAdapter da = new SqlDataAdapter(cmd))
                {
                    da.Fill(dt);
                }

                AddWishlistFlag(dt, con);
                AddCartFlag(dt, con);

                rptProducts.DataSource = dt;
                rptProducts.DataBind();

                rptProductsList.DataSource = dt;
                rptProductsList.DataBind();
            }
        }
    }


}
