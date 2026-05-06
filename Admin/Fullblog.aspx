<%@ Page Title="" Language="C#" MasterPageFile="~/Admin/Adminmaster.master" AutoEventWireup="true" CodeFile="Fullblog.aspx.cs" Inherits="Admin_Fullblog" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
    <!-- Bootstrap 5 CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" />
    <!-- Font Awesome -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css" />

    <style>
        * { font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; }
        body, html { height: 100%; background: #f4f6f9; }
        .form-container {
            background: white;
            border-radius: 12px;
            box-shadow: 0 10px 30px rgba(0,0,0,0.15);
            margin: 20px auto;
            max-width: 1100px;
            overflow: hidden;
        }
        .form-header {
            background: #0062cc;
            color: white;
            padding: 20px;
            text-align: center;
            border-radius: 12px 12px 0 0;
        }
        .form-header h2 {
            font-weight: 600;
            font-size: 24px;
            margin: 0;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 10px;
        }
        .form-body {
            padding: 25px;
        }
        .form-group label {
            font-weight: 500;
            color: #333;
            margin-bottom: 6px;
            display: flex;
            align-items: center;
        }
        .form-group label i {
            margin-right: 10px;
            color: #0062cc;
            width: 20px;
        }
        .form-control, .form-group input[type="file"] {
            border: 1px solid #ddd;
            border-radius: 8px;
            padding: 10px;
            font-size: 14px;
        }
        .form-group input[type="file"] {
            border: 1px dashed #ccc;
            background: #f9f9f9;
            padding: 8px;
        }
        textarea.form-control {
            resize: none;
        }
        .btn-primary {
            background: linear-gradient(to bottom, #006fcf, #0052b3);
            border: 1px solid #004d99;
            font-weight: 600;
            padding: 12px;
            border-radius: 8px;
            transition: all 0.3s;
        }
        .btn-primary:hover {
            background: linear-gradient(to bottom, #0052b3, #004d99);
            border-color: #003d7a;
        }
        .form-footer {
            text-align: center;
            padding: 15px;
            background: #f8f9fa;
            color: #666;
            font-size: 13px;
            border-top: 1px solid #eee;
        }
        .form-footer a {
            color: #0062cc;
            text-decoration: none;
        }
        .text-success { color: #28a745 !important; }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <div class="form-container">
        <div class="form-header">
            <h2><i class="fas fa-pen"></i> Add New Blog</h2>
        </div>

        <div class="form-body">

                <div class="row g-4">
                    <!-- Left Column - 6 columns -->
                    <div class="col-lg-6">
                        <div class="form-group">
                            <label><i class="fas fa-heading"></i> Blog Title</label>
                            <asp:TextBox ID="txtTitle" runat="server" CssClass="form-control"></asp:TextBox>
                        </div>

                        <div class="form-group">
                            <label><i class="fas fa-align-left"></i> Blog Content</label>
                            <asp:TextBox ID="txtContent" runat="server" TextMode="MultiLine" Rows="6" CssClass="form-control"></asp:TextBox>
                        </div>

                        <div class="form-group">
                            <label><i class="fas fa-image"></i> Main Blog Image</label>
                            <asp:FileUpload ID="fuMainImage" runat="server" CssClass="form-control" />
                        </div>

                        <div class="form-group">
                            <label><i class="fas fa-images"></i> Inner Image 1</label>
                            <asp:FileUpload ID="fuInnerImage1" runat="server" CssClass="form-control" />
                        </div>

                        <div class="form-group">
                            <label><i class="fas fa-images"></i> Inner Image 2</label>
                            <asp:FileUpload ID="fuInnerImage2" runat="server" CssClass="form-control" />
                        </div>
                    </div>

                    <!-- Right Column - 6 columns -->
                    <div class="col-lg-6">
                        <div class="form-group">
                            <label><i class="fas fa-quote-left"></i> Quote Text</label>
                            <asp:TextBox ID="txtQuoteText" runat="server" TextMode="MultiLine" Rows="3" CssClass="form-control"></asp:TextBox>
                        </div>

                        <div class="form-group">
                            <label><i class="fas fa-user-quote"></i> Quote Author</label>
                            <asp:TextBox ID="txtQuoteAuthor" runat="server" CssClass="form-control"></asp:TextBox>
                        </div>

                        <div class="form-group">
                            <label><i class="fas fa-folder"></i> Category</label>
                            <asp:TextBox ID="txtCategory" runat="server" CssClass="form-control"></asp:TextBox>
                        </div>

                        <div class="form-group">
                            <label><i class="fas fa-tags"></i> Tags</label>
                            <asp:TextBox ID="txtTags" runat="server" CssClass="form-control"></asp:TextBox>
                        </div>

                        <div class="form-group">
                            <label><i class="fas fa-user"></i> Author Name</label>
                            <asp:TextBox ID="txtAuthor" runat="server" CssClass="form-control"></asp:TextBox>
                        </div>

                        <div class="form-group">
                            <label><i class="fas fa-user-edit"></i> Author Bio</label>
                            <asp:TextBox ID="txtAuthorBio" runat="server" TextMode="MultiLine" Rows="3" CssClass="form-control"></asp:TextBox>
                        </div>

                        <div class="form-group">
                            <label><i class="fas fa-user-circle"></i> Author Image</label>
                            <asp:FileUpload ID="fuAuthorImage" runat="server" CssClass="form-control" />
                        </div>
                    </div>
                </div>

                <div class="row mt-4">
                    <div class="col-12">
                        <asp:Button ID="btnSubmit" runat="server" CssClass="btn btn-primary w-100" Text="Save Blog" OnClick="btnSubmit_Click" />
                    </div>
                </div>

                <div class="row mt-3">
                    <div class="col-12 text-center">
                        <asp:Label ID="lblMessage" runat="server" CssClass="text-success fw-bold"></asp:Label>
                    </div>
                </div>

        </div>

        <div class="form-footer">
            <p>Need help with blogs? <a href="#">View guidelines</a></p>
        </div>
    </div>

    <!-- Bootstrap 5 JS (optional, for any interactive components) -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</asp:Content>