<%@ Page Title="Shop" Language="C#" MasterPageFile="~/MasterPage.master" AutoEventWireup="true" CodeFile="singleproduct.aspx.cs" Inherits="_singleproduct" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
    <style>
        .wishlist-icon {
            position: absolute;
            top: 10px;
            right: 15px;
            background: #fff;
            border-radius: 50%;
            padding: 8px;
            font-size: 18px;
            color: #999;
            transition: 0.3s;
        }
        .wishlist-icon:hover,
        .wishlist-icon.wishlist-added {
            color: red !important;
        }

        .related-products {
    background-color: #f8f9fa;
}

.section-title {
    font-size: 2rem;
    font-weight: 700;
    color: #B22222;
    text-transform: uppercase;
}

.product-card {
    background: #fff;
    padding: 15px;
    border-radius: 10px;
    transition: all 0.3s ease;
    box-shadow: 0 2px 6px rgba(0,0,0,0.1);
}

.product-card:hover {
    transform: translateY(-5px);
    box-shadow: 0 5px 15px rgba(0,0,0,0.2);
}

.product-name {
    font-size: 1rem;
    color: #333;
    font-weight: 600;
}

.product-price {
    color: #B22222;
    font-weight: 500;
}

    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">

    <!-- Breadcrumb -->
    <div class="breadcrumb-section bgc-offset mb-full">
        <div class="container">
            <div class="row">
                <div class="col-12">
                    <nav class="breadcrumb">
                        <a class="breadcrumb-item" href="index.aspx">Home</a>
                        <a class="breadcrumb-item" href="shop-grid.aspx">Shop</a>
                        <span class="breadcrumb-item active">
                            <asp:Label ID="lblProductNameBreadcrumb" runat="server" />
                        </span>
                    </nav>
                </div>
            </div>
        </div>
    </div>

    <!-- Main Product -->
    <div id="content" class="main-content-wrapper">
        <div class="main-product-wrapper">
            <div class="container">
                <div class="row">

                    <!-- Product Images -->
                    <div class="col-md-6">
                        <asp:Repeater ID="rptProductImages" runat="server" OnItemCommand="rptProductImages_ItemCommand">
                            <ItemTemplate>
                                <figure class="swiper-slide position-relative">
                                    <a href='<%# Eval("ImageURL") %>' data-size="600x600">
                                        <img src='<%# Eval("ImageURL") %>' alt="Product Image" class="img-fluid" />
                                        <div class="image-overlay"><i class="fa fa-search-plus"></i></div>
                                    </a>

                                    <!-- Wishlist Heart -->
                                    <asp:LinkButton ID="btnWishlist" runat="server"
                                        CommandName="ToggleWishlist"
                                        CommandArgument='<%# Eval("ProductID") %>'
                                        CssClass='<%# (Convert.ToBoolean(Eval("IsInWishlist")) ? "wishlist-icon wishlist-added" : "wishlist-icon") %>'>
                                        <i class="fa fa-heart"></i>
                                    </asp:LinkButton>
                                </figure>
                            </ItemTemplate>
                        </asp:Repeater>
                    </div>

                    <!-- Product Details -->
                    <div class="col-12 col-md-6 col-lg-5">
                        <div class="product-details">
                            <h3 class="product-name"><asp:Label ID="lblProductName" runat="server" /></h3>

                            <!-- Rating -->
                            <div class="product-ratings">
                                <ul class="rating d-flex">
                                    <asp:Literal ID="litRatingStars" runat="server" />
                                </ul>
                            </div>

                            <!-- Prices -->
                            <div class="product-price">
                                <p class="d-flex align-items-center">
                                    <span class="price-old">$<asp:Label ID="lblOriginalPrice" runat="server" /></span>
                                    <span class="price-new">$<asp:Label ID="lblDiscountedPrice" runat="server" /></span>
                                    <span class="price-discount"><asp:Label ID="lblDiscountPercent" runat="server" /></span>
                                </p>
                            </div>

                            <!-- Description -->
                            <div class="product-description">
                                <p><asp:Label ID="lblDescription" runat="server" /></p>
                            </div>

                            <!-- Actions -->
                            <div class="product-actions">
                                <div class="product-size">
    <label>Select Size</label>
    <asp:DropDownList ID="ddlSize" runat="server" CssClass="form-control" />
</div>

                                <h3>Available Options</h3>
                                <div class="product-stock">
                                    <label>Quantity</label>
                                    <ul class="d-flex flex-wrap align-items-center gap-2">
                                        <li class="box-quantity">
                                            <div class="cart-input d-flex align-items-center">
                                                <asp:TextBox ID="txtQuantity" runat="server" Text="1" CssClass="cart-input-box form-control text-center" />
                                            </div>
                                        </li>
                                        <li>
                                            <asp:Button ID="btnAddToCart" runat="server" Text="Add to Cart" CssClass="btn btn-success me-2" OnClick="btnAddToCart_Click" />
                                            <asp:Button ID="btnBuyNow" runat="server" Text="Buy Now" CssClass="btn btn-primary me-2" OnClick="btnBuyNow_Click" />
                                        </li>
                                    </ul>
                                </div>
                            </div>
                        </div> <!-- end product-details -->
                    </div>

                </div>
            </div>
        </div>


<section class="related-products  py-5 mt-5">
    <div class="container">
        <h2 class="section-title text-center mb-5">Related Products</h2>

        <div class="row g-4">
            <asp:Repeater ID="rptRelatedProducts" runat="server">
                <ItemTemplate>
                    <div class="col-md-3 col-sm-6">
                        <div class="product-card text-center">
                            <img src='<%# Eval("ImageURL") %>' 
                                 alt='<%# Eval("ProductName") %>' 
                                 class="img-fluid rounded shadow-sm" />

                            <h5 class="product-name mt-3"><%# Eval("ProductName") %></h5>

                            <p class="product-price mb-2 text-danger fw-semibold">
                                ₹<%# string.Format("{0:N0}", Eval("DiscountedPrice")) %>
                            </p>

                            <a href='singleproduct.aspx?id=<%# Eval("ProductID") %>' 
                               class="btn btn-outline-danger btn-sm rounded-pill">
                                View Details
                            </a>
                        </div>
                    </div>
                </ItemTemplate>
            </asp:Repeater>
        </div>
    </div>
</section>


    </div>

</asp:Content>
