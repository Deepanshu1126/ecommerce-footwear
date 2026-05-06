<%@ Page Title="Register" Language="C#" MasterPageFile="~/MasterPage.master" AutoEventWireup="true" CodeFile="register.aspx.cs" Inherits="_register" UnobtrusiveValidationMode="None" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
    <style>
              .registration-form {
            background: #fff;
            padding: 50px;
            border-radius: 8px;
            box-shadow: 0 0 15px rgba(0,0,0,0.1);
        }

        .registration-form h2 {
            margin-bottom: 20px;
        }

        .form-group {
            margin-bottom: 15px;
        }

        .btn {
            min-width: 120px;
        }

        #lblOtpStatus {
            font-weight: 500;
        }
        .input-group-text {
    background: transparent;
    border-left: none;
}

.input-group .form-control {
    border-right: none;
}

.password-toggle i {
    font-size: 16px;
    color: #666;
}
        .input-group-text {
            padding:.880rem .95rem;
        }

    </style>

</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
           <div class="breadcrumb-section bgc-offset mb-full">
            <div class="container">
                <div class="row">
                    <div class="col-12 col-sm-12 col-md-12">
                        <nav class="breadcrumb">
                            <a class="breadcrumb-item" href="index.aspx">Home</a>
                            <span class="breadcrumb-item active">Register</span>
                        </nav>
                    </div>
                </div> <!-- end of row -->
            </div> <!-- end of container -->
        </div>
            <div id="content" class="main-content-wrapper">
            
            <!-- Start of Login Wrapper -->
            <div class="login-wrapper">
                <div class="container">
                    <div class="row">
                        <div class="col-12 col-sm-12 col-md-12 col-lg-12">
                            <div id="primary" class="site-main">
                                <div class="user-login">
                                    <div class="row">
                                        <div class="col-12 col-sm-12 col-md-12">
                                            <div class="section-title">
                                                <h2>Create an Account</h2>
                                            </div>
                                        </div>
                                    </div> <!-- end of row -->


<div class="row">
    <div class="col-12 col-sm-12 col-md-12 col-lg-12 col-xl-8 offset-xl-2">
        <div class="registration-form">
            <h2>Register Account</h2>
            <p>Already have an account? <a href="Login.aspx">Log in instead!</a></p>

            <!-- First Name -->
            <div class="form-group row">
                <label class="col-12 col-sm-12 col-md-4 col-form-label">First Name</label>
                <div class="col-12 col-sm-12 col-md-8">
                    <asp:TextBox ID="txtFirstName" runat="server" CssClass="form-control"></asp:TextBox>
                </div>
            </div>

            <!-- Last Name -->
            <div class="form-group row">
                <label class="col-12 col-sm-12 col-md-4 col-form-label">Last Name</label>
                <div class="col-12 col-sm-12 col-md-8">
                    <asp:TextBox ID="txtLastName" runat="server" CssClass="form-control"></asp:TextBox>
                </div>
            </div>

            <!-- Email -->
            <div class="form-group row">
                <label class="col-12 col-sm-12 col-md-4 col-form-label">Email Address</label>
                <div class="col-8 col-sm-8 col-md-6">
                    <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control"></asp:TextBox>
                </div>
                <div class="col-4 col-sm-4 col-md-2">
                    <!-- Send OTP Button -->
                    <asp:Button ID="btnSendOTP" runat="server" Text="Send OTP" CssClass="btn btn-secondary"
                        OnClick="btnSendOTP_Click" />
                </div>
            </div>
 

            <!-- OTP -->
<div class="form-group row">
    <label class="col-12 col-sm-12 col-md-4 col-form-label">OTP (Check your email)</label>
    
    <!-- OTP Input -->
    <div class="col-8 col-sm-8 col-md-6">
        <asp:TextBox ID="txtOTP" runat="server" CssClass="form-control"></asp:TextBox>
    </div>

    <!-- Send OTP Button -->
    <div class="col-4 col-sm-4 col-md-2">
        <asp:Button ID="Button1" runat="server" Text="verify OTP" CssClass="btn btn-secondary"
            OnClick="Button1_Click" />
    </div>
</div>

<!-- Make sure you include Font Awesome -->

<!-- Password -->
<div class="form-group row">
    <label class="col-12 col-sm-12 col-md-4 col-form-label">Password</label>
    <div class="col-12 col-sm-12 col-md-8">
        <div class="input-group">
            <asp:TextBox ID="txtPassword" runat="server" TextMode="Password" 
                         CssClass="form-control" ClientIDMode="Static"></asp:TextBox>
            <div class="input-group-append">
                <span class="input-group-text password-toggle" onclick="togglePassword('txtPassword')" style="cursor:pointer;">
                    <i class="fa fa-eye"></i>
                </span>
            </div>
        </div>
    </div>
</div>

<!-- Confirm Password -->
<div class="form-group row">
    <label class="col-12 col-sm-12 col-md-4 col-form-label">Confirm Password</label>
    <div class="col-12 col-sm-12 col-md-8">
        <div class="input-group">
            <asp:TextBox ID="txtConfirmPassword" runat="server" TextMode="Password" 
                         CssClass="form-control" ClientIDMode="Static"></asp:TextBox>
            <div class="input-group-append">
                <span class="input-group-text password-toggle" onclick="togglePassword('txtConfirmPassword')" style="cursor:pointer;">
                    <i class="fa fa-eye"></i>
                </span>
            </div>
        </div>
    </div>
</div>

<script>
    function togglePassword(textboxId) {
        var input = document.getElementById(textboxId);
        var icon = input.nextElementSibling.querySelector('i'); // get the <i> icon inside span

        if (input.type === "password") {
            input.type = "text";
            icon.classList.remove('fa-eye');
            icon.classList.add('fa-eye-slash'); // change icon
        } else {
            input.type = "password";
            icon.classList.remove('fa-eye-slash');
            icon.classList.add('fa-eye'); // change back
        }
    }
</script>


            <!-- Birthdate -->
            <div class="form-group row">
                <label class="col-12 col-sm-12 col-md-4 col-form-label">Birthdate (Optional)</label>
                <div class="col-12 col-sm-12 col-md-8">
                    <asp:TextBox ID="txtBirthdate" runat="server" TextMode="Date" CssClass="form-control"></asp:TextBox>
                </div>
            </div>

                        <!-- OTP Status -->
            <div class="form-group row">
                <div class="col-12">
                    <asp:Label ID="lblOtpStatus" runat="server" CssClass="text-danger"></asp:Label>
                </div>

            </div>

            <!-- Register Button -->
            <div class="form-group row justify-content-end">
                <div class="col-12 col-sm-12 col-md-8 offset-md-4">
                    <asp:Button ID="btnRegister" runat="server" Text="Register"
                        OnClick="btnRegister_Click" />
                </div>
            </div>
        </div>
    </div>
</div>



                                </div> <!-- end of user-login -->
                            </div> <!-- end of #primary -->
                        </div>
                    </div> <!-- end of row -->
                </div> <!-- end of container -->
            </div>
            <!-- End of Login Wrapper -->
        </div>

    <script type="text/javascript">
        function startOTPTimer(seconds) {
            var btn = document.getElementById('<%= btnSendOTP.ClientID %>');
        var originalText = btn.value;
        var remaining = seconds;

        btn.disabled = true;
        btn.value = "Wait " + remaining + "s";

        var interval = setInterval(function () {
            remaining--;
            btn.value = "Wait " + remaining + "s";

            if (remaining <= 0) {
                clearInterval(interval);
                btn.disabled = false;
                btn.value = originalText;
            }
        }, 1000);
    }
</script>

</asp:Content>

