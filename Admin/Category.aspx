<%@ Page Title="" Language="C#" MasterPageFile="~/Admin/Adminmaster.master" AutoEventWireup="true" CodeFile="Category.aspx.cs" Inherits="Admin_Category" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
 <style>
* { margin: 0; padding: 0; box-sizing: border-box; font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; }

.form-container { 
    background: white; 
    border-radius: 12px; 
    box-shadow: 0 10px 30px rgba(0,0,0,0.15); 
    width: 100%; 
    margin: 20px auto; 
    max-width: 600px; 
    overflow: hidden; 
    padding: 25px;
}

.form-container h2 {
    font-size: 24px;
    font-weight: 600;
    margin-bottom: 25px;
    color: #1F2937;
    display: flex;
    align-items: center;
    gap: 10px;
}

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
.form-group input[type="file"] { padding: 8px; border: 1px dashed #ccc; background: #f9f9f9; }

.file-preview { margin-top: 10px; text-align: center; display: none; }
.file-preview img { max-width: 100%; max-height: 150px; border-radius: 6px; border: 1px solid #eee; }

.btn, .btn-primary { 
    background: linear-gradient(to bottom, #006fcf, #0052b3); 
    border: 1px solid #004d99; 
    color: white; 
    cursor: pointer; 
    font-size: 16px; 
    font-weight: 600; 
    padding: 12px 20px; 
    border-radius: 8px; 
    width: 100%;
    transition: all 0.3s;
}
.btn:hover, .btn-primary:hover { 
    background: linear-gradient(to bottom, #0052b3, #004d99); 
    border-color: #003d7a; 
}

.form-footer { 
    text-align: center; 
    padding: 15px; 
    background: #f8f9fa; 
    color: #666; 
    font-size: 14px; 
    border-top: 1px solid #eee; 
    margin-top: 20px;
    border-radius: 0 0 12px 12px;
}
.form-footer a { color: #0062cc; text-decoration: none; }

.text-center { text-align: center; }
.mt-3 { margin-top: 12px; }

.img-fluid { max-width: 100%; height: auto; border-radius: 6px; }
</style>

</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
<div class="form-container">
    <h2><i class="fas fa-list"></i> Add Category</h2>

    <div class="form-group">
        <label><i class="fas fa-tag"></i> Category Name</label>
        <asp:TextBox ID="txtCategoryName" runat="server" CssClass="form-control" placeholder="Enter category name"></asp:TextBox>
    </div>

    <div class="form-group">
        <label><i class="fas fa-image"></i> Category Image</label>
        <asp:FileUpload ID="fuCategoryImage" runat="server" CssClass="form-control" />
        <div class="file-preview" id="imagePreview">
            <asp:Image ID="imgCategoryPreview" runat="server" ImageUrl="" AlternateText="Category preview" CssClass="img-fluid" />
        </div>
    </div>

    <asp:Button ID="btnSave" runat="server" CssClass="btn btn-primary" Text="Save Category" OnClick="btnSave_Click" />
    <asp:Label ID="lblMessage" runat="server" CssClass="text-center mt-3" ForeColor="Green"></asp:Label>

    <div class="form-footer">
        <p>Need help with categories? <a href="#">View guidelines</a></p>
    </div>
</div>

<script>
    // Image preview functionality
    document.getElementById('<%= fuCategoryImage.ClientID %>').addEventListener('change', function(e) {
        const file = e.target.files[0];
        if(file){
            const reader = new FileReader();
            const preview = document.getElementById('imagePreview');
            const previewImg = preview.querySelector('img');
            
            reader.onload = function(e){
                previewImg.src = e.target.result;
                preview.style.display = 'block';
            }
            
            reader.readAsDataURL(file);
        }
    });

    window.addEventListener('load', function(){
        const previewImg = document.getElementById('imagePreview').querySelector('img');
        if(previewImg && previewImg.src){
            document.getElementById('imagePreview').style.display = 'block';
        }
    });
</script>

</asp:Content>

