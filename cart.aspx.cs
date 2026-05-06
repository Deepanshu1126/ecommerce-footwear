using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class _cart : System.Web.UI.Page
{
    SqlConnection con = new SqlConnection(ConfigurationManager.ConnectionStrings["mycon"].ConnectionString);

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            BindCart();
        }
    }

    // ---------------------- Get user or guest ID ----------------------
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

    // ---------------------- Bind Cart ----------------------
    private void BindCart()
    {
        string userEmail = GetUserOrGuestId(); // Guest or logged-in user

        string query = @"
        SELECT 
            MIN(C.CartID) AS CartID, 
            C.ProductID, 
            SUM(C.Quantity) AS Quantity, 
            P.ProductName, 
            P.OriginalPrice, 
            ISNULL(P.DiscountedPrice, P.OriginalPrice) AS DiscountedPrice,
            I.ImageURL
        FROM Cart C
        INNER JOIN Products P ON C.ProductID = P.ProductID
        LEFT JOIN ProductImages I ON P.ProductID = I.ProductID AND I.IsPrimary = 1
        WHERE C.Email = @Email
        GROUP BY C.ProductID, P.ProductName, P.OriginalPrice, P.DiscountedPrice, I.ImageURL";

        SqlDataAdapter da = new SqlDataAdapter(query, con);
        da.SelectCommand.Parameters.AddWithValue("@Email", userEmail);

        DataTable dt = new DataTable();
        da.Fill(dt);

        rptCart.DataSource = dt;
        rptCart.DataBind();

        // Subtotal Calculation
        decimal subTotal = 0;
        foreach (DataRow row in dt.Rows)
        {
            decimal price = Convert.ToDecimal(row["DiscountedPrice"]);
            int qty = Convert.ToInt32(row["Quantity"]);
            subTotal += price * qty;
        }

        lblSubTotal.Text = "₹" + subTotal.ToString("0.00");
        lblTotal.Text = "₹" + subTotal.ToString("0.00");
    }

    // ---------------------- Delete cart item ----------------------
    protected void rptCart_ItemCommand(object source, RepeaterCommandEventArgs e)
    {
        if (e.CommandName == "DeleteItem")
        {
            int cartId = Convert.ToInt32(e.CommandArgument);
            string userEmail = GetUserOrGuestId(); // Guest or user

            using (SqlConnection con = new SqlConnection(ConfigurationManager.ConnectionStrings["mycon"].ConnectionString))
            {
                string query = "DELETE FROM Cart WHERE CartID = @CartID AND Email = @Email";
                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@CartID", cartId);
                cmd.Parameters.AddWithValue("@Email", userEmail);

                con.Open();
                cmd.ExecuteNonQuery();
            }

            BindCart();
        }
    }

    protected void btnCheckout_Click(object sender, EventArgs e)
    {
        // Guests can proceed to checkout too
        Response.Redirect("checkout.aspx");
    }
}
