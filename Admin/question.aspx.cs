using System;
using System.Configuration;
using System.Data.SqlClient;

public partial class Admin_question : System.Web.UI.Page
{
    string cs = ConfigurationManager.ConnectionStrings["mycon"].ConnectionString;

    protected void btnSave_Click(object sender, EventArgs e)
    {
        // Validation
        if (string.IsNullOrWhiteSpace(txtQuestion.Text) || string.IsNullOrWhiteSpace(txtAnswer.Text))
        {
            lblMsg.Text = "❗ Please enter both Question and Answer.";
            lblMsg.ForeColor = System.Drawing.Color.Red;
            return;
        }

        using (SqlConnection con = new SqlConnection(cs))
        {
            string query = "INSERT INTO FAQ (Question, Answer, IsActive) VALUES (@Question, @Answer, @IsActive)";
            SqlCommand cmd = new SqlCommand(query, con);

            cmd.Parameters.AddWithValue("@Question", txtQuestion.Text.Trim());
            cmd.Parameters.AddWithValue("@Answer", txtAnswer.Text.Trim());
            cmd.Parameters.AddWithValue("@IsActive", chkIsActive.Checked);

            con.Open();
            cmd.ExecuteNonQuery();
        }

        lblMsg.Text = "✅ FAQ added successfully!";
        lblMsg.ForeColor = System.Drawing.Color.Green;

        // Clear Fields
        txtQuestion.Text = "";
        txtAnswer.Text = "";
        chkIsActive.Checked = true;
    }
}
