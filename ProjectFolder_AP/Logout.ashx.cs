using System;
using System.Web;
using System.Web.Security;
using System.Web.SessionState;

namespace ProjectFolder_AP
{
    public class Logout : IHttpHandler, IRequiresSessionState
    {
        public void ProcessRequest(HttpContext context)
        {
            // 1) Login cookie (SaffronAuth) hatao
            FormsAuthentication.SignOut();

            // 2) Session saaf karo
            if (context.Session != null)
            {
                context.Session.Clear();
                context.Session.Abandon();
            }

            // 3) Auth cookie browser se expire kar do
            HttpCookie authCookie = new HttpCookie(FormsAuthentication.FormsCookieName, string.Empty);
            authCookie.Expires = DateTime.Now.AddDays(-1);
            authCookie.Path = "/";
            context.Response.Cookies.Add(authCookie);

            // 4) Session cookie bhi expire kar do
            HttpCookie sessionCookie = new HttpCookie("ASP.NET_SessionId", string.Empty);
            sessionCookie.Expires = DateTime.Now.AddDays(-1);
            sessionCookie.Path = "/";
            context.Response.Cookies.Add(sessionCookie);

            // 5) Login page par bhej do
            context.Response.Redirect("~/Login.aspx", false);
            context.ApplicationInstance.CompleteRequest();
        }

        public bool IsReusable
        {
            get { return false; }
        }
    }
}