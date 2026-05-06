<%@ Page Title="" Language="C#" MasterPageFile="~/Admin/Adminmaster.master" AutoEventWireup="true" CodeFile="Product.aspx.cs" Inherits="Admin_Product" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
    <!-- Bootstrap 5 + Font Awesome -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" />
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css" />

    <style>
        * { font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; }
        body, html { background: #f4f6f9; height: 100%; }
        .form-container {
            background: white;
            border-radius: 12px;
            box-shadow: 0 10px 30px rgba(0,0,0,0.15);
            max-width: 1100px;
            margin: 20px auto;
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
        .form-body { padding: 30px; }
        .form-group label {
            font-weight: 500;
            color: #333;
            margin-bottom: 8px;
            display: flex;
            align-items: center;
        }
        .form-group label i {
            margin-right: 10px;
            color: #0062cc;
            width: 20px;
        }
        .form-control, .form-group input[type="file"] {
            width: 100%;
            padding: 12px 15px;
            border: 1px solid #ddd;
            border-radius: 8px;
            font-size: 15px;
            transition: all 0.3s;
        }
        .form-control:focus {
            outline: none;
            border-color: #0062cc;
            box-shadow: 0 0 0 3px rgba(0,98,204,0.2);
        }
        .form-group input[type="file"] {
            padding: 8px;
            border: 1px dashed #ccc;
            background: #f9f9f9;
        }
        textarea.form-control { resize: none; }
        .form-check {
            margin-bottom: 15px;
        }
        .form-check-input {
            margin-top: 0.3rem;
        }
        .btn-primary {
            background: linear-gradient(to bottom, #006fcf, #0052b3);
            border: 1px solid #004d99;
            color: white;
            font-weight: 600;
            padding: 14px;
            border-radius: 8px;
            width: 100%;
            font-size: 16px;
            transition: all 0.3s;
        }
        .btn-primary:hover {
            background: linear-gradient(to bottom, #0052b3, #004d99);
            border-color: #003d7a;
            transform: translateY(-2px);
            box-shadow: 0 4px 12px rgba(0,0,0,0.15);
        }
        .form-footer {
            text-align: center;
            padding: 15px;
            background: #f8f9fa;
            color: #666;
            font-size: 14px;
            border-top: 1px solid #eee;
        }
        .form-footer a { color: #0062cc; text-decoration: none; }
        .text-success { color: #28a745 !important; font-weight: 600; }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <div class="form-container">
        <div class="form-header">
            <h2><i class="fas fa-box-open"></i> Add New Product</h2>
        </div>

        <div class="form-body">
            <div class="row g-4">
                <!-- Left Column (col-6) -->
                <div class="col-lg-6">
                    <div class="form-group">
                        <label><i class="fas fa-list"></i> Category</label>
                        <asp:DropDownList ID="ddlCategory" runat="server" CssClass="form-control"></asp:DropDownList>
                    </div>

                    <div class="form-group">
                        <label><i class="fas fa-tags"></i> Brand Category</label>
                        <asp:DropDownList ID="ddlBrandcat" runat="server" CssClass="form-control"></asp:DropDownList>
                    </div>

                    <div class="form-group">
                        <label><i class="fas fa-box"></i> Product Name</label>
                        <asp:TextBox ID="txtProductName" runat="server" CssClass="form-control" placeholder="Enter product name"></asp:TextBox>
                    </div>

                    <div class="form-group">
                        <label><i class="fas fa-ruler-combined"></i> Size</label>
                        <asp:TextBox ID="txtSize" runat="server" CssClass="form-control" placeholder="Enter size (e.g., S, M, L, XL)"></asp:TextBox>
                    </div>

                    <div class="form-group">
                        <label><i class="fas fa-align-left"></i> Description</label>
                        <asp:TextBox ID="txtDescription" runat="server" TextMode="MultiLine" Rows="5" CssClass="form-control" placeholder="Enter description"></asp:TextBox>
                    </div>

                    <div class="form-group">
                        <label><i class="fas fa-dollar-sign"></i> Original Price</label>
                        <asp:TextBox ID="txtOriginalPrice" runat="server" CssClass="form-control" placeholder="Enter original price"></asp:TextBox>
                    </div>

                    <div class="form-group">
                        <label><i class="fas fa-tags"></i> Discounted Price</label>
                        <asp:TextBox ID="txtDiscountedPrice" runat="server" CssClass="form-control" placeholder="Enter discounted price (optional)"></asp:TextBox>
                    </div>
                </div>

                <!-- Right Column (col-6) -->
                <div class="col-lg-6">
                    <div class="form-group">
                        <label><i class="fas fa-star"></i> Rating</label>
                        <asp:TextBox ID="txtRating" runat="server" CssClass="form-control" placeholder="Enter rating (0-5)"></asp:TextBox>
                    </div>

                    <div class="form-group">
                        <label><i class="fas fa-users"></i> Total Reviews</label>
                        <asp:TextBox ID="txtTotalReviews" runat="server" CssClass="form-control" placeholder="Enter total reviews"></asp:TextBox>
                    </div>

                    <div class="form-check">
                        <asp:CheckBox ID="chkIsNew" runat="server" CssClass="form-check-input" />
                        <label class="form-check-label"><strong>Is New</strong></label>
                    </div>

                    <div class="form-check mb-3">
                        <asp:CheckBox ID="chkIsOnSale" runat="server" CssClass="form-check-input" />
                        <label class="form-check-label"><strong>Is On Sale</strong></label>
                    </div>

                    <div class="form-group">
                        <label><i class="fas fa-boxes"></i> Stock Quantity</label>
                        <asp:TextBox ID="txtStockQuantity" runat="server" CssClass="form-control" placeholder="Enter stock quantity"></asp:TextBox>
                    </div>

                    <div class="form-group">
                        <label><i class="fas fa-image"></i> Product Image</label>
                        <asp:FileUpload ID="fuProductImage" runat="server" CssClass="form-control" />
                    </div>
                </div>
            </div>

            <!-- Full Width Submit Button -->
            <div class="row mt-4">
                <div class="col-12">
                    <asp:Button ID="btnSaveProduct" runat="server" CssClass="btn btn-primary" 
                                Text="Save Product" OnClick="btnSaveProduct_Click" />
                </div>
            </div>

            <div class="row mt-3">
                <div class="col-12 text-center">
                    <asp:Label ID="lblMessage" runat="server" CssClass="text-success fs-5"></asp:Label>
                </div>
            </div>
        </div>

        <div class="form-footer">
            <p>Need help adding products? <a href="#">View guidelines</a></p>
        </div>
    </div>

    <!-- Bootstrap JS (optional) -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</asp:Content>