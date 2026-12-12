<%@ Page Title="Dashboard" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="Dashboard.aspx.cs" Inherits="ProjectFolder_AP.Dashboard" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        /* Welcome banner */
        .hero { background: linear-gradient(135deg, #3B2418, #5A3724); color: #FAF7F0; border-radius: 14px;
                padding: 40px 30px; margin-bottom: 30px; }
        .hero .small-title { color: #EBCB83; font-weight: bold; letter-spacing: 2px; font-size: 13px; }
        .hero h2 { font-family: Georgia, serif; color: #FAF7F0; font-size: 34px; margin: 8px 0; }
        .hero p { color: #E8DFD2; margin-bottom: 18px; max-width: 520px; }
        .btn-gold { display: inline-block; background: #D69B32; color: #24160F; text-decoration: none;
                    font-weight: bold; padding: 10px 22px; border-radius: 7px; }
        .btn-gold:hover { background: #EBCB83; }

        /* Quick boxes */
        .quick-row { display: flex; gap: 20px; flex-wrap: wrap; margin-bottom: 35px; }
        .quick-box { flex: 1; min-width: 200px; background: #fff; border: 1px solid #E8DFD2; border-radius: 12px;
                     padding: 20px; text-align: center; }
        .quick-box .number { font-size: 30px; font-weight: bold; color: #D69B32; }
        .quick-box .label { color: #756E66; font-size: 14px; }
        .quick-box a { color: #3B2418; font-weight: bold; text-decoration: none; font-size: 14px; }

        /* Section headings */
        .section-title { text-align: center; margin-bottom: 20px; }
        .section-title .small-title { color: #D69B32; font-weight: bold; letter-spacing: 2px; font-size: 13px; }
        .section-title h3 { font-family: Georgia, serif; color: #3B2418; font-size: 26px; margin-top: 4px; }

        /* Popular dishes */
        .dish-row { display: flex; gap: 20px; flex-wrap: wrap; margin-bottom: 35px; }
        .dish-card { flex: 1; min-width: 230px; background: #fff; border: 1px solid #E8DFD2; border-radius: 12px; overflow: hidden; }
        .dish-card:hover { box-shadow: 0 6px 18px rgba(59,36,24,0.15); }
        .dish-card img { width: 100%; height: 190px; object-fit: cover; display: block; }
        .dish-info { padding: 15px; }
        .dish-info h4 { font-family: Georgia, serif; color: #3B2418; margin-bottom: 5px; }
        .dish-info p { color: #756E66; font-size: 13px; margin-bottom: 12px; }

        /* Reviews */
        .review-row { display: flex; gap: 20px; flex-wrap: wrap; }
        .review-card { flex: 1; min-width: 230px; background: #fff; border: 1px solid #E8DFD2; border-radius: 12px; padding: 18px; }
        .review-card h5 { color: #3B2418; margin-bottom: 4px; }
        .stars { color: #D69B32; margin-bottom: 6px; }
        .review-card p { color: #756E66; font-size: 14px; }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">

    <!-- Welcome banner -->
    <div class="hero">
        <p class="small-title">DASHBOARD</p>
        <h2><asp:Label ID="lblWelcome" runat="server"></asp:Label></h2>
        <p>Discover delicious meals prepared with care and served with love. Your next favourite meal is just a click away.</p>
        <a href="Menu.aspx" class="btn-gold">Explore Our Menu</a>
    </div>

    <!-- Quick boxes -->
    <div class="quick-row">
        <div class="quick-box">
            <div class="number">12</div>
            <div class="label">Items on our menu</div>
            <a href="Menu.aspx">View Menu</a>
        </div>
        <div class="quick-box">
            <div class="number"><asp:Label ID="lblCartCount" runat="server" Text="0"></asp:Label></div>
            <div class="label">Items in your cart</div>
            <a href="Menu.aspx">Go to Menu</a>
        </div>
        <div class="quick-box">
            <div class="number">Rs. 150</div>
            <div class="label">Delivery fee on every order</div>
        </div>
    </div>

    <!-- Popular dishes -->
    <div class="section-title">
        <p class="small-title">OUR SPECIALTIES</p>
        <h3>Popular Dishes</h3>
    </div>

    <div class="dish-row">
        <div class="dish-card">
            <asp:Image ID="imgDish1" runat="server" ImageUrl="~/Images/MenuImages/chickenburger.jpg" AlternateText="Chicken Burger" />
            <div class="dish-info">
                <h4>Chicken Burger</h4>
                <p>Juicy grilled chicken with fresh vegetables and sauce.</p>
                <a href="Menu.aspx" class="btn-gold">View Menu</a>
            </div>
        </div>
        <div class="dish-card">
            <asp:Image ID="imgDish2" runat="server" ImageUrl="~/Images/MenuImages/specialpizza.jpg" AlternateText="Special Pizza" />
            <div class="dish-info">
                <h4>Special Pizza</h4>
                <p>Delicious pizza topped with cheese and fresh ingredients.</p>
                <a href="Menu.aspx" class="btn-gold">View Menu</a>
            </div>
        </div>
        <div class="dish-card">
            <asp:Image ID="imgDish3" runat="server" ImageUrl="~/Images/MenuImages/crispyfries.jpg" AlternateText="Crispy Fries" />
            <div class="dish-info">
                <h4>Crispy Fries</h4>
                <p>Golden, crispy fries served with our special dip.</p>
                <a href="Menu.aspx" class="btn-gold">View Menu</a>
            </div>
        </div>
    </div>

    <!-- Customer reviews -->
    <div class="section-title">
        <p class="small-title">CUSTOMER FEEDBACK</p>
        <h3>What Our Customers Say</h3>
    </div>

    <div class="review-row">
        <div class="review-card">
            <h5>Ali Khan</h5>
            <p class="stars">&#9733;&#9733;&#9733;&#9733;&#9733;</p>
            <p>Excellent food and amazing taste. I really enjoyed my meal!</p>
        </div>
        <div class="review-card">
            <h5>Ayesha Ahmed</h5>
            <p class="stars">&#9733;&#9733;&#9733;&#9733;&#9733;</p>
            <p>Beautiful presentation and delicious food. Highly recommended!</p>
        </div>
        <div class="review-card">
            <h5>Usman Ali</h5>
            <p class="stars">&#9733;&#9733;&#9733;&#9733;&#9733;</p>
            <p>The burgers were fresh and tasty. Great experience!</p>
        </div>
    </div>

</asp:Content>
