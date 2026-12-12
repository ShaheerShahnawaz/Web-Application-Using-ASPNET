
<%@ Page Title="Order Confirmation" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="OrderConfirmation.aspx.cs" Inherits="ProjectFolder_AP.OrderConfirmation" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">

    <style>
        .confirmation {
            max-width: 650px;
            margin: 60px auto;
            padding: 45px 25px;
            text-align: center;
            background: white;
            border: 1px solid #E8DFD2;
            border-radius: 15px;
        }

        .confirmation h1 {
            color: #3B2418;
            font-family: Georgia, serif;
            margin: 20px 0;
        }

        .confirmation p {
            color: #756E66;
            font-size: 16px;
            margin-bottom: 25px;
        }

        .success-icon {
            font-size: 55px;
            color: #28A745;
        }

        .home-btn {
            display: inline-block;
            background: #D69B32;
            color: #24160F;
            padding: 12px 25px;
            border-radius: 6px;
            text-decoration: none;
            font-weight: bold;
        }
    </style>

</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">

    <div class="confirmation">

        <div class="success-icon">&#10004;</div>

        <h1>Order Confirmed!</h1>

        <p>
            Thank you for ordering from Saffron & Spoon.
            Your order is on its way!
        </p>

        <a href="Menu.aspx" class="home-btn">Order More Food</a>

    </div>

</asp:Content>
