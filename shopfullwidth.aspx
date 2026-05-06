<%@ Page Title="Shop" Language="C#" MasterPageFile="~/MasterPage.master" AutoEventWireup="true" CodeFile="shopfullwidth.aspx.cs" Inherits="_shopfullwidth" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
    <!-- FontAwesome for wishlist heart -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css" />

    <style>
        .shop-pagination .page-item.active .page-link {
            background-color: #000;
            color: #fff;
            border-color: #000;
        }

        .shop-pagination .page-link {
            color: #000;
            border: 1px solid #ddd;
            margin: 0 3px;
            border-radius: 5px;
            transition: all 0.3s;
        }

            .shop-pagination .page-link:hover {
                background-color: #000;
                color: #fff;
            }

        /* Wishlist Button */
        .btn-wishlist i {
            color: #999;
            transition: color 0.3s;
            font-size: 18px;
        }

        .btn-wishlist.wishlist-added i {
            color: red !important;
        }

        /* Price Links */
        .price-link {
            display: block;
            padding: 10px 14px;
            border-radius: 8px;
            font-size: 0.95rem;
            color: #444;
            text-decoration: none;
            background: #f9f9f9;
            transition: all 0.25s ease;
        }

            .price-link:hover {
                background: #007bff;
                color: #fff;
            }

        /* ✅ Sidebar Styling */
        .sidebar-widget {
            background: #f9f9f9;
            border: 1px solid #eee;
            border-radius: 8px;
            padding: 14px;
            margin-bottom: 18px;
        }

        .widgettitle {
            font-size: 18px;
            font-weight: 600;
            margin-bottom: 10px;
        }

        .form-check {
            display: flex;
            align-items: center;
            margin-bottom: 6px;
        }

        .form-check-input {
            width: 18px;
            height: 18px;
            margin-right: 8px;
        }

        .form-check-input1 {
            width: 18px;
            height: 18px;
            margin-right: 8px;
        }
        /* ✅ Responsive Mobile Sidebar */
        @media (max-width: 991px) {
            #secondary {
                margin-top: 20px;
                width: 100%;
            }

            .sidebar-widget {
                padding: 12px;
            }

            .widgettitle {
                font-size: 16px;
            }
        }

        @media (max-width: 480px) {
            .form-check-label {
                font-size: 14px;
            }

            .sidebar-widget {
                padding: 10px;
            }
        }
        
    </style>


    <script src="https://ajax.googleapis.com/ajax/libs/jquery/3.6.0/jquery.min.js"></script>
    <script>
        function toggleWishlist(productId, elem) {
            $.ajax({
                type: "POST",
                url: "shopfullwidth.aspx/ToggleWishlist",
                data: JSON.stringify({ productId: productId }),
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: function (response) {
                    var icon = $(elem).find("i");
                    if (response.d === true) {
                        $(elem).addClass("wishlist-added");
                        icon.removeClass("far").addClass("fas");
                    } else {
                        $(elem).removeClass("wishlist-added");
                        icon.removeClass("fas").addClass("far");
                    }
                },
                error: function () {
                    alert("Error! Please try again.");
                }
            });
        }
        function toggleCart(productId, elem) {
            $.ajax({
                type: "POST",
                url: "shopfullwidth.aspx/ToggleCart",
                data: JSON.stringify({ productId: productId }),
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: function (response) {
                    var icon = $(elem).find("i");

                    if (response.d === true) {
                        $(elem).addClass("cart-added");
                        icon.removeClass("pe-7s-shopbag").addClass("fas fa-shopping-cart");
                    } else {
                        $(elem).removeClass("cart-added");
                        icon.removeClass("fas fa-shopping-cart").addClass("pe-7s-shopbag");
                    }
                },
                error: function () {
                    alert("Error! Please try again.");
                }
            });
        }

    </script>
    <script>
        $(document).on("change", ".categoryFilter", function () {
            var catId = $(this).val();
            window.location.href = "shopfullwidth.aspx?category=" + catId;
        });

        $(document).on("change", ".brandFilter", function () {
            var brandId = $(this).val();
            window.location.href = "shopfullwidth.aspx?brandcat=" + brandId;
        });
    </script>

</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">

    <!-- Breadcrumb -->
    <div class="breadcrumb-section bgc-offset mb-full">
        <div class="container">
            <div class="row">
                <div class="col-12">
                    <nav class="breadcrumb">
                        <a class="breadcrumb-item" href="index.aspx">Home</a>
                        <span class="breadcrumb-item active">Shop</span>
                    </nav>
                </div>
            </div>
        </div>
    </div>

    <!-- Main Wrapper -->
    <div id="content" class="main-content-wrapper">
        <div class="products-wrapper">
            <div class="container">
                <div class="row">

                    <!-- SIDEBAR -->
                    <div class="col-12 col-md-3 col-lg-3 mb-4 order-2 order-lg-1">

                        <aside class="w-100">

                            <!-- Categories -->
                            <div class="mb-3 p-3 border rounded bg-light">
                                <h5 class="fw-bold mb-3">Categories</h5>
                                <div>
                                    <asp:Repeater ID="rptCategories" runat="server">
                                        <ItemTemplate>
                                            <div class="form-check mb-2">
                                                <input type="checkbox" class="form-check-input categoryFilter"
                                                    value='<%# Eval("CategoryID") %>'
                                                    <%# Request.QueryString["category"] == Eval("CategoryID").ToString() ? "checked" : "" %> />

                                                <label class="form-check-label">
                                                    <%# Eval("CategoryName") %> (<%# Eval("ProductCount") %>)
                                                </label>
                                            </div>
                                        </ItemTemplate>
                                    </asp:Repeater>
                                </div>
                            </div>


                            <!-- Brand Categories -->
                            <div class="mb-3 p-3 border rounded bg-light">
                                <h5 class="fw-bold mb-3">Brand Categories</h5>
                                <div>
                                    <asp:Repeater ID="rptBrandcats" runat="server">
                                        <ItemTemplate>
                                            <div class="form-check mb-2">
                                                <input type="checkbox" class="form-check-input brandFilter"
                                                    value='<%# Eval("BrandcatID") %>'
                                                    <%# Request.QueryString["brandcat"] == Eval("BrandcatID").ToString() ? "checked" : "" %> />

                                                <label class="form-check-label"><%# Eval("BrandcatName") %></label>
                                            </div>
                                        </ItemTemplate>
                                    </asp:Repeater>
                                </div>
                            </div>


                            <div class="p-3 border rounded bg-light">
                                <h5 class="fw-bold mb-3">Price</h5>

                                <div class="d-flex flex-column gap-2 my-form1">

                                    <div class="form-check">
                                        <asp:CheckBox ID="chk500_1000" runat="server" CssClass="form-check-input1 "  AutoPostBack="true" OnCheckedChanged="PriceCheckBox_Changed" />
                                        <label for="chk500_1000">₹500 - ₹1,000</label>
                                    </div>

                                    <div class="form-check">
                                        <asp:CheckBox ID="chk1001_2000" runat="server" CssClass="form-check-input1" AutoPostBack="true" OnCheckedChanged="PriceCheckBox_Changed" />
                                        <label for="chk1001_2000" class="form-check-label">₹1,001 - ₹2,000</label>
                                    </div>

                                    <div class="form-check">
                                        <asp:CheckBox ID="chk2001_3000" runat="server" CssClass="form-check-input1" AutoPostBack="true" OnCheckedChanged="PriceCheckBox_Changed" />
                                        <label for="chk2001_3000" class="form-check-label">₹2,001 - ₹3,000</label>
                                    </div>

                                    <div class="form-check">
                                        <asp:CheckBox ID="chk3001_5000" runat="server" CssClass="form-check-input1" AutoPostBack="true" OnCheckedChanged="PriceCheckBox_Changed" />
                                        <label for="chk3001_5000" class="form-check-label">₹3,001 - ₹5,000</label>
                                    </div>

                                    <div class="form-check">
                                        <asp:CheckBox ID="chk5001_10000" runat="server" CssClass="form-check-input1" AutoPostBack="true" OnCheckedChanged="PriceCheckBox_Changed" />
                                        <label for="chk5001_10000" class="form-check-label">₹5,001 - ₹10,000</label>
                                    </div>

                                </div>
                            </div>


                        </aside>

                    </div>


                    <!-- PRODUCTS SECTION -->
                    <div class="col-12 col-md-9 col-lg-9 order-1 order-lg-2">
                        <div id="primary" class="site-main">
                            <div class="shop-wrapper">

                                <!-- Shop Toolbar -->
                                <div class="shop-toolbar">
                                    <div class="toolbar-inner d-flex justify-content-between align-items-center">
                                        <div class="product-view-mode">
                                            <ul role="tablist" class="nav shop-item-filter-list">
                                                <li role="presentation" class="active">
                                                    <a href="#grid" aria-controls="grid" role="tab" data-bs-toggle="tab" class="active show" aria-selected="true">
                                                        <i class="ion-md-grid"></i>
                                                    </a>
                                                </li>
                                                <li role="presentation">
                                                    <a href="#list" aria-controls="list" role="tab" data-bs-toggle="tab">
                                                        <i class="ion-md-list"></i>
                                                    </a>
                                                </li>
                                            </ul>
                                        </div>
                                        <div class="product-select-box">
                                            <div class="product-sort">
                                                <p>Sort By:</p>
                                                <asp:DropDownList ID="ddlSortBy" runat="server" AutoPostBack="true" CssClass="nice-select"
                                                    OnSelectedIndexChanged="ddlSortBy_SelectedIndexChanged">
                                                    <asp:ListItem Value="trending" Selected="True">Relevance</asp:ListItem>
                                                    <asp:ListItem Value="name-asc">Name (A - Z)</asp:ListItem>
                                                    <asp:ListItem Value="name-desc">Name (Z - A)</asp:ListItem>
                                                    <asp:ListItem Value="price-asc">Price (Low > High)</asp:ListItem>
                                                    <asp:ListItem Value="price-desc">Price (High > Low)</asp:ListItem>
                                                    <asp:ListItem Value="rating">Rating</asp:ListItem>
                                                    <asp:ListItem Value="new">Newest</asp:ListItem>
                                                </asp:DropDownList>
                                            </div>
                                        </div>
                                    </div>
                                </div>

                                <!-- Products Wrapper -->
                                <div class="shop-products-wrapper">
                                    <div class="tab-content">

                                        <!-- GRID VIEW -->
                                        <div id="grid" class="tab-pane anime-tab active show" role="tabpanel">
                                            <div class="row">
                                                <asp:Repeater ID="rptProducts" runat="server">
                                                    <ItemTemplate>
                                                        <article class="product-layout col-6 col-md-4">
                                                            <div class="product-thumb">
                                                                <div class="product-inner">
                                                                    <div class="product-image">

                                                                        <asp:Label ID="lblSale" runat="server"
                                                                            Text='<%# Eval("IsOnSale") != DBNull.Value && (bool)Eval("IsOnSale") ? "-20%" : "" %>'
                                                                            CssClass="label-product label-sale"
                                                                            Visible='<%# Eval("IsOnSale") != DBNull.Value && (bool)Eval("IsOnSale") %>'></asp:Label>

                                                                        <asp:Label ID="lblNew" runat="server"
                                                                            Text="New"
                                                                            CssClass="label-product label-new"
                                                                            Visible='<%# Eval("IsNew") != DBNull.Value && (bool)Eval("IsNew") %>'></asp:Label>

                                                                        <a href='<%# "singleproduct.aspx?id=" + Eval("ProductID") %>' target="_blank">
                                                                            <img src='<%# Eval("ImageURL") != DBNull.Value ? ResolveUrl("~/Admin/Uploads/Products/" + Eval("ImageURL")) : "" %>'
                                                                                alt='<%# Eval("ProductName") %>'
                                                                                title='<%# Eval("ProductName") %>' />
                                                                        </a>

                                                                        <div class="action-links">
                                                                            <a class='action-btn btn-cart <%# Eval("IsInCart") != DBNull.Value && (bool)Eval("IsInCart") ? "cart-added" : "" %>'
                                                                                href="javascript:void(0);"
                                                                                title="Add to Cart"
                                                                                onclick='toggleCart(<%# Eval("ProductID") %>, this)'>
                                                                                <i class='<%# Eval("IsInCart") != DBNull.Value && (bool)Eval("IsInCart") ? "fas fa-shopping-cart" : "pe-7s-shopbag" %>'></i>
                                                                            </a>


                                                                            <a class='action-btn btn-wishlist <%# Eval("IsInWishlist") != DBNull.Value && (bool)Eval("IsInWishlist") ? "wishlist-added" : "" %>'
                                                                                href="javascript:void(0);"
                                                                                title="Add to Wishlist"
                                                                                onclick='toggleWishlist(<%# Eval("ProductID") %>, this)'>
                                                                                <i class='<%# Eval("IsInWishlist") != DBNull.Value && (bool)Eval("IsInWishlist") ? "fas fa-heart" : "far fa-heart" %>'></i>
                                                                            </a>
                                                                        </div>
                                                                    </div>

                                                                    <div class="product-caption">
                                                                        <h4 class="product-name">
                                                                            <a href='<%# "singleproduct.aspx?id=" + Eval("ProductID") %>'><%# Eval("ProductName") %></a>
                                                                        </h4>
                                                                        <p class="product-price">
                                                                            <span class="price-old">₹ <%# Eval("OriginalPrice") %></span>
                                                                            <span class="price-new">₹ <%# Eval("DiscountedPrice") %></span>
                                                                        </p>
                                                                    </div>
                                                                </div>
                                                            </div>
                                                        </article>
                                                    </ItemTemplate>
                                                </asp:Repeater>
                                            </div>
                                        </div>

                                        <!-- LIST VIEW -->
                                        <div id="list" class="tab-pane anime-tab" role="tabpanel">
                                            <div class="row">
                                                <div class="col-12">
                                                    <asp:Repeater ID="rptProductsList" runat="server">
                                                        <ItemTemplate>
                                                            <article class="product-layout product-list">
                                                                <div class="product-thumb">
                                                                    <div class="product-inner d-flex align-items-center">
                                                                        <div class="product-image mb-4 mb-md-0 me-md-4 me-xl-5">
                                                                            <asp:Label ID="lblSale" runat="server"
                                                                                Text='<%# Eval("IsOnSale") != DBNull.Value && (bool)Eval("IsOnSale") ? "-20%" : "" %>'
                                                                                CssClass="label-product label-sale"
                                                                                Visible='<%# Eval("IsOnSale") != DBNull.Value && (bool)Eval("IsOnSale") %>'></asp:Label>

                                                                            <asp:Label ID="lblNew" runat="server"
                                                                                Text="New"
                                                                                CssClass="label-product label-new"
                                                                                Visible='<%# Eval("IsNew") != DBNull.Value && (bool)Eval("IsNew") %>'></asp:Label>

                                                                            <a href='<%# "single-product.aspx?id=" + Eval("ProductID") %>'>
                                                                                <img src='<%# Eval("ImageURL") != DBNull.Value ? ResolveUrl("~/Admin/Uploads/Products/" + Eval("ImageURL")) : "" %>'
                                                                                    alt='<%# Eval("ProductName") %>'
                                                                                    title='<%# Eval("ProductName") %>' />
                                                                            </a>
                                                                        </div>
                                                                        <div class="product-caption flex-grow-1">
                                                                            <h4 class="product-name"><a href='<%# "single-product.aspx?id=" + Eval("ProductID") %>'><%# Eval("ProductName") %></a></h4>
                                                                            <p class="product-price">
                                                                                <span class="price-old">₹ <%# Eval("OriginalPrice") %></span>
                                                                                <span class="price-new">₹ <%# Eval("DiscountedPrice") %></span>
                                                                            </p>
                                                                            <p><%# Eval("Description") %></p>
                                                                        </div>
                                                                    </div>
                                                                </div>
                                                            </article>
                                                        </ItemTemplate>
                                                    </asp:Repeater>
                                                </div>
                                            </div>
                                        </div>

                                    </div>
                                </div>
                                <!-- End Products Wrapper -->

                                <!-- Pagination Section -->
                                <div class="shop-pagination text-center mt-4">
                                    <ul class="pagination justify-content-center">
                                        <asp:Repeater ID="rptPager" runat="server" OnItemCommand="rptPager_ItemCommand">
                                            <ItemTemplate>
                                                <li class='page-item <%# Eval("CssClass") %>'>
                                                    <asp:LinkButton ID="lnkPage" runat="server"
                                                        CommandName="ChangePage"
                                                        CommandArgument='<%# Eval("PageNumber") %>'
                                                        CssClass="page-link">
                        <%# Eval("Text") %>
                                                    </asp:LinkButton>
                                                </li>
                                            </ItemTemplate>
                                        </asp:Repeater>
                                    </ul>
                                </div>

                                <!-- End Pagination -->


                            </div>
                        </div>
                    </div>

                </div>
            </div>
        </div>
    </div>
</asp:Content>
