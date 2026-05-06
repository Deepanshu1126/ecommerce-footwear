using System;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;
using System.Web.UI.WebControls;

public partial class Admin_status : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            LoadOrders();
        }
    }

    // Safe method to bind dropdown selected value
    protected string BindStatus(object status)
    {
        return status != DBNull.Value ? status.ToString() : "Pending";
    }

    void LoadOrders()
    {
        string query = "SELECT OrderID, FirstName, LastName, Email, TotalPrice, PaymentMethod, Status, CreatedAt FROM Orders ORDER BY CreatedAt DESC";

        using (SqlConnection con = new SqlConnection(ConfigurationManager.ConnectionStrings["mycon"].ConnectionString))
        using (SqlDataAdapter da = new SqlDataAdapter(query, con))
        {
            DataTable dt = new DataTable();
            da.Fill(dt);
            gvOrders.DataSource = dt;
            gvOrders.DataBind();
        }
    }

    protected void gvOrders_RowCommand(object sender, GridViewCommandEventArgs e)
    {
        if (e.CommandName == "UpdateStatus")
        {
            int orderId = Convert.ToInt32(e.CommandArgument);
            GridViewRow row = (GridViewRow)((Button)e.CommandSource).NamingContainer;

            DropDownList ddlStatus = row.FindControl("ddlStatus") as DropDownList;

            if (ddlStatus == null)
            {
                lblMessage.Text = "Could not find the status dropdown!";
                lblMessage.CssClass = "text-danger";
                return;
            }

            string newStatus = ddlStatus.SelectedValue ?? "Pending";

            try
            {
                using (SqlConnection con = new SqlConnection(ConfigurationManager.ConnectionStrings["mycon"].ConnectionString))
                using (SqlCommand cmd = new SqlCommand("UPDATE Orders SET Status=@Status WHERE OrderID=@OrderID", con))
                {
                    cmd.Parameters.AddWithValue("@Status", newStatus);
                    cmd.Parameters.AddWithValue("@OrderID", orderId);

                    con.Open();
                    cmd.ExecuteNonQuery();
                }

                lblMessage.Text = "Order {orderId} status updated to {newStatus}.";
                lblMessage.CssClass = "text-success";

                // Reload GridView to reflect the updated status
                LoadOrders();
            }
            catch (Exception ex)
            {
                lblMessage.Text = "Error updating status: " + ex.Message;
                lblMessage.CssClass = "text-danger";
            }
        }
    }
}
