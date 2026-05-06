<%@ Page Title="" Language="C#" MasterPageFile="~/Admin/Adminmaster.master" AutoEventWireup="true" CodeFile="Slider.aspx.cs" Inherits="Admin_Slider" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
        <style>
    * { margin: 0; padding: 0; box-sizing: border-box; font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; }
    .form-container { background: white; border-radius: 12px; box-shadow: 0 10px 30px rgba(0,0,0,0.15); width: 100%; margin: auto; max-width: 600px; overflow: hidden; }
    .form-header { background: #0062cc; color: white; padding: 20px; text-align: center; }
    .form-header h2 { font-weight: 600; font-size: 24px; }
    .form-body { padding: 25px; }
    .form-group { margin-bottom: 20px; }
    .form-group label { display: block; margin-bottom: 8px; font-weight: 500; color: #333; display: flex; align-items: center; }
    .form-group label i { margin-right: 10px; color: #0062cc; }
    .form-group input, .form-group select { width: 100%; padding: 12px 15px; border: 1px solid #ddd; border-radius: 8px; font-size: 15px; transition: all 0.3s; }
    .form-group input:focus, .form-group select:focus { outline: none; border-color: #0062cc; box-shadow: 0 0 0 3px rgba(0,98,204,0.2); }
    .form-group input[type="file"] { padding: 8px; border: 1px dashed #ccc; background: #f9f9f9; }
    .file-preview { margin-top: 10px; text-align: center; display: none; }
    .file-preview img { max-width: 100%; max-height: 150px; border-radius: 6px; border: 1px solid #eee; }
    .btn-submit { background: #0062cc; color: white; padding: 14px; border: none; border-radius: 8px; cursor: pointer; width: 100%; font-size: 16px; font-weight: 600; transition: background 0.3s; margin-top: 10px; }
    .btn-submit:hover { background: #0052b3; transform: translateY(-2px); box-shadow: 0 4px 8px rgba(0,0,0,0.1); }
    .btn-submit:active { transform: translateY(0); }
    .form-footer { text-align: center; padding: 15px; background: #f8f9fa; color: #666; font-size: 14px; border-top: 1px solid #eee; }
    .form-footer a { color: #0062cc; text-decoration: none; }
</style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">


<body>
   <div class="form-container">
        <div class="form-header">
            <h2><i class="fas fa-sliders-h"></i> Add New Slider</h2>
        </div>
        
        <div class="form-body">
            <div id="Form1" runat="server" enctype="multipart/form-data">
                
                <div class="form-group">
                    <label><i class="fas fa-heading"></i> Promo Title</label>
                    <asp:TextBox ID="txtPromoTitle" runat="server"></asp:TextBox>
                </div>

                <div class="form-group">
                    <label><i class="fas fa-font"></i> Main Title</label>
                    <asp:TextBox ID="txtMainTitle" runat="server"></asp:TextBox>
                </div>

                <div class="form-group">
                    <label><i class="fas fa-align-left"></i> Sub Title</label>
                    <asp:TextBox ID="txtSubTitle" runat="server"></asp:TextBox>
                </div>

                <div class="form-group">
                    <label><i class="fas fa-upload"></i> Slider Image</label>
                    <asp:FileUpload ID="fuImage" runat="server" CssClass="form-control" />
                    <div class="file-preview" id="imagePreview">
                        <asp:Image ID="imgPreview" runat="server" ImageUrl="" AlternateText="Image Preview" />
                    </div>
                </div>

                <div class="form-group">
                    <label><i class="fas fa-link"></i> Redirect URL</label>
                    <asp:TextBox ID="txtUrl" runat="server"></asp:TextBox>
                </div>

                <div class="form-group">
                    <label><i class="fas fa-magic"></i> CSS Class</label>
                    <asp:TextBox ID="txtCssClass" runat="server" Placeholder="e.g. layer-animation-1"></asp:TextBox>
                </div>
               
                <asp:Button ID="btnSubmit" CssClass="btn-submit" runat="server" Text="Submit" onclick="btnSubmit_Click"/>
                <asp:Label ID="lblMessage" runat="server" ForeColor="Green"></asp:Label>
            </div>
        </div>
        
        <div class="form-footer">
            <p>Need help? <a href="#">Contact support</a></p>
        </div>
    </div>

    <script>
        // Image preview functionality
        document.getElementById('<%= fuImage.ClientID %>').addEventListener('change', function(e) {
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

