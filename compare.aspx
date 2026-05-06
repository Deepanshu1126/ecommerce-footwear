<%@ Page Title="" Language="C#" MasterPageFile="~/MasterPage.master" AutoEventWireup="true" CodeFile="compare.aspx.cs" Inherits="_compare" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
           <div class="breadcrumb-section bgc-offset mb-full">
            <div class="container">
                <div class="row">
                    <div class="col-12 col-sm-12 col-md-12">
                        <nav class="breadcrumb">
                            <a class="breadcrumb-item" href="index.aspx">Home</a>
                            <span class="breadcrumb-item active">Product Comparison</span>
                        </nav>
                    </div>
                </div> <!-- end of row -->
            </div> <!-- end of container -->
        </div>
           <div id="content" class="main-content-wrapper">
            
            <!-- Start of Comparison Wrapper -->
            <div class="comparison-wrapper">
                <div class="container">
                    <div class="row">
                        <div class="col-12 col-sm-12 col-md-12 col-lg-12">
                            <div id="primary" class="site-main">
                                <div class="comparison">
                                    <div class="row">
                                        <div class="col-12 col-sm-12 col-md-12 col-lg-12">
                                            <div class="section-title">
                                                <h2>Product Comparison</h2>
                                            </div>

                                                <div class="table-responsive">
                                                    <table class="table table-bordered">
                                                        <thead>
                                                            <tr>
                                                                <td colspan="4"><strong>Product Details</strong></td>
                                                            </tr>
                                                        </thead>
                                                        <tbody>
                                                            <tr>
                                                                <td class="product-title">Product</td>
                                                                <td><a href="single-product.aspx"><strong>Compete Track Tote</strong></a></td>
                                                                <td><a href="single-product.aspx"><strong>Rival Field Messenger 6</strong></a></td>
                                                                <td><a href="single-product.aspx"><strong>Fusion Backpack</strong></a></td>
                                                            </tr>
                                                            <tr>
                                                                <td class="product-title">Image</td>
                                                                <td> <img src="assets/images/products/new/product-1.jpg" alt="Compete Track Tote" title="Compete Track Tote" class="img-thumbnail"> </td>
                                                                <td> <img src="assets/images/products/new/product-3.jpg" alt="Rival Field Messenger 6" title="Rival Field Messenger 6" class="img-thumbnail"> </td>
                                                                <td> <img src="assets/images/products/new/product-2.jpg" alt="Fusion Backpack" title="Fusion Backpack" class="img-thumbnail"> </td>
                                                            </tr>
                                                            <tr>
                                                                <td class="product-title">Price</td>
                                                                <td> <del>$420.00</del> <span>$150.00</span></td>
                                                                <td> <del>$320.00</del> <span>$180.00</span></td>
                                                                <td> <del>$430.00</del> <span>$100.00</span></td>
                                                            </tr>
                                                            <tr>
                                                                <td class="product-title">Model</td>
                                                                <td>2</td>
                                                                <td>3</td>
                                                                <td>4</td>
                                                            </tr>
                                                            <tr>
                                                                <td class="product-title">Brands</td>
                                                                <td><a href="#">Studio Design</a></td>
                                                                <td><a href="#">Graphic Corner</a></td>
                                                                <td><a href="#">Graphic Corner</a></td>
                                                            </tr>
                                                            <tr>
                                                                <td class="product-title">Availability</td>
                                                                <td>In Stock</td>
                                                                <td>In Stock</td>
                                                                <td>In Stock</td>
                                                            </tr>
                                                            <tr>
                                                                <td class="product-title">Rating</td>
                                                                <td>
                                                                    <div class="product-ratings d-flex justify-content-center mb-2">
                                                                        <ul class="rating d-flex">
                                                                            <li><i class="ion ion-md-star-outline"></i></li>
                                                                            <li><i class="ion ion-md-star-outline"></i></li>
                                                                            <li><i class="ion ion-md-star-outline disabled"></i></li>
                                                                            <li><i class="ion ion-md-star-outline disabled"></i></li>
                                                                            <li><i class="ion ion-md-star-outline disabled"></i></li>
                                                                        </ul>
                                                                    </div>
                                                                    <span>Based on 1 reviews.</span>
                                                                </td>
                                                                <td>
                                                                    <div class="product-ratings d-flex justify-content-center mb-2">
                                                                        <ul class="rating d-flex">
                                                                            <li><i class="ion ion-md-star-outline"></i></li>
                                                                            <li><i class="ion ion-md-star-outline"></i></li>
                                                                            <li><i class="ion ion-md-star-outline"></i></li>
                                                                            <li><i class="ion ion-md-star-outline"></i></li>
                                                                            <li><i class="ion ion-md-star-outline disabled"></i></li>
                                                                        </ul>
                                                                    </div>
                                                                    <span>Based on 3 reviews.</span>
                                                                </td>
                                                                <td>
                                                                    <div class="product-ratings d-flex justify-content-center mb-2">
                                                                        <ul class="rating d-flex">
                                                                            <li><i class="ion ion-md-star-outline"></i></li>
                                                                            <li><i class="ion ion-md-star-outline"></i></li>
                                                                            <li><i class="ion ion-md-star-outline"></i></li>
                                                                            <li><i class="ion ion-md-star-outline"></i></li>
                                                                            <li><i class="ion ion-md-star-outline"></i></li>
                                                                        </ul>
                                                                    </div>
                                                                    <span>Based on 10 reviews.</span>
                                                                </td>
                                                            </tr>
                                                            <tr>
                                                                <td class="product-title">Summary</td>
                                                                <td class="description">Nunc facilisis sagittis ullamcorper. Proin lectus ipsum, gravida et mattis vulputate, tristique ut lectus. Sed et lorem nunc. Vestibulum ante ipsum primis in faucibus orci luctus et ultrices posuere cubilia Curae; Aenean eleifend ..</td>
                                                                <td class="description">Nunc facilisis sagittis ullamcorper. Proin lectus ipsum, gravida et mattis vulputate, tristique ut lectus. Sed et lorem nunc. Vestibulum ante ipsum primis in faucibus orci luctus et ultrices posuere cubilia Curae; Aenean eleifend ...</td>
                                                                <td class="description">Nunc facilisis sagittis ullamcorper. Proin lectus ipsum, gravida et mattis vulputate, tristique ut lectus. Sed et lorem nunc. Vestibulum ante ipsum primis in faucibus orci luctus et ultrices posuere cubilia Curae; Aenean eleifend ..</td>
                                                            </tr>
                                                            <tr>
                                                                <td class="product-title">Weight</td>
                                                                <td>0.90kg</td>
                                                                <td>1.00kg</td>
                                                                <td>146.40g</td>
                                                            </tr>
                                                            <tr>
                                                                <td class="product-title">Dimensions (L x W x H)</td>
                                                                <td>0.00cm x 0.00cm x 0.00cm</td>
                                                                <td>0.00cm x 0.00cm x 0.00cm</td>
                                                                <td>0.00cm x 0.00cm x 0.00cm</td>
                                                            </tr>
                                                            <tr>
                                                                <td class="product-title">Actions</td>
                                                                <td>
                                                                    <a href="cart.aspx" class="btn btn-secondary mb-2 mb-xl-0 me-xl-2">Add to Cart</a>
                                                                    <a href="#" class="btn btn-secondary">Remove</a>
                                                                </td>
                                                                <td>
                                                                    <a href="cart.aspx" class="btn btn-secondary mb-2 mb-xl-0 me-xl-2">Add to Cart</a>
                                                                    <a href="#" class="btn btn-secondary">Remove</a>
                                                                </td>
                                                                <td>
                                                                    <a href="cart.aspx" class="btn btn-secondary mb-2 mb-xl-0 me-xl-2">Add to Cart</a>
                                                                    <a href="#" class="btn btn-secondary">Remove</a>
                                                                </td>
                                                            </tr>
                                                        </tbody>
                                                    </table>
                                                </div>
                                        </div>
                                    </div>
                                </div> <!-- end of comparison -->
                            </div> <!-- end of #primary -->
                        </div>
                    </div> <!-- end of row -->
                </div> <!-- end of container -->
            </div>
            <!-- End of Comparison Wrapper -->
        </div>
</asp:Content>

