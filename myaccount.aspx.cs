using System;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;

public partial class _myaccount : System.Web.UI.Page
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
                LoadUserInfo();
                LoadOrders();
                LoadAddress();

                // Default: hide edit panel
                editAddress.Style["display"] = "none";
            }
        }
    }

    void LoadUserInfo()
    {
        string email = Session["UserEmail"].ToString();

        using (SqlCommand cmd = new SqlCommand("SELECT FirstName, LastName, Email, Birthdate FROM Users WHERE Email=@Email", con))
        {
            cmd.Parameters.AddWithValue("@Email", email);
            con.Open();
            SqlDataReader dr = cmd.ExecuteReader();
            if (dr.Read())
            {
                lblUserName.Text = "Hello " + dr["FirstName"] + " " + dr["LastName"];
                lblFullName.Text = dr["FirstName"] + " " + dr["LastName"];
                lblEmail.Text = dr["Email"].ToString();
                lblDob.Text = dr["Birthdate"] != DBNull.Value ?
                              Convert.ToDateTime(dr["Birthdate"]).ToString("MMMM dd, yyyy") :
                              "Not Provided";
            }
            con.Close();
        }
    }

    void LoadOrders()
    {
        string email = Session["UserEmail"].ToString();
        DataTable dt = new DataTable();

        using (SqlDataAdapter da = new SqlDataAdapter("SELECT OrderID, CreatedAt, TotalPrice, PaymentMethod, Status FROM Orders WHERE Email=@Email ORDER BY CreatedAt DESC", con))
        {
            da.SelectCommand.Parameters.AddWithValue("@Email", email);
            da.Fill(dt);
        }

        gvOrders.DataSource = dt;
        gvOrders.DataBind();
    }

    int latestOrderId = 0;

    void LoadAddress()
    {
        string email = Session["UserEmail"].ToString();

        using (SqlCommand cmd = new SqlCommand("SELECT TOP 1 OrderID, ShippingAddress, BillingAddress FROM Orders WHERE Email=@Email ORDER BY OrderID DESC", con))
        {
            cmd.Parameters.AddWithValue("@Email", email);
            con.Open();
            SqlDataReader dr = cmd.ExecuteReader();
            if (dr.Read())
            {
                latestOrderId = Convert.ToInt32(dr["OrderID"]);
                ViewState["OrderID"] = latestOrderId;

                lblShipping.Text = dr["ShippingAddress"].ToString();
                lblBilling.Text = dr["BillingAddress"].ToString();

                txtShipping.Text = dr["ShippingAddress"].ToString();
                txtBilling.Text = dr["BillingAddress"].ToString();
            }
            else
            {
                lblShipping.Text = "Not Available";
                lblBilling.Text = "Not Available";
            }
            con.Close();
        }
    }

    protected void btnEditAddress_Click(object sender, EventArgs e)
    {
        viewAddress.Style["display"] = "none";
        editAddress.Style["display"] = "block";
    }

    protected void btnCancelEdit_Click(object sender, EventArgs e)
    {
        editAddress.Style["display"] = "none";
        viewAddress.Style["display"] = "block";
    }

    protected void btnUpdateAddress_Click(object sender, EventArgs e)
    {
        if (ViewState["OrderID"] == null)
        {
            lblAddressMsg.Text = "No order found!";
            lblAddressMsg.ForeColor = System.Drawing.Color.Red;
            return;
        }

        using (SqlCommand cmd = new SqlCommand("UPDATE Orders SET ShippingAddress=@Shipping, BillingAddress=@Billing WHERE OrderID=@OrderID", con))
        {
            cmd.Parameters.AddWithValue("@Shipping", txtShipping.Text.Trim());
            cmd.Parameters.AddWithValue("@Billing", txtBilling.Text.Trim());
            cmd.Parameters.AddWithValue("@OrderID", ViewState["OrderID"]);

            con.Open();
            cmd.ExecuteNonQuery();
            con.Close();
        }

        lblAddressMsg.Text = "✅ Address updated successfully!";
        lblAddressMsg.ForeColor = System.Drawing.Color.Green;

        LoadAddress();

        editAddress.Style["display"] = "none";
        viewAddress.Style["display"] = "block";
    }

    protected void gvOrders_RowCommand(object sender, System.Web.UI.WebControls.GridViewCommandEventArgs e)
    {
        if (e.CommandName == "CancelOrder")
        {
            int orderId = Convert.ToInt32(e.CommandArgument);

            using (SqlCommand cmd = new SqlCommand("UPDATE Orders SET Status='Cancelled' WHERE OrderID=@OrderID", con))
            {
                cmd.Parameters.AddWithValue("@OrderID", orderId);
                con.Open();
                cmd.ExecuteNonQuery();
                con.Close();
            }

            LoadOrders();
        }
    }
}
