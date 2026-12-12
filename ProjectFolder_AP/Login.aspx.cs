using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web;
using System.Web.Security;
using System.Web.UI;

namespace ProjectFolder_AP
{
    public partial class Login : Page
    {
        // Normal cookie: sirf last email yaad rakhne ke liye (password kabhi nahi)
        private const string EmailCookieName = "SaffronLastEmail";

        protected void Page_Load(object sender, EventArgs e)
        {
            if (IsPostBack)
            {
                return;
            }

            // Pehle se logged in hai to Dashboard par bhejo
            if (Request.IsAuthenticated)
            {
                Response.Redirect("~/Dashboard.aspx");
                return;
            }

            // Last email cookie se wapas bhar do
            HttpCookie emailCookie = Request.Cookies[EmailCookieName];
            if (emailCookie != null && !string.IsNullOrEmpty(emailCookie.Value))
            {
                txtEmail.Text = HttpUtility.UrlDecode(emailCookie.Value);
                chkRemember.Checked = true;
            }

            // Agar Signup page redirect kare: Login.aspx?registered=1
            if (Request.QueryString["registered"] == "1")
            {
                ShowMessage("Account created. Please log in.", System.Drawing.Color.Green);
            }
        }

        protected void btnLogin_Click(object sender, EventArgs e)
        {
            if (!Page.IsValid)
            {
                return;
            }

            string email = txtEmail.Text.Trim();
            string password = txtPassword.Text;

            int userId = 0;
            string fullName = null;
            string storedEmail = null;
            string storedPassword = null;

            string connectionString =
                ConfigurationManager.ConnectionStrings["SaffronDB"].ConnectionString;

            try
            {
                using (SqlConnection con = new SqlConnection(connectionString))
                using (SqlCommand cmd = new SqlCommand(
                    "SELECT UserID, FullName, Email, Password FROM Users WHERE Email = @Email", con))
                {
                    cmd.Parameters.Add("@Email", SqlDbType.VarChar, 150).Value = email;

                    con.Open();

                    using (SqlDataReader reader = cmd.ExecuteReader())
                    {
                        if (reader.Read())
                        {
                            userId = reader.GetInt32(0);
                            fullName = reader.GetString(1);
                            storedEmail = reader.GetString(2);
                            storedPassword = reader.GetString(3);
                        }
                    }
                }
            }
            catch (SqlException ex)
            {
                System.Diagnostics.Debug.WriteLine(ex.ToString());
                ShowMessage("Cannot reach the database. Please try again later.", System.Drawing.Color.Red);
                return;
            }

            // Password C# mein compare hota hai (capital/small letter ka farq dekhta hai)
            if (storedPassword == null ||
                !string.Equals(password, storedPassword, StringComparison.Ordinal))
            {
                // Email galat ho ya password galat, message ek hi
                ShowMessage("Invalid email or password.", System.Drawing.Color.Red);
                return;
            }

            // ---------- Login theek hai ----------

            // 1) Session: user ka ID aur naam yaad rakho
            Session.Clear();
            Session["UserID"] = userId;
            Session["FullName"] = fullName;

            // 2) Login cookie (SaffronAuth) banao
            //    Remember me ON  => cookie browser band hone ke baad bhi rahegi
            //    Remember me OFF => browser band = logout
            FormsAuthentication.SetAuthCookie(storedEmail, chkRemember.Checked);

            // 3) Last email wali cookie
            SetEmailCookie(storedEmail, chkRemember.Checked);

            // Jis page se aaya tha wahin wapas, warna Default page
            string returnUrl = Request.QueryString["ReturnUrl"];
            if (IsLocalUrl(returnUrl))
            {
                Response.Redirect(returnUrl, false);
            }
            else
            {
                // TODO: Jab Dashboard.aspx ban jaye to yahan "~/Dashboard.aspx" kar dena
                Response.Redirect("~/Dashboard.aspx", false);
            }
            Context.ApplicationInstance.CompleteRequest();
        }

        private void SetEmailCookie(string email, bool remember)
        {
            HttpCookie cookie = new HttpCookie(EmailCookieName);
            cookie.HttpOnly = true;
            cookie.Path = "/";

            if (remember)
            {
                cookie.Value = HttpUtility.UrlEncode(email);
                cookie.Expires = DateTime.Now.AddDays(30);
            }
            else
            {
                // Remember me band hai: purani cookie delete kar do
                cookie.Value = string.Empty;
                cookie.Expires = DateTime.Now.AddDays(-1);
            }

            Response.Cookies.Add(cookie);
        }

        // ReturnUrl sirf apni site ka hona chahiye (dusri site par redirect na ho)
        private static bool IsLocalUrl(string url)
        {
            if (string.IsNullOrEmpty(url))
            {
                return false;
            }

            if (url[0] == '/')
            {
                return url.Length == 1 || (url[1] != '/' && url[1] != '\\');
            }

            if (url[0] == '~')
            {
                return url.Length > 1 && url[1] == '/';
            }

            return false;
        }

        private void ShowMessage(string text, System.Drawing.Color color)
        {
            lblMessage.ForeColor = color;
            lblMessage.Text = text;
        }
    }
}