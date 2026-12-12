
<%@ Page Title="Signup" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="Signup.aspx.cs" Inherits="ProjectFolder_AP.Signup" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">

    <title>Signup - Saffron & Spoon</title>

    <style>

        .signup-container {
            max-width: 430px;
            margin: 20px auto;
            padding: 30px;
            background-color: #FFFFFF;
            border: 1px solid #E8DFD2;
            border-radius: 10px;
            box-shadow: 0 4px 15px rgba(36, 22, 15, 0.08);
        }

        .signup-container h2 {
            text-align: center;
            color: #3B2418;
            margin-bottom: 8px;
            font-family: Georgia, serif;
        }

        .signup-subtitle {
            text-align: center;
            color: #756E66;
            font-size: 13px;
            margin-bottom: 25px;
        }

        .form-group {
            margin-bottom: 17px;
        }

        .form-group label {
            display: block;
            color: #3B2418;
            font-weight: bold;
            font-size: 14px;
            margin-bottom: 7px;
        }

        .form-control {
            width: 100%;
            padding: 11px;
            border: 1px solid #E8DFD2;
            border-radius: 5px;
            font-size: 14px;
            outline: none;
        }

        .form-control:focus {
            border-color: #D69B32;
        }

        .validation {
            color: red;
            font-size: 12px;
        }

        .signup-button {
            width: 100%;
            padding: 12px;
            background-color: #D69B32;
            color: #24160F;
            border: none;
            border-radius: 5px;
            font-size: 15px;
            font-weight: bold;
            cursor: pointer;
        }

        .signup-button:hover {
            background-color: #EBCB83;
        }

        .message {
            display: block;
            text-align: center;
            margin-top: 15px;
            font-weight: bold;
        }

        @media (max-width: 480px) {
            .signup-container {
                padding: 20px;
                margin: 10px auto;
            }
        }

    </style>

</asp:Content>


<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">

    <div class="signup-container">

        <h2>Create Account</h2>

        <p class="signup-subtitle">
            Join Saffron & Spoon
        </p>

        <!-- Full Name -->

        <div class="form-group">

            <label>Full Name</label>

            <asp:TextBox ID="txtName" runat="server"
                CssClass="form-control"
                placeholder="Enter your full name">
            </asp:TextBox>

            <asp:RequiredFieldValidator ID="rfvName" runat="server"
                ControlToValidate="txtName"
                ErrorMessage="Please enter your name."
                CssClass="validation"
                Display="Dynamic" />

        </div>


        <!-- Email Address -->

        <div class="form-group">

            <label>Email Address</label>

            <asp:TextBox ID="txtEmail" runat="server"
                TextMode="Email"
                CssClass="form-control"
                placeholder="Enter your email">
            </asp:TextBox>

            <asp:RequiredFieldValidator ID="rfvEmail" runat="server"
                ControlToValidate="txtEmail"
                ErrorMessage="Please enter your email."
                CssClass="validation"
                Display="Dynamic" />

        </div>


        <!-- Country -->

        <div class="form-group">

            <label>Country</label>

            <asp:DropDownList ID="ddlCountry" runat="server"
                CssClass="form-control">

                <asp:ListItem Text="Select Country" Value="" />
                <asp:ListItem Text="Pakistan" Value="Pakistan" />
                <asp:ListItem Text="United States" Value="United States" />
                <asp:ListItem Text="India" Value="India" />
                <asp:ListItem Text="Australia" Value="Australia" />


            </asp:DropDownList>

            <asp:RequiredFieldValidator ID="rfvCountry" runat="server"
                ControlToValidate="ddlCountry"
                InitialValue=""
                ErrorMessage="Please select your country."
                CssClass="validation"
                Display="Dynamic" />

        </div>


        <!-- Password -->

        <div class="form-group">

            <label>Password</label>

            <asp:TextBox ID="txtPassword" runat="server"
                TextMode="Password"
                CssClass="form-control"
                placeholder="Enter your password">
            </asp:TextBox>

            <asp:RequiredFieldValidator ID="rfvPassword" runat="server"
                ControlToValidate="txtPassword"
                ErrorMessage="Please enter your password."
                CssClass="validation"
                Display="Dynamic" />

        </div>


        <!-- Confirm Password -->

        <div class="form-group">

            <label>Confirm Password</label>

            <asp:TextBox ID="txtConfirmPassword" runat="server"
                TextMode="Password"
                CssClass="form-control"
                placeholder="Confirm your password">
            </asp:TextBox>

            <asp:RequiredFieldValidator ID="rfvConfirmPassword" runat="server"
                ControlToValidate="txtConfirmPassword"
                ErrorMessage="Please confirm your password."
                CssClass="validation"
                Display="Dynamic" />

            <asp:CompareValidator ID="cvPassword" runat="server"
                ControlToValidate="txtConfirmPassword"
                ControlToCompare="txtPassword"
                ErrorMessage="Passwords do not match."
                CssClass="validation"
                Display="Dynamic" />

        </div>


        <!-- Signup Button -->

        <asp:Button ID="btnSignup" runat="server"
            Text="Create Account"
            CssClass="signup-button"
            OnClick="btnSignup_Click"
            CausesValidation="true" />


        <!-- Validation Message -->

        <asp:Label ID="lblMessage" runat="server"
            CssClass="message">
        </asp:Label>

    </div>

</asp:Content>
