<%@ Page Title="Cart" Language="C#" MasterPageFile="~/MasterPage.master" AutoEventWireup="true" CodeFile="cart.aspx.cs" Inherits="_cart" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
    <div class="breadcrumb-section bgc-offset mb-full">
        <div class="container">
            <div class="row">
                <div class="col-12 col-sm-12 col-md-12">
                    <nav class="breadcrumb">
                        <a class="breadcrumb-item" href="index.aspx">Home</a>
                        <span class="breadcrumb-item active">Shopping Cart</span>
                    </nav>
                </div>
            </div>
            <!-- end of row -->
        </div>
        <!-- end of container -->
    </div>
    <div id="content" class="main-content-wrapper">
        <!-- Start of Shopping Cart Wrapper -->
        <div class="shopping-cart-wrapper">
            <div class="container">
                <div class="row">
                    <div class="col-12 col-sm-12 col-md-12 col-lg-12">
                        <div id="primary" class="site-main">
                            <div class="shopping-cart">
                                <div class="row">
                                    <div class="col-12 col-sm-12 col-md-12 col-lg-12">
                                        <div class="section-title">
                                            <h2>Shopping Cart</h2>
                                        </div>

                                        <asp:Repeater ID="rptCart" runat="server" OnItemCommand="rptCart_ItemCommand">
                                            <HeaderTemplate>
                                                <table class="table table-bordered">
                                                    <thead>
                                                        <tr>
                                                            <td>Image</td>
                                                            <td>Product Name</td>
                                                            <td>Quantity</td>
                                                            <td>Unit Price</td>
                                                            <td>Total</td>
                                                            <td>Action</td>
                                                        </tr>
                                                    </thead>
                                                    <tbody>
                                            </HeaderTemplate>

                                            <ItemTemplate>
                                                <tr>
                                                    <td>
                                                        <a href='singleproduct.aspx?id=<%# Eval("ProductID") %>'>
                                                            <img src='<%# Eval("ImageURL") %>' alt='<%# Eval("ProductName") %>'
                                                                title='<%# Eval("ProductName") %>' class="img-thumbnail" />
                                                        </a>
                                                    </td>
                                                    <td>
                                                        <a href='single-product.aspx?id=<%# Eval("ProductID") %>'>
                                                            <%# Eval("ProductName") %>
                                                        </a>
                                                    </td>
                                                    <td>
                                                        <%# Eval("Quantity") %> 
                                                    </td>
                                                    <td>$<%# Eval("DiscountedPrice") %>
                                                    </td>
                                                    <td>$<%# (Convert.ToDecimal(Eval("DiscountedPrice")) * Convert.ToInt32(Eval("Quantity"))) %>
                                                    </td>
                                                    <td>
                                                        <asp:LinkButton ID="btnDelete" runat="server"
                                                            CommandName="DeleteItem"
                                                            CommandArgument='<%# Eval("CartID") %>'
                                                            CssClass="btn btn-danger btn-sm">
                    Delete
                                                        </asp:LinkButton>
                                                    </td>
                                                </tr>
                                            </ItemTemplate>

                                            <FooterTemplate>
                                                </tbody>
        </table>
                                            </FooterTemplate>
                                        </asp:Repeater>

                                        <div class="cart-amount-wrapper">
                                            <div class="row">
                                                <div class="col-12 col-sm-12 col-md-4 offset-md-8">
                                                    <table class="table table-bordered">
                                                        <tbody>
                                                            <tr>
                                                                <td><strong>Sub-Total:</strong></td>
                                                                <td>
                                                                    <asp:Label ID="lblSubTotal" runat="server" CssClass="fw-bold"></asp:Label></td>
                                                            </tr>
                                                            <tr>
                                                                <td><strong>Total:</strong></td>
                                                                <td><span class="color-primary">
                                                                    <asp:Label ID="lblTotal" runat="server"></asp:Label></span></td>
                                                            </tr>
                                                        </tbody>
                                                    </table>
                                                </div>
                                            </div>
                                        </div>

                                        <div class="cart-button-wrapper d-flex justify-content-between mt-4">
                                            <a href="shopfullwidth.aspx" class="btn btn-secondary dark">Continue Shopping</a>

                                            <asp:LinkButton
                                                ID="btnCheckout"
                                                runat="server"
                                                CssClass="btn btn-secondary dark align-self-end"
                                                OnClick="btnCheckout_Click">
        Checkout
                                            </asp:LinkButton>
                                        </div>

                                    </div>
                                </div>
                            </div>
                            <!-- end of shopping-cart -->
                        </div>
                        <!-- end of #primary -->
                    </div>
                </div>
                <!-- end of row -->
            </div>
            <!-- end of container -->
        </div>
        <!-- End of Shopping Cart Wrapper -->
    </div>
</asp:Content>

