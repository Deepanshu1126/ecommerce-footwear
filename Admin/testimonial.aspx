<%@ Page Title="" Language="C#" MasterPageFile="~/Admin/Adminmaster.master" AutoEventWireup="true" CodeFile="testimonial.aspx.cs" Inherits="Admin_testimonial" %>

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
    
    /* Original button style */
    .btn-submit { background: #0062cc; color: white; padding: 14px; border: none; border-radius: 8px; cursor: pointer; width: 100%; font-size: 16px; font-weight: 600; transition: background 0.3s; margin-top: 10px; }
    .btn-submit:hover { background: #0052b3; transform: translateY(-2px); box-shadow: 0 4px 8px rgba(0,0,0,0.1); }
    .btn-submit:active { transform: translateY(0); }
    
    /* ASP.NET button style */
    .btn {
        background: linear-gradient(to bottom, #fefefe, #e0e0e0);
        border: 1px solid #ccc;
        border-radius: 4px;
        color: #333;
        cursor: pointer;
        font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        font-size: 14px;
        font-weight: normal;
        padding: 4px 10px;
        text-align: center;
        text-decoration: none;
        display: inline-block;
        margin: 4px 2px;
        transition: all 0.3s;
    }
    
    .btn{
        background: linear-gradient(to bottom, #f9f9f9, #d9d9d9);
        border-color: #adadad;
        color: #000;
    }
    
    .btn {
        background: linear-gradient(to bottom, #e0e0e0, #fefefe);
        box-shadow: inset 0 2px 4px rgba(0,0,0,0.15);
    }
    
    /* ASP.NET primary button style */
    .btn     {
        background: linear-gradient(to bottom, #006fcf, #0052b3);
        border: 1px solid #004d99;
        color: white;
    }
    
    .btn:hover {
        background: linear-gradient(to bottom, #0052b3, #004d99);
        border-color: #003d7a;
        color: white;
    }
    
    .form-footer { text-align: center; padding: 15px; background: #f8f9fa; color: #666; font-size: 14px; border-top: 1px solid #eee; }
    .form-footer a { color: #0062cc; text-decoration: none; }
</style>

</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
       <div class="form-container">
    <div class="form-header">
        <h2><i class="fas fa-quote-left"></i> Add New Testimonial</h2>
    </div>
    
    <div class="form-body">
        <div id="Form1" runat="server" enctype="multipart/form-data">
            
            <div class="form-group">
                <label><i class="fas fa-user"></i> Client Name</label>
                <asp:TextBox ID="txtClientName" runat="server"></asp:TextBox>
            </div>

            <div class="form-group">
                <label><i class="fas fa-briefcase"></i> Designation / Company (Optional)</label>
                <asp:TextBox ID="txtDesignation" runat="server"></asp:TextBox>
            </div>

            <div class="form-group">
                <label><i class="fas fa-comment"></i> Feedback</label>
                <asp:TextBox ID="txtFeedback" runat="server" TextMode="SingleLine" ></asp:TextBox>
            </div>

            <div class="form-group">
                <label><i class="fas fa-image"></i> Client Image</label>
                <asp:FileUpload ID="fuClientImage" runat="server" CssClass="form-control" />
                <div class="file-preview" id="imagePreview">
                    <asp:Image ID="imgPreview" runat="server" ImageUrl="" AlternateText="Image Preview" />
                </div>
            </div>

            <div class="form-group">
                <label><i class="fas fa-sort-numeric-down"></i> Display Order</label>
                <asp:TextBox ID="txtDisplayOrder" runat="server" Text="0"></asp:TextBox>
            </div>
           
            <asp:Button ID="btnSubmit" CssClass="btn-submit" runat="server" Text="Submit" onclick="btnSubmit_Click"/>
            <asp:Label ID="lblMessage" runat="server" ForeColor="Green"></asp:Label>
        </div>
    </div>
    
    <div class="form-footer">
        <p>Need help? <a href="#">Contact support</a></p>
    </div>
</div>


</asp:Content>

