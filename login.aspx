<%@ Page Title="Login" Language="C#" MasterPageFile="~/MasterPage.master" AutoEventWireup="true" CodeFile="login.aspx.cs" Inherits="_login" %>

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
        
        /* Left-side icons */
        .input-with-icon i:first-child {
            position: absolute;
            left: 16px;
            top: 50%;
            transform: translateY(-50%);
            color: #7b7b7b;
        }

        /* Input fields */
        .input-with-icon input, .input-with-icon .asp-textbox {
            border-radius: 8px; 
            border: 2px solid var(--primary);
            padding: 14px 40px 14px 48px; 
            width: 100%;
            font-size: 16px; 
            background-color: #f8f9fa; 
            height: 50px;
        }
        .input-with-icon input:focus { border-color: var(--primary); background-color: #fff; }

        /* Right-side eye toggle */
        .input-with-icon .toggle-password {
            position: absolute;
            right: 12px;
            top: 50%;
            transform: translateY(-50%);
            cursor: pointer;
            color: #747474;
        }

        .page-link { text-decoration: underline; text-align: end; color: var(--gray); cursor: pointer; font-size: 12px; }
        .form-btn { border-radius: 20px; background: var(--primary); color: var(--white); font-weight: 600; padding: 10px; cursor: pointer; border: none; }
        .sign-up-label { font-size: 10px; color: var(--gray); }
        .sign-up-link { margin-left: 1px; font-size: 11px; text-decoration: underline; color: var(--primary); cursor: pointer; font-weight: 800; }
        .brand-header { margin-bottom: 20px; }
        .brand-icon { font-size: 2.5rem; color: var(--primary); margin-bottom: 10px; }
        .brand-tagline { font-size: 12px; color: var(--gray); }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <div class="form-container mx-auto my-5">
        <div class="brand-header">
            <h1 class="title">Welcome Back</h1>
            <p class="brand-tagline">Please login to your account</p>
        </div>
        
        <!-- ✅ LOGIN FORM -->
        <div id="loginForm" class="form">
            <div class="input-with-icon">
                <i class="fas fa-envelope"></i>
                <asp:TextBox ID="txtemail" runat="server" placeholder="Email"></asp:TextBox>
            </div>
            
            <div class="input-with-icon">
                <i class="fas fa-lock"></i>
                <asp:TextBox ID="txtCurrentPassword" runat="server" TextMode="Password" placeholder="Password" CssClass="password-field"></asp:TextBox>
                <i class="fas fa-eye toggle-password" onclick="togglePassword(this)"></i>
            </div>           
            
            <p class="page-link" onclick="toggleForms()">Forgot Password?</p>
            
            <asp:Button ID="btnLogin" runat="server" Text="Login" CssClass="form-btn" OnClick="login_Click"/>
        </div>

        <!-- ✅ FORGOT PASSWORD FORM (hidden by default) -->
        <div id="forgotForm" class="form" style="display:none;">
            <div class="input-with-icon">
                <i class="fas fa-envelope"></i>
                <asp:TextBox ID="txtForgotEmail" runat="server" placeholder="Enter your registered email"></asp:TextBox>
            </div>
            
            <div class="input-with-icon">
                <i class="fas fa-key"></i>
                <asp:TextBox ID="txtNewPassword" runat="server" TextMode="Password" placeholder="New Password" CssClass="password-field"></asp:TextBox>
                <i class="fas fa-eye toggle-password" onclick="togglePassword(this)"></i>
            </div>

            <div class="input-with-icon">
                <i class="fas fa-check"></i>
                <asp:TextBox ID="txtConfirmNewPassword" runat="server" TextMode="Password" placeholder="Confirm New Password" CssClass="password-field"></asp:TextBox>
                <i class="fas fa-eye toggle-password" onclick="togglePassword(this)"></i>
            </div>

            <asp:Button ID="btnForgotPassword" runat="server" Text="Reset Password" CssClass="form-btn" OnClick="forgotPassword_Click"/>
            <p class="page-link" onclick="toggleForms()">Back to Login</p>
        </div>
        
        <p class="sign-up-label">
            Don't have an account? <a href="register.aspx" class="sign-up-link">Sign up</a>
        </p>
    </div>

    <script>
        // Toggle between Login & Forgot Password forms
        function toggleForms() {
            const loginForm = document.getElementById("loginForm");
            const forgotForm = document.getElementById("forgotForm");
            loginForm.style.display = loginForm.style.display === "none" ? "flex" : "none";
            forgotForm.style.display = forgotForm.style.display === "none" ? "flex" : "none";
        }

        // Show/Hide Password
        function togglePassword(icon) {
            const input = icon.previousElementSibling; // input just before the icon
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
