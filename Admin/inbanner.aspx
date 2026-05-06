<%@ Page Title="" Language="C#" MasterPageFile="~/Admin/Adminmaster.master" AutoEventWireup="true" CodeFile="inbanner.aspx.cs" Inherits="Admin_inbanner" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
<style>
* { margin: 0; padding: 0; box-sizing: border-box; font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; }
body, html { height: 100%; }

.form-container { 
    background: white; 
    border-radius: 12px; 
    box-shadow: 0 10px 30px rgba(0,0,0,0.15); 
    width: 95%; 
    max-width: 600px; 
    margin: 40px auto; 
    overflow: hidden; 
    display: flex;
    flex-direction: column;
}

.form-header { 
    background: #0062cc; 
    color: white; 
    padding: 20px; 
    text-align: center; 
    border-radius: 12px 12px 0 0;
}
.form-header h2 { font-weight: 600; font-size: 22px; display: flex; align-items: center; gap: 10px; justify-content: center; }

.form-body { padding: 20px; display: flex; flex-direction: column; gap: 20px; }

.form-group { display: flex; flex-direction: column; }
.form-group label { display: flex; align-items: center; margin-bottom: 6px; font-weight: 500; color: #333; }
.form-group label i { margin-right: 10px; color: #0062cc; }

.form-group input, .form-group select, .form-group textarea, .form-control { 
    width: 100%; 
    padding: 10px 12px; 
    border: 1px solid #ddd; 
    border-radius: 8px; 
    font-size: 14px; 
}

.form-group input[type="file"] { padding: 6px; border: 1px dashed #ccc; background: #f9f9f9; }

.img-fluid { max-width: 100%; height: auto; border-radius: 6px; margin-top: 10px; }

.btn, .btn-primary { 
    background: linear-gradient(to bottom, #006fcf, #0052b3); 
    border: 1px solid #004d99; 
    color: white; 
    cursor: pointer; 
    font-size: 15px; 
    font-weight: 600; 
    padding: 10px 15px; 
    border-radius: 8px; 
    width: 100%;
    transition: all 0.3s;
}
.btn:hover, .btn-primary:hover { background: linear-gradient(to bottom, #0052b3, #004d99); border-color: #003d7a; }

.form-footer { 
    text-align: center; 
    padding: 10px 15px; 
    background: #f8f9fa; 
    color: #666; 
    font-size: 13px; 
    border-top: 1px solid #eee; 
    border-radius: 0 0 12px 12px;
}
.form-footer a { color: #0062cc; text-decoration: none; }
</style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
<div class="form-container">

    <div class="form-header">
        <h2><i class="fas fa-image"></i> Add / Update Banner</h2>
    </div>

    <div class="form-body">
        <div class="form-group">
            <label><i class="fas fa-heading"></i> Banner Title</label>
            <asp:TextBox ID="txtBannerTitle" runat="server" CssClass="form-control"></asp:TextBox>
        </div>

 <div class="form-group">
    <label><i class="fas fa-upload"></i> Banner Image</label>
    <asp:FileUpload ID="fuBannerImage" runat="server" CssClass="form-control" onchange="previewImage(this, 'imgPreview');" />
    <div class="file-preview" id="imagePreview">
        <asp:Image ID="imgPreview" runat="server" ImageUrl="" AlternateText="Banner preview" CssClass="img-fluid" ClientIDMode="Static" />
    </div>
</div>

        <asp:Button ID="btnSubmit" runat="server" CssClass="btn btn-primary" Text="Save" OnClick="btnSubmit_Click" />
        <asp:Label ID="lblMessage" runat="server" CssClass="text-center mt-2" ForeColor="Green"></asp:Label>
    </div>

    <div class="form-footer">
        <p>Need help with banners? <a href="#">View guidelines</a></p>
    </div>

</div>
    <script type="text/javascript">
        function previewImage(input, imgId) {
            if (input.files && input.files[0]) {
                var reader = new FileReader();
                reader.onload = function (e) {
                    document.getElementById(imgId).src = e.target.result;
                }
                reader.readAsDataURL(input.files[0]);
            }
        }
</script>

</asp:Content>
