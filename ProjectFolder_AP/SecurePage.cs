using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web;
using System.Web.Security;
using System.Web.UI;

namespace ProjectFolder_AP
{
    /// <summary>
    /// Jis page ko sirf logged-in user dekh sake, uski class mein
    ///     : System.Web.UI.Page   ki jagah   : SecurePage   likho.
    /// Bas itna hi.
    /// </summary>
    public class SecurePage : Page
    {
        protected override void OnPreInit(EventArgs e)
        {
            base.OnPreInit(e);

            // 1) Login nahi hai => Login page par bhejo (wapas isi page par aane ke liye ReturnUrl ke saath)
            if (!Request.IsAuthenticated)
            {
                Response.Redirect(
                    FormsAuthentication.LoginUrl + "?ReturnUrl=" + Server.UrlEncode(Request.RawUrl),
                    true);
            }

            // 2) Login cookie hai lekin Session khatam ho gaya (timeout / browser dobara khula)
            //    => DB se user dobara Session mein daal do
            if (Session["UserID"] == null)
            {
                if (!LoadUserIntoSession(User.Identity.Name))
                {
                    FormsAuthentication.SignOut();
                    Response.Redirect(FormsAuthentication.LoginUrl, true);
                }
            }

            // 3) Logout ke baad Back button se purana page cache se na khule
            Response.Cache.SetCacheability(HttpCacheability.NoCache);
            Response.Cache.SetNoStore();
            Response.Cache.SetExpires(DateTime.UtcNow.AddMinutes(-1));
        }

        private bool LoadUserIntoSession(string email)
        {
            string connectionString =
                ConfigurationManager.ConnectionStrings["SaffronDB"].ConnectionString;

            try
            {
                using (SqlConnection con = new SqlConnection(connectionString))
                using (SqlCommand cmd = new SqlCommand(
                    "SELECT UserID, FullName FROM Users WHERE Email = @Email", con))
                {
                    cmd.Parameters.Add("@Email", SqlDbType.VarChar, 150).Value = email;

                    con.Open();

                    using (SqlDataReader reader = cmd.ExecuteReader())
                    {
                        if (reader.Read())
                        {
                            Session["UserID"] = reader.GetInt32(0);
                            Session["FullName"] = reader.GetString(1);
                            return true;
                        }
                    }
                }
            }
            catch (SqlException ex)
            {
                System.Diagnostics.Debug.WriteLine(ex.ToString());
            }

            return false;
        }

        // Har member in properties se current user ka data le sakta hai
        protected int CurrentUserId
        {
            get { return (int)Session["UserID"]; }
        }

        protected string CurrentUserName
        {
            get { return (string)Session["FullName"]; }
        }

        protected string CurrentUserEmail
        {
            get { return User.Identity.Name; }
        }
    }
}