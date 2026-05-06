<%@ Page Title="About Banner" Language="C#" MasterPageFile="~/Admin/Adminmaster.master" AutoEventWireup="true" CodeFile="Aboutban.aspx.cs" Inherits="Admin_Aboutban" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css" />

    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }

        .form-container {
            background: #fff;
            border-radius: 12px;
            box-shadow: 0 8px 25px rgba(0, 0, 0, 0.15);
            width: 100%;
            max-width: 600px;
            margin: 40px auto;
            overflow: hidden;
            animation: fadeIn 0.4s ease-in-out;
        }

        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(15px); }
            to { opacity: 1; transform: translateY(0); }
        }

        .form-header {
            background: #0062cc;
            color: white;
            padding: 18px;
            text-align: center;
        }

        .form-header h2 {
            font-weight: 600;
            font-size: 22px;
        }

        .form-body {
            padding: 25px;
        }

        .form-group {
            margin-bottom: 20px;
        }

        .form-group label {
            display: flex;
            align-items: center;
            font-weight: 600;
            color: #333;
            margin-bottom: 8px;
        }

        .form-group label i {
            color: #0062cc;
            margin-right: 8px;
        }

        .form-control {
            width: 100%;
            padding: 12px 14px;
            border: 1px solid #ccc;
            border-radius: 8px;
            font-size: 15px;
            transition: all 0.3s ease;
        }

        .form-control:focus {
            border-color: #0062cc;
            box-shadow: 0 0 0 3px rgba(0, 98, 204, 0.2);
            outline: none;
        }

        input[type="file"] {
            border: 1px dashed #aaa;
            background: #f9f9f9;
            padding: 8px;
        }

        .file-preview {
            text-align: center;
            margin-top: 12px;
        }

        .file-preview img {
            max-width: 100%;
            max-height: 180px;
            border-radius: 6px;
            border: 1px solid #eee;
            object-fit: contain;
            padding: 5px;
            background: #fafafa;
        }

        .btn-submit {
            width: 100%;
            background: #0062cc;
            color: white;
            padding: 14px;
            border: none;
            border-radius: 8px;
            font-size: 16px;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s ease;
        }

        .btn-submit:hover {
            background: #0052b3;
            transform: translateY(-2px);
            box-shadow: 0 6px 12px rgba(0, 0, 0, 0.1);
        }

        .form-footer {
            background: #f8f9fa;
            text-align: center;
            padding: 12px;
            font-size: 14px;
            color: #777;
            border-top: 1px solid #eee;
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="form-container">
        <div class="form-header">
            <h2><i class="fas fa-info-circle"></i> About Section Banner</h2>
        </div>

        <div class="form-body">
            <!-- About Name -->
            <div class="form-group">
                <label><i class="fas fa-font"></i> About Name</label>
                <asp:TextBox ID="txtAboutName" runat="server" CssClass="form-control" placeholder="Enter about section name"></asp:TextBox>
            </div>

            <!-- About Logo -->
            <div class="form-group">
                <label><i class="fas fa-upload"></i> Upload About Logo</label>
                <asp:FileUpload ID="fuAboutImage" runat="server" CssClass="form-control" onchange="previewImage(this)" />
                <div class="file-preview">
                    <asp:Image ID="imgPreview" runat="server" CssClass="img-fluid" AlternateText="About preview" />
                </div>
            </div>

            <!-- Save Button -->
            <asp:Button ID="btnSubmit" runat="server" CssClass="btn-submit" Text="Save" OnClick="btnSubmit_Click" />

            <!-- Message Label -->
            <asp:Label ID="lblMessage" runat="server" ForeColor="Green" Style="display:block; margin-top:10px; text-align:center;"></asp:Label>
        </div>

        <div class="form-footer">
            © 2025 Admin Panel — <a href="Dashboard.aspx">Back to Dashboard</a>
        </div>
    </div>

    <script>
        function previewImage(fileInput) {
            const file = fileInput.files[0];
            const preview = document.getElementById("<%= imgPreview.ClientID %>");
            if (file) {
                const reader = new FileReader();
                reader.onload = function (e) {
                    preview.src = e.target.result;
                    preview.style.display = "block";
                };
                reader.readAsDataURL(file);
            } else {
                preview.src = "";
                preview.style.display = "none";
            }
        }
    </script>
</asp:Content>
