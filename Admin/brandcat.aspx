<%@ Page Title="" Language="C#" MasterPageFile="~/Admin/Adminmaster.master" AutoEventWireup="true" CodeFile="brandcat.aspx.cs" Inherits="Admin_brandcat" %>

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

    .btn, .btn-primary, .btn-block { 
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
</style>

</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
<div class="form-container">
    <h2><i class="fas fa-layer-group"></i> Add Brand Category</h2>

    <div class="form-group">
        <label><i class="fas fa-list"></i> Brand Category Name</label>
        <asp:TextBox ID="txtBrandcatName" runat="server" CssClass="form-control" placeholder="Enter brand category name"></asp:TextBox>
    </div>

    <asp:Button ID="btnSave" runat="server" CssClass="btn btn-primary btn-block" Text="Save Brand Category" OnClick="btnSave_Click" />
    <asp:Label ID="lblMessage" runat="server" CssClass="text-center mt-3" ForeColor="Green"></asp:Label>

    <div class="form-footer">
        <p>Need help? <a href="#">View guidelines</a></p>
    </div>
</div>

</asp:Content>

