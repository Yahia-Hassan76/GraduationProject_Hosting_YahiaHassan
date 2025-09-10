using System;
using System.Web.UI;

namespace Graduation_Project_Host
{
    public partial class Home : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack) // أول مرة الصفحة تتفتح
            {
                if (Session["UserEmail"] == null)
                {
                    // لو مفيش تسجيل دخول → رجع المستخدم لصفحة Login
                    Response.Redirect("Login.aspx");
                }
                else
                {
                    // اعرض البريد اللي دخل بيه
                    lblUser.Text = "👋 Hello, " + Session["UserEmail"].ToString();
                }
            }
        }

        protected void btnLogout_Click(object sender, EventArgs e)
        {
            Session.Clear(); // مسح البيانات من الـ Session
            Response.Redirect("Login.aspx"); // رجوع لصفحة تسجيل الدخول
        }

        protected void btnChatBot_Click(object sender, EventArgs e)
        {
            // فتح صفحة الشات بوت مباشرة
            Response.Redirect("ChatBot.aspx");
        }
    }
}
