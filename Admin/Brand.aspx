<%@ Page Title="" Language="C#" MasterPageFile="~/Admin/Adminmaster.master" AutoEventWireup="true" CodeFile="Brand.aspx.cs" Inherits="Admin_Brand" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
<style>
    * { margin: 0; padding: 0; box-sizing: border-box; font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; }

    .form-container { 
        background: white; 
        border-radius: 12px; 
        box-shadow: 0 10px 30px rgba(0,0,0,0.15); 
        width: 100%; 
        margin: auto; 
        max-width: 600px; 
        overflow: hidden; 
        padding: 25px;
    }

    .form-header { 
        background: #0062cc; 
        color: white; 
        padding: 20px; 
        text-align: center; 
        border-radius: 12px 12px 0 0;
    }
    .form-header h2 { font-weight: 600; font-size: 24px; }

    .form-group { margin-bottom: 20px; }
    .form-group label { 
        display: flex; 
        align-items: center; 
        margin-bottom: 8px; 
        font-weight: 500; 
        color: #333; 
    }
    .form-group label i { margin-right: 10px; color: #0062cc; }

    .form-group input, .form-group select { 
        width: 100%; 
        padding: 12px 15px; 
        border: 1px solid #ddd; 
        border-radius: 8px; 
        font-size: 15px; 
        transition: all 0.3s; 
    }
    .form-group input:focus, .form-group select:focus { 
        outline: none; 
        border-color: #0062cc; 
        box-shadow: 0 0 0 3px rgba(0,98,204,0.2); 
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
        max-width: 200px; 
        max-height: 150px; 
        border-radius: 6px; 
        border: 1px solid #eee; 
    }

    .btn-submit, .btn-primary { 
        background: #0062cc; 
        color: white; 
        padding: 14px; 
        border: none; 
        border-radius: 8px; 
        cursor: pointer; 
        width: 100%; 
        font-size: 16px; 
        font-weight: 600; 
        transition: background 0.3s, transform 0.2s; 
        margin-top: 10px;
    }
    .btn-submit:hover, .btn-primary:hover { 
        background: #0052b3; 
        transform: translateY(-2px); 
        box-shadow: 0 4px 8px rgba(0,0,0,0.1); 
    }
    .btn-submit:active, .btn-primary:active { transform: translateY(0); }

    .form-footer { 
        text-align: center; 
        padding: 15px; 
        background: #f8f9fa; 
        color: #666; 
        font-size: 14px; 
        border-top: 1px solid #eee; 
        border-radius: 0 0 12px 12px;
    }
    .form-footer a { color: #0062cc; text-decoration: none; }
</style>

</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
<div class="form-container">
    <div class="form-header">
        <h2>Add Brand</h2>
    </div>

    <div class="form-group">
        <label><i class="fas fa-font"></i> Brand Name</label>
        <asp:TextBox ID="txtBrandName" runat="server" CssClass="form-control"></asp:TextBox>
    </div>

    <div class="form-group">
        <label><i class="fas fa-upload"></i> Brand Logo</label>
        <asp:FileUpload ID="fuBrandImage" runat="server" CssClass="form-control" />
        <div class="file-preview" id="imagePreview">
            <asp:Image ID="imgPreview" runat="server" ImageUrl="" AlternateText="Brand preview" />
        </div>
    </div>

    <asp:Button ID="btnSubmit" runat="server" CssClass="btn btn-primary" Text="Save" OnClick="btnSubmit_Click" />
    <asp:Label ID="lblMessage" runat="server" ForeColor="Green"></asp:Label>

    <div class="form-footer">
        <p>Need help with brand images? <a href="#">View guidelines</a></p>
    </div>
</div>

<script>
    const fuBrand = document.getElementById('<%= fuBrandImage.ClientID %>');
    const preview = document.getElementById('imagePreview');
    const previewImg = preview.querySelector('img');

    fuBrand.addEventListener('change', function(e) {
        const file = e.target.files[0];
        if (file) {
            const reader = new FileReader();
            reader.onload = function(e) {
                previewImg.src = e.target.result;
                preview.style.display = 'block';
            }
            reader.readAsDataURL(file);
        }
    });

    window.addEventListener('load', function() {
        if (previewImg && previewImg.src) preview.style.display = 'block';
    });
</script>

</asp:Content>