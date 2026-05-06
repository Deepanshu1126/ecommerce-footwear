<%@ Page Title="" Language="C#" MasterPageFile="~/Admin/Adminmaster.master" AutoEventWireup="true" CodeFile="Team.aspx.cs" Inherits="Admin_Team" %>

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
<section class="team-section pt-full pb-half bgc-offset">
    <div class="container">
        <!-- Title -->
        <div class="row">
            <div class="col-12">
                <div class="section-title text-center">
                    <h2><i class="fas fa-users"></i> Add New Team Member</h2>
                </div>
            </div>
        </div> <!-- end of row -->

        <!-- Form Section -->
        <div class="row">
            <div class="col-12 col-md-8 offset-md-2">
                <asp:Panel ID="pnlAddTeam" runat="server" CssClass="form-container shadow-lg p-4 rounded">
                    <div class="form-body">
                        <!-- Team Image Upload -->
                        <div class="form-group mb-3">
                            <label for="fuImage"><i class="fas fa-upload"></i> Upload Image</label>
                            <asp:FileUpload ID="fuImage" runat="server" CssClass="form-control" />
                        </div>

                        <!-- Name -->
                        <div class="form-group mb-3">
                            <label for="txtMainTitle"><i class="fas fa-font"></i> Name</label>
                            <asp:TextBox ID="txtMainTitle" runat="server" CssClass="form-control"
                                         placeholder="Enter name"></asp:TextBox>
                        </div>

                        <!-- Role -->
                        <div class="form-group mb-3">
                            <label for="txtSubTitle"><i class="fas fa-align-left"></i> Role</label>
                            <asp:TextBox ID="txtSubTitle" runat="server" CssClass="form-control"
                                         placeholder="Enter role"></asp:TextBox>
                        </div>

                        <!-- Social Links -->
                        <div class="form-group mb-3">
                            <asp:TextBox ID="txtFacebook" runat="server" CssClass="form-control" placeholder="Facebook URL"></asp:TextBox>
                        </div>
                        <div class="form-group mb-3">
                            <asp:TextBox ID="txtTwitter" runat="server" CssClass="form-control" placeholder="Twitter URL"></asp:TextBox>
                        </div>
                        <div class="form-group mb-3">
                            <asp:TextBox ID="txtGooglePlus" runat="server" CssClass="form-control" placeholder="Google Plus URL"></asp:TextBox>
                        </div>

                        <!-- Submit Button -->
                        <div class="form-group text-center mt-4">
                            <asp:Button ID="btnSubmit" CssClass="btn btn-primary px-4" runat="server"
                                        Text="Submit" OnClick="btnSubmit_Click" />
                            <asp:Label ID="lblMessage" runat="server" CssClass="ms-3 fw-bold" ForeColor="Green"></asp:Label>
                        </div>
                    </div>
                </asp:Panel>
            </div>
        </div> <!-- end of row -->
    </div> <!-- end of container -->
</section>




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

