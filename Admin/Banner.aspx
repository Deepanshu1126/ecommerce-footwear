<%@ Page Title="" Language="C#" MasterPageFile="~/Admin/Adminmaster.master" AutoEventWireup="true" CodeFile="Banner.aspx.cs" Inherits="Admin_Banner" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
 <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }
        
 
        
        .form-container {
            background: white;
            border-radius: 12px;
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.15);
            width: 100%;
            margin: auto;
            max-width: 500px;
            overflow: hidden;
        }
        
        .form-header {
            background: #0062cc;
            color: white;
            padding: 20px;
            text-align: center;
        }
        
        .form-header h2 {
            font-weight: 600;
            font-size: 24px;
        }
        
        .form-body {
            padding: 25px;
        }
        
        .form-group {
            margin-bottom: 20px;
            position: relative;
        }
        
        .form-group label {
            display: block;
            margin-bottom: 8px;
            font-weight: 500;
            color: #333;
            display: flex;
            align-items: center;
        }
        
        .form-group label i {
            margin-right: 10px;
            color: #0062cc;
        }
        
        .form-group input,
        .form-group select {
            width: 100%;
            padding: 12px 15px;
            border: 1px solid #ddd;
            border-radius: 8px;
            font-size: 15px;
            transition: all 0.3s;
        }
        
        .form-group input:focus,
        .form-group select:focus {
            outline: none;
            border-color: #0062cc;
            box-shadow: 0 0 0 3px rgba(0, 98, 204, 0.2);
        }
        
        .form-group input[type="file"] {
            padding: 8px;
            border: 1px dashed #ccc;
            background: #f9f9f9;
        }
        
        .file-preview {
            margin-top: 10px;
            text-align: center;
            display: none;
        }
        
        .file-preview img {
            max-width: 100%;
            max-height: 150px;
            border-radius: 6px;
            border: 1px solid #eee;
        }
        
        .btn-submit {
            background: #0062cc;
            color: white;
            padding: 14px;
            border: none;
            border-radius: 8px;
            cursor: pointer;
            width: 100%;
            font-size: 16px;
            font-weight: 600;
            transition: background 0.3s;
            margin-top: 10px;
        }
        
        .btn-submit:hover {
            background: #0052b3;
            transform: translateY(-2px);
            box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
        }
        
        .btn-submit:active {
            transform: translateY(0);
        }
        
        .form-footer {
            text-align: center;
            padding: 15px;
            background: #f8f9fa;
            color: #666;
            font-size: 14px;
            border-top: 1px solid #eee;
        }
        
        .form-footer a {
            color: #0062cc;
            text-decoration: none;
        }
        
        @media (max-width: 576px) {
            .form-container {
                border-radius: 10px;
            }
            
            .form-body {
                padding: 20px;
            }
        }
    </style>

<body>
   <div class="form-container ">
        <div class="form-header">
            <h2><i class="fas fa-image"></i> Add New Banner</h2>
        </div>
        
        <div class="form-body">
            <form action="add-banner.php" method="POST" enctype="multipart/form-data">
                <div class="form-group">
                    <label for="title"><i class="fas fa-heading"></i> Banner Title</label>
                    <asp:TextBox ID="txtTitle" runat="server"></asp:TextBox>
                </div>
                                <div class="form-group">
                    <label for="description"><i class="fas fa-heading"></i> Description</label>
                    <asp:TextBox ID="txtDescription" runat="server"></asp:TextBox>
                </div>
                
<div class="form-group">
    <label for="image"><i class="fas fa-upload"></i> Banner Image</label>
    <asp:FileUpload ID="fuImage" runat="server" CssClass="form-control" />
    
    <div class="file-preview" id="imagePreview">
        <asp:Image ID="imgPreview" runat="server" ImageUrl="" AlternateText="Image Preview" />
    </div>
</div>

                
                <div class="form-group">
                    <label for="url"><i class="fas fa-link"></i> Redirect URL</label>
                    <asp:TextBox ID="txtUrl" runat="server"></asp:TextBox>
                </div>
               
                
           <asp:Button ID="btnSubmit" CssClass="btn-submit" runat="server" Text="Submit" Onclick="btnSubmit_Click"/>
                <asp:Label ID="lblMessage" runat="server" ForeColor="Green"></asp:Label>
            </form>
        </div>
        
        <div class="form-footer">
            <p>Need help? <a href="#">Contact support</a></p>
        </div>
    </div>
 
    <script>
        // Image preview functionality
        document.getElementById('image').addEventListener('change', function(e) {
            const file = e.target.files[0];
            if (file) {
                const reader = new FileReader();
                const preview = document.getElementById('imagePreview');
                const previewImg = preview.querySelector('img');
                
                reader.onload = function(e) {
                    previewImg.src = e.target.result;
                    preview.style.display = 'block';
                }
                
                reader.readAsDataURL(file);
            }
        });
    </script>
</body>

</asp:Content>

