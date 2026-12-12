 <%@ Page Title="Login" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="Login.aspx.cs" Inherits="ProjectFolder_AP.Login" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">

    <style>

        .login-container {
            max-width: 430px;
            margin: 20px auto;
            padding: 30px;
            background-color: #FFFFFF;
            border: 1px solid #E8DFD2;
            border-radius: 10px;
            box-shadow: 0 4px 15px rgba(36, 22, 15, 0.08);
        }

        .login-container h2 {
            text-align: center;
            color: #3B2418;
            margin-bottom: 8px;
            font-family: Georgia, serif;
        }

        .login-subtitle {
            text-align: center;
            color: #756E66;
            font-size: 13px;
            margin-bottom: 25px;
        }

        .login-group {
            margin-bottom: 17px;
        }

        .login-group label {
            display: block;
            color: #3B2418;
            font-weight: bold;
            font-size: 14px;
            margin-bottom: 7px;
        }

        .login-input {
            width: 100%;
            padding: 11px;
            border: 1px solid #E8DFD2;
            border-radius: 5px;
            font-size: 14px;
            outline: none;
        }

        .login-input:focus {
            border-color: #D69B32;
        }

        .login-remember {
            font-size: 13px;
            color: #3B2418;
        }

        .login-remember label {
            display: inline;
            font-weight: normal;
            margin-left: 4px;
        }

        .login-validation {
            color: red;
            font-size: 12px;
        }

        .login-button {
            width: 100%;
            padding: 12px;
            margin-top: 8px;
            background-color: #D69B32;
            color: #24160F;
            border: none;
            border-radius: 5px;
            font-size: 15px;
            font-weight: bold;
            cursor: pointer;
        }

        .login-button:hover {
            background-color: #EBCB83;
        }

        .login-message {
            display: block;
            text-align: center;
            margin-top: 15px;
            font-weight: bold;
        }

        .login-footer {
            text-align: center;
            margin-top: 18px;
            font-size: 13px;
            color: #756E66;
        }

        .login-footer a {
            color: #3B2418;
            font-weight: bold;
        }

        @media (max-width: 480px) {
            .login-container {
                padding: 20px;
                margin: 10px auto;
            }
        }

    </style>

</asp:Content>


<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">

    <div class="login-container">

        <h2>Log In</h2>

        <p class="login-subtitle">
            Welcome back to Saffron &amp; Spoon
        </p>

        <!-- Email -->

        <div class="login-group">

            <label for="<%= txtEmail.ClientID %>">Email Address</label>

            <asp:TextBox ID="txtEmail" runat="server"
                TextMode="Email"
                MaxLength="150"
                CssClass="login-input"
                placeholder="Enter your email">
            </asp:TextBox>

            <asp:RequiredFieldValidator ID="rfvEmail" runat="server"
                ControlToValidate="txtEmail"
                ErrorMessage="Please enter your email."
                CssClass="login-validation"
                Display="Dynamic"
                SetFocusOnError="true" />

            <asp:RegularExpressionValidator ID="revEmail" runat="server"
                ControlToValidate="txtEmail"
                ValidationExpression="\S+@\S+\.\S+"
                ErrorMessage="Please enter a valid email address."
                CssClass="login-validation"
                Display="Dynamic"
                SetFocusOnError="true" />

        </div>


        <!-- Password -->

        <div class="login-group">

            <label for="<%= txtPassword.ClientID %>">Password</label>

            <asp:TextBox ID="txtPassword" runat="server"
                TextMode="Password"
                MaxLength="100"
                CssClass="login-input"
                placeholder="Enter your password">
            </asp:TextBox>

            <asp:RequiredFieldValidator ID="rfvPassword" runat="server"
                ControlToValidate="txtPassword"
                ErrorMessage="Please enter your password."
                CssClass="login-validation"
                Display="Dynamic"
                SetFocusOnError="true" />

        </div>


        <!-- Remember me -->

        <div class="login-group login-remember">

            <asp:CheckBox ID="chkRemember" runat="server" Text="Remember me" />

        </div>


        <!-- Login Button -->

        <asp:Button ID="btnLogin" runat="server"
            Text="Log In"
            CssClass="login-button"
            OnClick="btnLogin_Click"
            CausesValidation="true" />


        <!-- Message -->

        <asp:Label ID="lblMessage" runat="server"
            CssClass="login-message">
        </asp:Label>

        <p class="login-footer">
            New here? <a href="<%= ResolveUrl("~/Signup.aspx") %>">Create an account</a>
        </p>

    </div>

</asp:Content>
