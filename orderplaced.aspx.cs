using System;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;
using System.Web.UI.WebControls;

public partial class _orderplaced : System.Web.UI.Page
{
    SqlConnection con = new SqlConnection(ConfigurationManager.ConnectionStrings["mycon"].ConnectionString);

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            if (Session["UserEmail"] == null)
            {
                string returnUrl = Server.UrlEncode(Request.RawUrl);
                Response.Redirect("login.aspx?ReturnUrl=" + returnUrl);
                return;
            }
            // Check if OrderID is passed in query string (from checkout)
            if (!string.IsNullOrEmpty(Request.QueryString["OrderID"]))
            {
                LoadOrderDetails(Request.QueryString["OrderID"]);
            }
            else
            {
                // Fallback: Load the most recent order if no OrderID is provided
                LoadMostRecentOrder();
            }
            // Set delivery date (5-7 days from today)
            SetDeliveryDate();
        }
    }

    private void LoadOrderDetails(string orderId)
    {
        string userEmail = Session["UserEmail"].ToString();
        string query = @"
            SELECT
                O.OrderID,
                O.CreatedAt AS OrderDate,
                O.TotalPrice,
                OI.Quantity,
                OI.Price,
                (OI.Quantity * OI.Price) AS ItemTotal,
                P.ProductName
            FROM Orders O
            INNER JOIN OrderItems OI ON O.OrderID = OI.OrderID
            INNER JOIN Products P ON OI.ProductID = P.ProductID
            WHERE O.Email = @Email AND O.OrderID = @OrderID
            ORDER BY O.CreatedAt DESC";
        SqlDataAdapter da = new SqlDataAdapter(query, con);
        da.SelectCommand.Parameters.AddWithValue("@Email", userEmail);
        da.SelectCommand.Parameters.AddWithValue("@OrderID", orderId);
        DataTable dt = new DataTable();
        da.Fill(dt);
        if (dt.Rows.Count > 0)
        {
            rptOrderDetails.DataSource = dt;
            rptOrderDetails.DataBind();
            lblTotalPrice.Text = dt.Rows[0]["TotalPrice"].ToString();
            lnkTrackOrder.NavigateUrl = "TrackOrder.aspx?OrderID=" + dt.Rows[0]["OrderID"].ToString();
        }
        else
        {
            rptOrderDetails.DataSource = null;
            rptOrderDetails.DataBind();
        }
    }

    private void LoadMostRecentOrder()
    {
        string userEmail = Session["UserEmail"].ToString();
        string query = @"
            SELECT
                O.OrderID,
                O.CreatedAt AS OrderDate,
                O.TotalPrice,
                OI.Quantity,
                OI.Price,
                (OI.Quantity * OI.Price) AS ItemTotal,
                P.ProductName
            FROM Orders O
            INNER JOIN OrderItems OI ON O.OrderID = OI.OrderID
            INNER JOIN Products P ON OI.ProductID = P.ProductID
            WHERE O.Email = @Email
            AND O.OrderID = (
                SELECT TOP 1 OrderID
                FROM Orders
                WHERE Email = @Email
                ORDER BY CreatedAt DESC
            )
            ORDER BY O.CreatedAt DESC";
        SqlDataAdapter da = new SqlDataAdapter(query, con);
        da.SelectCommand.Parameters.AddWithValue("@Email", userEmail);
        DataTable dt = new DataTable();
        da.Fill(dt);
        if (dt.Rows.Count > 0)
        {
            rptOrderDetails.DataSource = dt;
            rptOrderDetails.DataBind();
            lblTotalPrice.Text = dt.Rows[0]["TotalPrice"].ToString();
            lnkTrackOrder.NavigateUrl = "TrackOrder.aspx?OrderID=" + dt.Rows[0]["OrderID"].ToString();
        }
        else
        {
            rptOrderDetails.DataSource = null;
            rptOrderDetails.DataBind();
        }
    }

    private void SetDeliveryDate()
    {
        DateTime today = DateTime.Now;
        DateTime deliveryStart = today.AddDays(5); // 5 days from today
        DateTime deliveryEnd = today.AddDays(7);   // 7 days from today
        lblDeliveryDate.Text = "{deliveryStart:ddd, dd MMM} - {deliveryEnd:ddd, dd MMM}";
    }
}