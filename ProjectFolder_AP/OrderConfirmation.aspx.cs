
using System;
using System.Collections.Generic;

namespace ProjectFolder_AP
{
    public partial class OrderConfirmation : SecurePage
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                Session["Cart"] = new Dictionary<int, int>();
            }
        }
    }
}
