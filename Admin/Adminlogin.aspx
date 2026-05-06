<%@ Page Title="" Language="C#" MasterPageFile="~/Admin/Adminmaster.master" AutoEventWireup="true" CodeFile="Adminlogin.aspx.cs" Inherits="Admin_Adminlogin" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
    <style>
        :root {
            --primary: teal;
            --gray: #747474;
            --light-gray: #c0c0c0;
            --white: #ffffff;
            --black: #000000;
            --shadow: rgba(0, 0, 0, 0.35) 0px 5px 15px;
        }

        .form-container {
            width: 380px;
            background-color: var(--white);
            box-shadow: var(--shadow);
            border-radius: 10px;
            padding: 20px 30px;
            text-align: center;
            margin: 50px auto;
        }
        .title {
            text-align: center;
            margin: 10px 0 30px 0;
            font-size: 28px;
            font-weight: 800;
            color: var(--primary);
        }
        .form { display: flex; flex-direction: column; gap: 18px; margin-bottom: 15px; width: 100%; }
        .input-with-icon { position: relative; margin-bottom: 20px; width: 100%; }

        .input-with-icon i:first-child {
            position: absolute;
            left: 16px;
            top: 50%;
            transform: translateY(-50%);
            color: #7b7b7b;
        }

        .input-with-icon input {
            border-radius: 8px;
            border: 2px solid var(--primary);
            padding: 14px 40px 14px 48px;
            width: 100%;
            font-size: 16px;
            background-color: #f8f9fa;
            height: 50px;
        }

        .input-with-icon .toggle-password {
            position: absolute;
            right: 12px;
            top: 50%;
            transform: translateY(-50%);
            cursor: pointer;
            color: #747474;
        }

        .form-btn {
            border-radius: 20px;
            background: var(--primary);
            color: var(--white);
            font-weight: 600;
            padding: 10px;
            cursor: pointer;
            border: none;
        }

        .brand-tagline { font-size: 12px; color: var(--gray); }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <div class="form-container">
        <h1 class="title">Admin Login</h1>
        <p class="brand-tagline">Enter your admin credentials to access the dashboard</p>

        <div class="form">
            <div class="input-with-icon">
                <i class="fas fa-user-shield"></i>
                <asp:TextBox ID="txtEmail" runat="server" placeholder="Admin Email"></asp:TextBox>
            </div>

            <div class="input-with-icon">
                <i class="fas fa-lock"></i>
                <asp:TextBox ID="txtPassword" runat="server" TextMode="Password" placeholder="Password" CssClass="password-field"></asp:TextBox>
                <i class="fas fa-eye toggle-password" onclick="togglePassword(this)"></i>
            </div>

            <asp:Button ID="btnLogin" runat="server" Text="Login" CssClass="form-btn" OnClick="btnLogin_Click" />
        </div>
    </div>

    <script>
        function togglePassword(icon) {
            const input = icon.previousElementSibling;
            if (input.type === "password") {
                input.type = "text";
                icon.classList.remove("fa-eye");
                icon.classList.add("fa-eye-slash");
            } else {
                input.type = "password";
                icon.classList.remove("fa-eye-slash");
                icon.classList.add("fa-eye");
            }
        }
    </script>
</asp:Content>
