
<%@ Page Title="Shopping Cart" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="Cart.aspx.cs" Inherits="ProjectFolder_AP.Cart" MaintainScrollPositionOnPostBack="true" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">

    <style>
        .cart-title {
            text-align: center;
            margin-bottom: 25px;
        }

        .cart-title h2 {
            font-family: Georgia, serif;
            color: #3B2418;
            font-size: 34px;
        }

        .cart-box {
            max-width: 850px;
            margin: auto;
            background: white;
            border: 1px solid #E8DFD2;
            border-radius: 12px;
            padding: 25px;
        }

        .cart-row {
            display: flex;
            justify-content: space-between;
            align-items: center;
            gap: 10px;
            padding: 15px 0;
            border-bottom: 1px solid #F0E8DA;
            flex-wrap: wrap;
        }

        .cart-name {
            flex: 1;
            color: #3B2418;
            font-weight: bold;
        }

        .cart-qty {
            display: flex;
            align-items: center;
            gap: 8px;
        }

        .btn-small {
            background: #3B2418;
            color: white;
            border: none;
            border-radius: 4px;
            width: 28px;
            height: 28px;
            cursor: pointer;
        }

        .btn-remove {
            background: #DC3545;
            color: white;
            border: none;
            border-radius: 4px;
            padding: 6px 10px;
            cursor: pointer;
        }

        .bill-line {
            display: flex;
            justify-content: space-between;
            padding: 8px 0;
        }

        .bill-total {
            border-top: 2px solid #3B2418;
            margin-top: 8px;
            padding-top: 12px;
            font-size: 20px;
            font-weight: bold;
            color: #3B2418;
        }

        .cart-empty {
            text-align: center;
            color: #756E66;
            padding: 25px;
        }

        .btn-clear {
            background: white;
            color: #DC3545;
            border: 1px solid #DC3545;
            border-radius: 6px;
            padding: 10px 15px;
            cursor: pointer;
            margin-top: 15px;
        }

        .btn-checkout {
            background: #D69B32;
            color: #24160F;
            border: none;
            border-radius: 6px;
            padding: 12px 20px;
            font-weight: bold;
            cursor: pointer;
            margin-top: 15px;
        }

        .btn-checkout:hover {
            background: #EBCB83;
        }

        .cart-actions {
            display: flex;
            justify-content: space-between;
            gap: 10px;
            flex-wrap: wrap;
        }

        .btn-menu {
            display: inline-block;
            background: #D69B32;
            color: white;
            border: 1px solid #D69B32;
            border-radius: 6px;
            padding: 10px 20px;
            text-decoration: none;
            font-weight: bold;
            transition: 0.3s;
        }

        .btn-menu:hover {
            background: #3B2418;
            color: white;
            text-decoration: none;
        }
    </style>

</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">

    <div class="cart-title">
        <h2>Your Shopping Cart</h2>
        <p>Review your selected items before checkout.</p>
    </div>

    <div class="cart-box">

        <asp:Panel ID="pnlEmpty" runat="server" Visible="false">
            <div class="cart-empty">
                <h3>Your cart is empty!</h3>
                <p>Please visit our menu and add some delicious food.</p>
                <br />
                <a href="Menu.aspx" class="btn-menu">← Go to Menu</a>
            </div>
        </asp:Panel>

        <asp:Panel ID="pnlCart" runat="server" Visible="false">

            <asp:Repeater ID="rptCart" runat="server" OnItemCommand="rptCart_ItemCommand">

                <ItemTemplate>

                    <div class="cart-row">

                        <span class="cart-name">
                            <%# Eval("Name") %>
                        </span>

                        <span>Rs. <%# Eval("Price", "{0:N0}") %></span>

                        <span class="cart-qty">

                            <asp:Button ID="btnMinus" runat="server"
                                Text="-"
                                CssClass="btn-small"
                                CommandName="Minus"
                                CommandArgument='<%# Eval("Id") %>'
                                CausesValidation="false" />

                            <%# Eval("Quantity") %>

                            <asp:Button ID="btnPlus" runat="server"
                                Text="+"
                                CssClass="btn-small"
                                CommandName="Plus"
                                CommandArgument='<%# Eval("Id") %>'
                                CausesValidation="false" />

                        </span>

                        <span>
                            Rs. <%# Eval("LineTotal", "{0:N0}") %>
                        </span>

                        <asp:Button ID="btnRemove" runat="server"
                            Text="Remove"
                            CssClass="btn-remove"
                            CommandName="Remove"
                            CommandArgument='<%# Eval("Id") %>'
                            CausesValidation="false" />

                    </div>

                </ItemTemplate>

            </asp:Repeater>

            <br />

            <div class="bill-line">
                <span>Subtotal</span>
                <asp:Label ID="lblSubtotal" runat="server"></asp:Label>
            </div>

            <div class="bill-line">
                <span>Delivery Fee</span>
                <asp:Label ID="lblDelivery" runat="server"></asp:Label>
            </div>

            <div class="bill-line bill-total">
                <span>Grand Total</span>
                <asp:Label ID="lblTotal" runat="server"></asp:Label>
            </div>

            <div class="cart-actions">

                <asp:Button ID="btnClear" runat="server"
                    Text="Clear Cart"
                    CssClass="btn-clear"
                    OnClick="btnClear_Click"
                    CausesValidation="false" />

                <asp:Button ID="btnCheckout" runat="server"
                    Text="Checkout"
                    CssClass="btn-checkout"
                    OnClick="btnCheckout_Click"
                    CausesValidation="false" />

            </div>

        </asp:Panel>

    </div>

</asp:Content>
