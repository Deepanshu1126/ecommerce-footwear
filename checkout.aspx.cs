using System;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;
using System.Collections.Generic;

public partial class _checkout : System.Web.UI.Page
{
    // SQL connection from Web.config
    SqlConnection con = new SqlConnection(ConfigurationManager.ConnectionStrings["mycon"].ConnectionString);

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            if (Session["UserEmail"] == null)
            {
                // Redirect to login with return URL
                string returnUrl = Server.UrlEncode(Request.RawUrl);
                Response.Redirect("login.aspx?ReturnUrl=" + returnUrl);
                return;
            }

            LoadCartItemsFromDB();
        }
    }
    
    // Load cart items for the logged-in user
    private void LoadCartItemsFromDB()
    {
        string userEmail = Session["UserEmail"].ToString();

        string query = @"
    SELECT C.ProductID, C.Quantity, C.Size, 
           P.ProductName, ISNULL(P.DiscountedPrice, P.OriginalPrice) AS Price, I.ImageURL
    FROM Cart C
    INNER JOIN Products P ON C.ProductID = P.ProductID
    LEFT JOIN ProductImages I ON P.ProductID = I.ProductID AND I.IsPrimary = 1
    WHERE C.Email = @Email";


        SqlDataAdapter da = new SqlDataAdapter(query, con);
        da.SelectCommand.Parameters.AddWithValue("@Email", userEmail);

        DataTable dt = new DataTable();
        da.Fill(dt);

        if (dt.Rows.Count > 0)
        {
            rptCartItems.DataSource = dt;
            rptCartItems.DataBind();

            decimal subtotal = 0;
            foreach (DataRow row in dt.Rows)
                subtotal += Convert.ToDecimal(row["Price"]) * Convert.ToInt32(row["Quantity"]);

            lblSubtotal.Text = subtotal.ToString("0.00");
            lblTotal.Text = subtotal.ToString("0.00");
        }
        else
        {
            lblSubtotal.Text = "0.00";
            lblTotal.Text = "0.00";
        }
    }

    protected void btnPlaceOrder_Click(object sender, EventArgs e)
    {
        if (Session["UserEmail"] == null)
        {
            string returnUrl = Server.UrlEncode(Request.RawUrl);
            Response.Redirect("login.aspx?ReturnUrl=" + returnUrl);
            return;
        }

        string userEmail = Session["UserEmail"].ToString();

        try
        {
            con.Open();

            // 1️⃣ Determine selected payment method
            string paymentMethod = "";
            if (rbCOD.Checked) paymentMethod = "Cash on Delivery";
            else paymentMethod = "Not Selected";

            // 2️⃣ Insert Order
            string insertOrder = @"
                INSERT INTO Orders (FirstName, LastName, Email, TotalPrice, PaymentMethod, ShippingAddress, BillingAddress)
                VALUES (@FirstName, @LastName, @Email, @TotalPrice, @PaymentMethod, @ShippingAddress, @BillingAddress);
                SELECT CAST(SCOPE_IDENTITY() AS INT);";

            int orderID;
            using (SqlCommand cmd = new SqlCommand(insertOrder, con))
            {
                cmd.Parameters.AddWithValue("@FirstName", txtFirstName.Text.Trim());
                cmd.Parameters.AddWithValue("@LastName", txtLastName.Text.Trim());
                cmd.Parameters.AddWithValue("@Email", userEmail);
                cmd.Parameters.AddWithValue("@TotalPrice", Convert.ToDecimal(lblTotal.Text.Trim()));
                cmd.Parameters.AddWithValue("@PaymentMethod", paymentMethod);

                string fullAddress = txtAddress.Text.Trim() + ", " + txtCity.Text.Trim() + ", " + ddlCountry.SelectedValue + " - " + txtPinCode.Text.Trim();
                cmd.Parameters.AddWithValue("@ShippingAddress", fullAddress);
                cmd.Parameters.AddWithValue("@BillingAddress", fullAddress);

                object result = cmd.ExecuteScalar();
                if (result != null)
                    orderID = Convert.ToInt32(result);
                else
                    throw new Exception("Failed to create order.");
            }

            // 3️⃣ Get Cart Items
            // 3️⃣ Get Cart Items
            string query = @"
    SELECT C.ProductID, C.Quantity, C.Size, 
           P.ProductName, ISNULL(P.DiscountedPrice, P.OriginalPrice) AS Price, I.ImageURL
    FROM Cart C
    INNER JOIN Products P ON C.ProductID = P.ProductID
    LEFT JOIN ProductImages I ON P.ProductID = I.ProductID AND I.IsPrimary = 1
    WHERE C.Email = @Email";

            List<CartItem> cartItems = new List<CartItem>();
            using (SqlCommand cmdCart = new SqlCommand(query, con))
            {
                cmdCart.Parameters.AddWithValue("@Email", userEmail);
                using (SqlDataReader reader = cmdCart.ExecuteReader())
                {
                    while (reader.Read())
                    {
                        cartItems.Add(new CartItem
                        {
                            ProductID = Convert.ToInt32(reader["ProductID"]),
                            Quantity = Convert.ToInt32(reader["Quantity"]),
                            Price = Convert.ToDecimal(reader["Price"]),
                            Size = reader["Size"].ToString()
                        });
                    }
                }
            }


            // 4️⃣ Insert Order Items
            foreach (var item in cartItems)
            {
                string insertItem = @"
    INSERT INTO OrderItems (OrderID, ProductID, Quantity, Price, Total, Size)
    VALUES (@OrderID, @ProductID, @Quantity, @Price, @Total, @Size)";

                using (SqlCommand cmdItem = new SqlCommand(insertItem, con))
                {
                    cmdItem.Parameters.AddWithValue("@OrderID", orderID);
                    cmdItem.Parameters.AddWithValue("@ProductID", item.ProductID);
                    cmdItem.Parameters.AddWithValue("@Quantity", item.Quantity);
                    cmdItem.Parameters.AddWithValue("@Price", item.Price);
                    cmdItem.Parameters.AddWithValue("@Total", item.Price * item.Quantity);
                    cmdItem.Parameters.AddWithValue("@Size", item.Size);

                    cmdItem.ExecuteNonQuery();
                }
            }

            // 5️⃣ Clear Cart
            string clearCart = "DELETE FROM Cart WHERE Email = @Email";
            using (SqlCommand cmdClear = new SqlCommand(clearCart, con))
            {
                cmdClear.Parameters.AddWithValue("@Email", userEmail);
                cmdClear.ExecuteNonQuery();
            }

            Response.Write("<script>alert('Order placed successfully!');window.location='orderplaced.aspx';</script>");
        }
        catch (Exception ex)
        {
            Response.Write("<script>alert('Error: " + ex.Message.Replace("'", "") + "');</script>");
        }
        finally
        {
            if (con.State == System.Data.ConnectionState.Open)
                con.Close();
        }
    }
}

// CartItem class
public class CartItem
{
    public int ProductID { get; set; }
    public int Quantity { get; set; }
    public decimal Price { get; set; }
    public string Size { get; set; }

}
