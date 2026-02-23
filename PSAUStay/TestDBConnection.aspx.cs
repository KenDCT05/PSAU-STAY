using System;
using System.Configuration;
using System.Data.SqlClient;

namespace PSAUStay
{
    public partial class TestDBConnection : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            try
            {
                string connStr = ConfigurationManager.ConnectionStrings["PSAUStayConnection"].ConnectionString;
                
                using (SqlConnection con = new SqlConnection(connStr))
                {
                    con.Open();
                    lblResult.Text = "✅ Database connection successful!";
                    lblResult.ForeColor = System.Drawing.Color.Green;
                    
                    // Test query
                    string sql = "SELECT COUNT(*) FROM RoomPaymentUploads";
                    using (SqlCommand cmd = new SqlCommand(sql, con))
                    {
                        int count = (int)cmd.ExecuteScalar();
                        lblResult.Text += $"<br/>Found {count} records in RoomPaymentUploads table.";
                    }
                }
            }
            catch (Exception ex)
            {
                lblResult.Text = $"❌ Database connection failed: {ex.Message}";
                lblResult.ForeColor = System.Drawing.Color.Red;
            }
        }
    }
}
