using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class _wishlist : System.Web.UI.Page
{
    SqlConnection con = new SqlConnection(ConfigurationManager.ConnectionStrings["mycon"].ConnectionString);

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            if (Session["UserEmail"] == null)
            {
                Response.Redirect("login.aspx");
            }
            else
            {
                BindWishlist();
            }
        }
    }

    private void BindWishlist()
    {
        string userEmail = Session["UserEmail"].ToString();

        string query = @"
        SELECT 
            W.WishlistID,
            W.ProductID,
            P.ProductName,
            P.OriginalPrice,
            ISNULL(P.DiscountedPrice, P.OriginalPrice) AS Price,
            I.ImageURL
        FROM Wishlist W
        INNER JOIN Products P ON W.ProductID = P.ProductID
        LEFT JOIN ProductImages I ON P.ProductID = I.ProductID AND I.IsPrimary = 1
        WHERE W.Email = @Email";

        SqlDataAdapter da = new SqlDataAdapter(query, con);
        da.SelectCommand.Parameters.AddWithValue("@Email", userEmail);

        DataTable dt = new DataTable();
        da.Fill(dt);

        rptWishlist.DataSource = dt;
        rptWishlist.DataBind();
    }

    protected void rptWishlist_ItemCommand(object source, RepeaterCommandEventArgs e)
    {
        string userEmail = Session["UserEmail"].ToString();

        if (e.CommandName == "Remove")
        {
            int wishlistId = Convert.ToInt32(e.CommandArgument);

            using (SqlConnection con = new SqlConnection(ConfigurationManager.ConnectionStrings["mycon"].ConnectionString))
            {
                string query = "DELETE FROM Wishlist WHERE WishlistID=@WishlistID AND Email=@Email";
                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@WishlistID", wishlistId);
                cmd.Parameters.AddWithValue("@Email", userEmail);

                con.Open();
                cmd.ExecuteNonQuery();
            }

            BindWishlist();
        }

        if (e.CommandName == "AddToCart")
        {
            int productId = Convert.ToInt32(e.CommandArgument);

            using (SqlConnection con = new SqlConnection(ConfigurationManager.ConnectionStrings["mycon"].ConnectionString))
            {
                con.Open();

                // Check if product is already in cart
                string checkQuery = "SELECT COUNT(*) FROM Cart WHERE ProductID=@ProductID AND Email=@Email";
                SqlCommand checkCmd = new SqlCommand(checkQuery, con);
                checkCmd.Parameters.AddWithValue("@ProductID", productId);
                checkCmd.Parameters.AddWithValue("@Email", userEmail);

                int exists = (int)checkCmd.ExecuteScalar();

                if (exists > 0)
                {
                    // Increment quantity
                    string updateQuery = "UPDATE Cart SET Quantity = Quantity + 1 WHERE ProductID=@ProductID AND Email=@Email";
                    SqlCommand updateCmd = new SqlCommand(updateQuery, con);
                    updateCmd.Parameters.AddWithValue("@ProductID", productId);
                    updateCmd.Parameters.AddWithValue("@Email", userEmail);
                    updateCmd.ExecuteNonQuery();
                }
                else
                {
                    // Add new product
                    string insertQuery = "INSERT INTO Cart (ProductID, Quantity, Email) VALUES (@ProductID, 1, @Email)";
                    SqlCommand insertCmd = new SqlCommand(insertQuery, con);
                    insertCmd.Parameters.AddWithValue("@ProductID", productId);
                    insertCmd.Parameters.AddWithValue("@Email", userEmail);
                    insertCmd.ExecuteNonQuery();
                }

                
            }

            BindWishlist();

            // Show popup alert
            ClientScript.RegisterStartupScript(this.GetType(), "alert", "alert('Product has been added to cart!');", true);
        }
    }
}
