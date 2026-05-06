using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;

public partial class Admin_Dashboard : System.Web.UI.Page
{
    string conStr = ConfigurationManager.ConnectionStrings["mycon"].ConnectionString;

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            LoadMetrics();
            LoadTopProducts();
        }
    }

    void LoadMetrics()
    {
        using (SqlConnection con = new SqlConnection(conStr))
        {
            con.Open();

            SqlCommand cmd = new SqlCommand(@"
                SELECT 
                    (SELECT ISNULL(SUM(TotalPrice), 0) FROM Orders) AS TotalRevenue,
                    (SELECT COUNT(*) FROM Users) AS UsersCount,
                    (SELECT COUNT(*) FROM Products) AS ProductCount,
                    (SELECT COUNT(*) FROM Orders) AS OrderCount", con);

            SqlDataReader dr = cmd.ExecuteReader();
            if (dr.Read())
            {
                lblRevenue.Text = "₹" + Convert.ToDecimal(dr["TotalRevenue"]).ToString("N0");
                lblUsers.Text = dr["UsersCount"].ToString();
                lblProducts.Text = dr["ProductCount"].ToString();
                lblOrders.Text = dr["OrderCount"].ToString();
            }
            dr.Close();
        }
    }

    void LoadTopProducts()
    {
        using (SqlConnection con = new SqlConnection(ConfigurationManager.ConnectionStrings["mycon"].ConnectionString))
        {
            string query = @"
            SELECT TOP 10 
                ProductName,
                OriginalPrice AS Revenue,
                StockQuantity AS Quantity,
                CASE 
                    WHEN StockQuantity > 25 THEN 'In Stock'
                    WHEN StockQuantity BETWEEN 1 AND 100 THEN 'Low Stock'
                    ELSE 'Out of Stock'
                END AS Status
            FROM Products
            ORDER BY ProductID DESC"; // 👈 show latest inserted first

            SqlDataAdapter da = new SqlDataAdapter(query, con);
            DataTable dt = new DataTable();
            da.Fill(dt);

            gvTopProducts.EmptyDataText = "No product data available.";
            gvTopProducts.DataSource = dt;
            gvTopProducts.DataBind();
        }
    }


}
