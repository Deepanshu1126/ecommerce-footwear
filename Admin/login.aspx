<%@ Page Language="C#" AutoEventWireup="true" CodeFile="login.aspx.cs" Inherits="Admin_login" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head id="Head1" runat="server">
    <title>Admin Login</title>
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css" rel="stylesheet" />
    <style>
        :root {
            --primary: teal;
            --gray: #747474;
            --light-gray: #c0c0c0;
            --white: #ffffff;
            --black: #000000;
            --shadow: rgba(0, 0, 0, 0.25) 0px 5px 15px;
        }

        body {
            margin: 0;
            padding: 0;
            font-family: "Segoe UI", sans-serif;
            background-color: #f3f6f7;
        }

        .form-container {
            width: 380px;
            background-color: var(--white);
            box-shadow: var(--shadow);
            border-radius: 10px;
            padding: 30px 35px;
            text-align: center;
            margin: 80px auto;
        }

        .title {
            text-align: center;
            margin: 0 0 10px 0;
            font-size: 28px;
            font-weight: 800;
            color: var(--primary);
        }

        .brand-tagline {
            font-size: 13px;
            color: var(--gray);
            margin-bottom: 25px;
        }

        .form {
            display: flex;
            flex-direction: column;
            gap: 18px;
            width: 100%;
        }

        .input-with-icon {
            position: relative;
            width: 100%;
        }

        .input-with-icon i:first-child {
            position: absolute;
            left: 16px;
            top: 50%;
            transform: translateY(-50%);
            color: #7b7b7b;
            font-size: 15px;
        }

        .input-with-icon input {
            border-radius: 8px;
            border: 2px solid var(--primary);
            padding: 12px 45px 12px 45px;
            width: 100%;
            font-size: 16px;
            background-color: #f8f9fa;
            height: 48px;
            box-sizing: border-box;
            outline: none;
        }

        .input-with-icon input:focus {
            border-color: #008080;
            background-color: #fff;
        }

        .toggle-password {
            position: absolute;
            right: 15px;
            top: 50%;
            transform: translateY(-50%);
            cursor: pointer;
            color: #7b7b7b;
            font-size: 15px;
        }

        .form-btn {
            border-radius: 25px;
            background: var(--primary);
            color: var(--white);
            font-weight: 600;
            padding: 12px;
            cursor: pointer;
            border: none;
            font-size: 16px;
            transition: 0.3s;
        }

        .form-btn:hover {
            background: #007575;
        }

        @media (max-width: 480px) {
            .form-container {
                width: 90%;
                padding: 25px;
            }
        }
    </style>
</head>

<body>
    <form id="form1" runat="server">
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
    </form>
</body>
</html>
