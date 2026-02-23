using System;
using System.IO;
using System.Web.UI;

namespace PSAUStay
{
    public partial class SimpleUploadTest : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            lblResult.Text = "Ready to test upload...";
        }

        protected void btnTest_Click(object sender, EventArgs e)
        {
            try
            {
                if (!FileUpload1.HasFile)
                {
                    lblResult.Text = "Please select a file first.";
                    return;
                }

                // Test 1: Basic file save
                string uploadFolder = Server.MapPath("~/Uploads/Test/");
                if (!Directory.Exists(uploadFolder))
                    Directory.CreateDirectory(uploadFolder);

                string fileName = "test_" + DateTime.Now.Ticks + "_" + FileUpload1.FileName;
                string physicalPath = Path.Combine(uploadFolder, fileName);
                
                FileUpload1.SaveAs(physicalPath);
                
                lblResult.Text = $"✅ File saved successfully to: {physicalPath}<br/>Size: {FileUpload1.PostedFile.ContentLength} bytes";
                lblResult.ForeColor = System.Drawing.Color.Green;
            }
            catch (Exception ex)
            {
                lblResult.Text = $"❌ Upload failed: {ex.Message}<br/><br/>Full error:<br/>{ex.ToString()}";
                lblResult.ForeColor = System.Drawing.Color.Red;
            }
        }
    }
}
