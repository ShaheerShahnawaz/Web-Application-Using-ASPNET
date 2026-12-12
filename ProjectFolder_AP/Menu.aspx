
<%@ Page Title="Menu" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="Menu.aspx.cs" Inherits="ProjectFolder_AP.Menu" MaintainScrollPositionOnPostBack="true"%>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        .menu-title { text-align: center; margin-bottom: 25px; }
        .menu-title .small-title { color: #D69B32; font-weight: bold; letter-spacing: 2px; font-size: 13px; }
        .menu-title h2 { font-family: Georgia, serif; color: #3B2418; font-size: 34px; margin: 5px 0; }
        .menu-title p { color: #756E66; }

        .message {
            text-align: center;
            color: #3B2418;
            background: #F9EBCF;
            border: 1px solid #E8DFD2;
            border-radius: 6px;
            padding: 8px;
            margin-bottom: 15px;
            display: block;
        }

        .message:empty { display: none; }

        .menu-items {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(220px, 1fr));
            gap: 20px;
        }

        .food-card {
            background: #fff;
            border: 1px solid #E8DFD2;
            border-radius: 12px;
            overflow: hidden;
            display: flex;
            flex-direction: column;
        }

        .food-card:hover {
            box-shadow: 0 6px 18px rgba(59,36,24,0.15);
        }

        .food-card img {
            width: 100%;
            height: 170px;
            object-fit: cover;
            display: block;
        }

        .food-body {
            padding: 14px;
            display: flex;
            flex-direction: column;
            flex: 1;
        }

        .food-category {
            background: #F9EBCF;
            color: #8A5B12;
            font-size: 11px;
            padding: 3px 10px;
            border-radius: 20px;
            align-self: flex-start;
        }

        .food-name {
            font-family: Georgia, serif;
            color: #3B2418;
            font-size: 18px;
            margin: 8px 0 4px;
        }

        .food-desc {
            color: #756E66;
            font-size: 13px;
            flex: 1;
        }

        .food-bottom {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-top: 12px;
        }

        .food-price {
            font-weight: bold;
            color: #3B2418;
        }

        .btn-add {
            background: #D69B32;
            color: #24160F;
            border: none;
            border-radius: 6px;
            padding: 8px 12px;
            font-weight: bold;
            cursor: pointer;
        }

        .btn-add:hover { background: #EBCB83; }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">

    <div class="menu-title">
        <p class="small-title">TASTE THE DIFFERENCE</p>
        <h2>Our Menu</h2>
        <p>Explore our delicious selection of freshly prepared meals.</p>
    </div>

    <asp:Label ID="lblMessage" runat="server" CssClass="message"></asp:Label>

    <div class="menu-items">

        <asp:Repeater ID="rptMenu" runat="server" OnItemCommand="rptMenu_ItemCommand">
            <ItemTemplate>

                <div class="food-card">

                    <asp:Image ID="imgFood" runat="server"
                        ImageUrl='<%# "~/Images/MenuImages/" + Eval("Image") %>'
                        AlternateText='<%# Eval("Name") %>' />

                    <div class="food-body">

                        <span class="food-category"><%# Eval("Category") %></span>

                        <div class="food-name"><%# Eval("Name") %></div>

                        <div class="food-desc"><%# Eval("Description") %></div>

                        <div class="food-bottom">

                            <span class="food-price">
                                <%# Eval("Price", "Rs. {0:N0}") %>
                            </span>

                            <asp:Button ID="btnAdd" runat="server"
                                Text="Add to Cart"
                                CssClass="btn-add"
                                CommandName="Add"
                                CommandArgument='<%# Eval("Id") %>'
                                CausesValidation="false" />

                        </div>

                    </div>
                </div>

            </ItemTemplate>
        </asp:Repeater>

    </div>

</asp:Content>
