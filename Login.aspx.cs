using System;
using System.Data.SqlClient;
using System.Web.UI;

namespace Graduation_Project_Host
{
    public partial class Login : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
        }

        protected void Button1_Click(object sender, EventArgs e)
        {
            string user = TextBox1.Text.Trim();
            string pass = TextBox2.Text.Trim();

            try
            {
                string connStr = System.Configuration.ConfigurationManager.ConnectionStrings["MyDB"].ConnectionString;
                using (SqlConnection conn = new SqlConnection(connStr))
                {
                    conn.Open();

                    string sql = "SELECT pass FROM dbo.Accounts WHERE LTRIM(RTRIM(email)) = @Email";
                    SqlCommand cmd = new SqlCommand(sql, conn);
                    cmd.Parameters.AddWithValue("@Email", user);

                    object result = cmd.ExecuteScalar();

                    if (result != null)
                    {
                        string dbPass = result.ToString().Trim();
                        if (dbPass == pass)
                        {
                            Session["UserEmail"] = user;
                            Response.Redirect("Home.aspx");
                        }
                        else
                        {
                            lblMsg.Text = "❌ Invalid password!";
                        }
                    }
                    else
                    {
                        lblMsg.Text = "❌ Email not found!";
                    }
                }
            }
            catch (Exception ex)
            {
                lblMsg.Text = "⚠ Error: " + ex.Message;
            }
        }
    }
}
