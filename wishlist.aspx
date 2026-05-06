<%@ Page Title="Wishlist" Language="C#" MasterPageFile="~/MasterPage.master" AutoEventWireup="true" CodeFile="wishlist.aspx.cs" Inherits="_wishlist" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
            <div class="breadcrumb-section bgc-offset mb-full">
            <div class="container">
                <div class="row">
                    <div class="col-12 col-sm-12 col-md-12">
                        <nav class="breadcrumb">
                            <a class="breadcrumb-item" href="index.aspx">Home</a>
                            <a class="breadcrumb-item" href="shop-grid.aspx">Shop</a>
                            <span class="breadcrumb-item active">Wishlist</span>
                        </nav>
                    </div>
                </div> <!-- end of row -->
            </div> <!-- end of container -->
        </div>
            <div id="content" class="main-content-wrapper">
            
            <!-- Start of Wishlist Wrapper -->
            <div class="wishlist-wrapper">
                <div class="container">
                    <div class="row">
                        <div class="col-12 col-sm-12 col-md-12 col-lg-12">
                            <div id="primary" class="site-main">
                                <div class="wishlist">
                                    <div class="row">
                                        <div class="col-12 col-sm-12 col-md-12 col-lg-12">
                                            <div class="section-title">
                                                <h2>Wishlist</h2>
                                            </div>
<asp:Repeater ID="rptWishlist" runat="server" OnItemCommand="rptWishlist_ItemCommand">

    <HeaderTemplate>
        <table class="table table-bordered">
            <thead>
                <tr>
                    <td>Image</td>
                    <td>Product Name</td>
                    <td>Price</td>
                    <td>Action</td>
                </tr>
            </thead>
            <tbody>
    </HeaderTemplate>
    <ItemTemplate>
        <tr>
            <td>
                <a href='single-product.aspx?id=<%# Eval("ProductID") %>'>
                    <img src='<%# Eval("ImageUrl") %>' alt="Wishlist Product" />
                </a>
            </td>
            <td><a href='single-product.aspx?id=<%# Eval("ProductID") %>'><%# Eval("ProductName") %></a></td>
            <td>
                <div class="price"><%# Eval("Price") %></div>
            </td>
            <td>
                <asp:LinkButton ID="btnAddToCart" runat="server" CommandName="AddToCart" CommandArgument='<%# Eval("ProductID") %>' 
                    CssClass="btn btn-primary btn-sm fa fa-shopping-cart" ToolTip="Add to Cart"></asp:LinkButton>

                <!-- Remove using Font Awesome class -->
                <asp:LinkButton ID="btnRemove" runat="server" CommandName="Remove" CommandArgument='<%# Eval("WishlistID") %>' 
                    CssClass="btn btn-danger btn-sm fa fa-trash" ToolTip="Remove"></asp:LinkButton>
            </td>
        </tr>
    </ItemTemplate>
    <FooterTemplate>
            </tbody>
        </table>
    </FooterTemplate>
</asp:Repeater>

                                        </div>
                                    </div>
                                </div> <!-- end of wishlist -->
                            </div> <!-- end of #primary -->
                        </div>
                    </div> <!-- end of row -->
                </div> <!-- end of container -->
            </div>
            <!-- End of Wishlist Wrapper -->
        </div>
</asp:Content>

