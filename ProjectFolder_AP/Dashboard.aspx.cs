using System;
using System.Collections.Generic;

namespace ProjectFolder_AP
{
    // SecurePage => sirf logged-in user ye page dekh sakta hai.
    public partial class Dashboard : SecurePage
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            lblWelcome.Text = "Welcome, " + Server.HtmlEncode(Convert.ToString(Session["FullName"]));

            // Cart me kitne items hain (Menu page ne Session me rakhe the)
            int count = 0;
            if (Session["Cart"] != null)
            {
                Dictionary<int, int> cart = (Dictionary<int, int>)Session["Cart"];
                foreach (int qty in cart.Values)
                {
                    count = count + qty;
                }
            }
            lblCartCount.Text = count.ToString();
        }
    }
}
