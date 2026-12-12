
using System;
using System.Collections.Generic;
using System.Web.UI.WebControls;

namespace ProjectFolder_AP
{
    public partial class Cart : SecurePage
    {
        const int DeliveryFee = 150;

        public class CartRow
        {
            public int Id { get; set; }
            public string Name { get; set; }
            public int Price { get; set; }
            public int Quantity { get; set; }
            public int LineTotal { get; set; }
        }

        Dictionary<int, int> GetCart()
        {
            if (Session["Cart"] == null)
            {
                Session["Cart"] = new Dictionary<int, int>();
            }

            return (Dictionary<int, int>)Session["Cart"];
        }

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                ShowCart();
            }
        }

        void ShowCart()
        {
            Dictionary<int, int> cart = GetCart();

            List<CartRow> rows = new List<CartRow>();

            int subtotal = 0;

            foreach (Menu.FoodItem item in Menu.GetMenuItems())
            {
                if (cart.ContainsKey(item.Id))
                {
                    CartRow row = new CartRow();

                    row.Id = item.Id;
                    row.Name = item.Name;
                    row.Price = item.Price;
                    row.Quantity = cart[item.Id];
                    row.LineTotal = item.Price * cart[item.Id];

                    rows.Add(row);

                    subtotal = subtotal + row.LineTotal;
                }
            }

            if (rows.Count == 0)
            {
                pnlEmpty.Visible = true;
                pnlCart.Visible = false;
                return;
            }

            pnlEmpty.Visible = false;
            pnlCart.Visible = true;

            rptCart.DataSource = rows;
            rptCart.DataBind();

            lblSubtotal.Text = "Rs. " + subtotal.ToString("N0");
            lblDelivery.Text = "Rs. " + DeliveryFee.ToString("N0");
            lblTotal.Text = "Rs. " + (subtotal + DeliveryFee).ToString("N0");
        }

        protected void rptCart_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            int id = int.Parse(e.CommandArgument.ToString());

            Dictionary<int, int> cart = GetCart();

            if (cart.ContainsKey(id))
            {
                if (e.CommandName == "Plus")
                {
                    cart[id] = cart[id] + 1;
                }
                else if (e.CommandName == "Minus")
                {
                    if (cart[id] > 1)
                    {
                        cart[id] = cart[id] - 1;
                    }
                    else
                    {
                        cart.Remove(id);
                    }
                }
                else if (e.CommandName == "Remove")
                {
                    cart.Remove(id);
                }
            }

            ShowCart();
        }

        protected void btnClear_Click(object sender, EventArgs e)
        {
            GetCart().Clear();

            ShowCart();
        }

        protected void btnCheckout_Click(object sender, EventArgs e)
        {
            if (GetCart().Count > 0)
            {
                Response.Redirect("OrderConfirmation.aspx");
            }
        }
    }
}
