
using System;
using System.Collections.Generic;
using System.Web.UI.WebControls;

namespace ProjectFolder_AP
{
    public partial class Menu : SecurePage
    {
        public class FoodItem
        {
            public int Id { get; set; }
            public string Name { get; set; }
            public string Category { get; set; }
            public string Description { get; set; }
            public int Price { get; set; }
            public string Image { get; set; }
        }

        // Existing menu items
        public static List<FoodItem> GetMenuItems()
        {
            List<FoodItem> list = new List<FoodItem>();

            list.Add(new FoodItem { Id = 1, Name = "Chicken Burger", Category = "Burgers", Description = "Juicy grilled chicken with fresh vegetables and special sauce.", Price = 550, Image = "chickenburger.jpg" });
            list.Add(new FoodItem { Id = 2, Name = "Beef Burger", Category = "Burgers", Description = "Delicious beef patty with cheese, lettuce and signature sauce.", Price = 650, Image = "beefburger.jpg" });
            list.Add(new FoodItem { Id = 3, Name = "Zinger Burger", Category = "Burgers", Description = "Crispy fried chicken fillet with fresh vegetables and mayo.", Price = 600, Image = "zingerburger.jpg" });
            list.Add(new FoodItem { Id = 4, Name = "Special Pizza", Category = "Pizza", Description = "Cheesy pizza topped with fresh vegetables and special spices.", Price = 1200, Image = "specialpizza.jpg" });
            list.Add(new FoodItem { Id = 5, Name = "Chicken Tikka Pizza", Category = "Pizza", Description = "Chicken tikka with mozzarella cheese and delicious sauce.", Price = 1350, Image = "tikkapizza.jpg" });
            list.Add(new FoodItem { Id = 6, Name = "Fajita Pizza", Category = "Pizza", Description = "Chicken fajita pizza with onions, peppers and melted cheese.", Price = 1400, Image = "fajitapizza.jpg" });
            list.Add(new FoodItem { Id = 7, Name = "Crispy Fries", Category = "Sides", Description = "Golden crispy potato fries served with special dip.", Price = 350, Image = "crispyfries.jpg" });
            list.Add(new FoodItem { Id = 8, Name = "Loaded Fries", Category = "Sides", Description = "Crispy fries topped with cheese and delicious sauces.", Price = 500, Image = "loadedfries.jpg" });
            list.Add(new FoodItem { Id = 9, Name = "Chicken Nuggets", Category = "Sides", Description = "Crispy golden chicken nuggets served with dipping sauce.", Price = 450, Image = "nuggets.jpg" });
            list.Add(new FoodItem { Id = 10, Name = "Chicken Wings", Category = "Fast Food", Description = "Crispy chicken wings served with delicious dipping sauce.", Price = 650, Image = "wings.jpg" });
            list.Add(new FoodItem { Id = 11, Name = "Beef Burger Special", Category = "Burgers", Description = "A delicious beef burger prepared with fresh ingredients.", Price = 700, Image = "beefburgerspecial.jpg" });
            list.Add(new FoodItem { Id = 12, Name = "Onion Rings", Category = "Sides", Description = "Golden crispy onion rings served with special dipping sauce.", Price = 350, Image = "onionrings.jpg" });

            return list;
        }

        // Existing session-based cart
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
                rptMenu.DataSource = GetMenuItems();
                rptMenu.DataBind();
            }
        }

        // Add item to cart
        protected void rptMenu_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            if (e.CommandName == "Add")
            {
                int id = int.Parse(e.CommandArgument.ToString());

                Dictionary<int, int> cart = GetCart();

                if (cart.ContainsKey(id))
                {
                    cart[id] = cart[id] + 1;
                }
                else
                {
                    cart[id] = 1;
                }

                foreach (FoodItem item in GetMenuItems())
                {
                    if (item.Id == id)
                    {
                        lblMessage.Text = item.Name + " added to your cart.";
                        break;
                    }
                }
            }
        }
    }
}
