<%@ Page Title="About Us" Language="C#" MasterPageFile="~/MasterPage.master" AutoEventWireup="true" CodeFile="about.aspx.cs" Inherits="_About" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
    <div class="breadcrumb-section bgc-offset mb-full">
        <div class="container">
            <div class="row">
                <div class="col-12 col-sm-12 col-md-12">
                    <nav class="breadcrumb">
                        <a class="breadcrumb-item" href="index.aspx">Home</a>
                        <span class="breadcrumb-item active">About Us</span>
                    </nav>
                </div>
            </div>
            <!-- end of row -->
        </div>
        <!-- end of container -->
    </div>
    <div id="content" class="main-content-wrapper page-about">

        <!-- Start of About US Section -->
        <section class="about-section">
            <div class="container">
                <div class="row align-items-center">
                    <div class="col-12 col-sm-12 col-md-7 col-lg-6">
                        <div class="content-wrapper">
                            <div class="section-title left-aligned">
                                <h2>Welcome To Lorenzo Store!</h2>
                            </div>
                            <p class="lead">Step into comfort and style with our premium footwear collection, crafted to deliver the perfect blend of fashion, durability, and performance. Our store is designed to help you discover shoes that not only elevate your look but also support your active lifestyle.</p>
                            <p>From casual sneakers and sporty trainers to elegant formal footwear and trendy sandals, we bring you top-quality footwear for every occasion. Our platform ensures a smooth and enjoyable shopping experience, helping you find the right pair with ease and confidence.</p>
                            <a class="default-btn" target="_blank" href="shopfullwidth.aspx">Shop now!</a>
                        </div>
                    </div>
                    <div class="col-12 col-sm-12 col-md-5 col-lg-6">
                        <div class="overview-img text-center">
                            <a href="shopfullwidth.aspx">
                                <img src="assets/images/about/about.jpg" alt="About Us">
                            </a>
                        </div>
                    </div>
                </div>
                <!-- end of row -->
            </div>
            <!-- end of container -->
        </section>
        <!-- End of About US Section -->

        <!-- Start of Team Section -->
        <section class="team-section pt-full pb-half bgc-offset">
            <div class="container">
                <div class="row">
                    <div class="col-12">
                        <div class="section-title">
                            <h2>Lorenzo Team Members</h2>
                        </div>
                    </div>
                </div>

                <div class="row">
                    <asp:Repeater ID="rptTeam" runat="server">
                        <ItemTemplate>
                            <div class="col-6 col-sm-6 col-md-6 col-lg-3">
                                <div class="team-wrapper">
                                    <div class="team-media">
                                        <a href="#">
                                            <img src='<%# ResolveUrl("~/Admin/Uploads/Team/" + Eval("ImageUrl")) %>'
                                                alt="Team Image" class="img-fluid" />
                                        </a>
                                        <div class="team-socials">
                                            <div class="chain-animation">
                                                <a class="bg-facebook" href='<%# Eval("Facebook") %>' target="_blank">
                                                    <i class="fab fa-facebook"></i>
                                                </a>
                                            </div>
                                            <div class="chain-animation">
                                                <a class="bg-twitter" href='<%# Eval("Twitter") %>' target="_blank">
                                                    <i class="fab fa-twitter"></i>
                                                </a>
                                            </div>
                                            <div class="chain-animation">
                                                <a class="bg-gplus" href='<%# Eval("GooglePlus") %>' target="_blank">
                                                    <i class="fab fa-google-plus"></i>
                                                </a>
                                            </div>
                                        </div>
                                    </div>
                                    <div class="team-content">
                                        <h4><%# Eval("MainTitle") %></h4>
                                        <span><%# Eval("SubTitle") %></span>
                                    </div>
                                </div>
                            </div>
                        </ItemTemplate>
                    </asp:Repeater>
                </div>
            </div>
        </section>
        <!-- End of Team Section -->

        <!-- Start of Testimonial Section -->
        <section class="testimonial-section">
            <div class="container">
                <div class="row">
                    <div class="col-12 col-sm-12 col-md-10 offset-md-1 col-lg-8 offset-lg-2 position-relative">
                        <div class="testimonial-container">

                            <!-- Slides -->
                            <div class="swiper-wrapper">
                                <asp:Repeater ID="rptTestimonials" runat="server">
                                    <ItemTemplate>
                                        <div class="swiper-slide">
                                            <div class="testimonial-media" data-swiper-parallax="-100">
                                                <img src='<%# ResolveUrl(Eval("ClientImage").ToString()) %>' alt='<%# Eval("ClientName") %>' />
                                            </div>
                                            <div class="testimonial-content" data-swiper-parallax="-500">
                                                <p><%# Eval("Feedback") %></p>
                                                <div class="client-meta" data-swiper-parallax="-300">
                                                    <h3 class="client-name"><%# Eval("ClientName") %></h3>
                                                </div>
                                            </div>
                                        </div>
                                    </ItemTemplate>
                                </asp:Repeater>
                            </div>
                            <!-- end of swiper-wrapper -->

                            <!-- Pagination -->
                            <div class="swiper-pagination-testimonial"></div>
                        </div>
                        <!-- end of testimonial-container -->
                    </div>
                </div>
                <!-- end of row -->
            </div>
            <!-- end of container -->
        </section>

        <!-- End of Testimonial Section -->

        <!-- Start of Banner Section -->
        <div class="banner-section mb-half">
            <div class="container">
                <div class="row">
                    <asp:Repeater ID="rptAbout" runat="server">
                        <ItemTemplate>
                            <div class="col-12 col-sm-12 col-md-6 col-lg-6">
                                <div class="promo-banner hover-effect-1">
                                    <a href="#">
                                        <img src='<%# ResolveUrl(Eval("AboutLogo").ToString()) %>'
                                            alt='<%# Eval("AboutName") %>' class="img-fluid" />
                                    </a>
                                </div>
                            </div>
                        </ItemTemplate>
                    </asp:Repeater>
                </div>
            </div>
        </div>

        <!-- End of Banner Section -->

        <!-- Start of Client Section -->
        <div class="client-section mb-full">
            <div class="container">
                <div class="row">
                    <div class="col-12 col-sm-12 col-md-12">
                        <div class="clients element-carousel"
                            data-visible-slide="5"
                            data-visible-xl-slide="5"
                            data-visible-lg-slide="5"
                            data-visible-md-slide="4"
                            data-visible-sm-slide="3"
                            data-visible-xs-slide="2"
                            data-loop="true"
                            data-autoplay-delay="3000"
                            data-space-between="0"
                            data-effect="slide">

                            <!-- Slides -->
                            <div class="swiper-wrapper">
                                <asp:Repeater ID="rptBrands" runat="server">
                                    <ItemTemplate>
                                        <div class="item-brand swiper-slide">
                                            <img src='<%# Eval("BrandLogo") %>' alt='<%# Eval("BrandName") %>' />
                                        </div>
                                    </ItemTemplate>
                                </asp:Repeater>
                            </div>
                        </div>
                        <!-- end of element-carousel -->
                    </div>
                    <!-- end of col -->
                </div>
                <!-- end of row -->
            </div>
            <!-- end of container -->
        </div>

        <!-- End of Client Section -->

<!-- Start of Newsletter Section -->
<section class="newsletter-section vpadding bgc-offset mb0">
    <div class="container">
        <div class="row align-items-center">

            <!-- Left Text -->
            <div class="col-12 col-lg-8 mb-4 mb-lg-0">
                <div class="newsletter-title">
                    <h6>Stay in Style</h6>
                    <h3>Join our fashion circle & get first access to new arrivals,
                        exclusive offers & trend updates — straight to your inbox ✨
                    </h3>
                </div>
            </div>

            <!-- Right Email Form -->
            <div class="col-12 col-lg-4">
                <div id="Form1" runat="server" class="newsletter-form d-flex flex-column flex-sm-row gap-2">
                    <asp:TextBox ID="txtNewsletterEmail" runat="server" CssClass="newsletter-input"
                        placeholder="Enter your email address" TextMode="Email"></asp:TextBox>

                    <asp:Button ID="btnSubscribe" runat="server" Text="Subscribe"
                        CssClass="newsletter-btn" OnClick="btnSubscribe_Click" />
                </div>

                <asp:Label ID="lblNewsletterMsg" runat="server" Text=""
                    Style="margin-top: 10px; display: block;"></asp:Label>
            </div>

        </div>
    </div>
</section>

<style>
    .newsletter-section .newsletter-title h3 {
        margin:0px;
        margin-top:10px;
    }
.newsletter-section h6 {
    font-weight: 700;
    font-size: 16px;
    text-transform: uppercase;
    color: #000;
    margin-bottom: 8px;
    letter-spacing: 1px;
}

.newsletter-section h3 {
    font-size: 20px;
    line-height: 1.6;
    color: #444;
    margin-top: 10px;
}

/* Separate input and button */
.newsletter-form {
    display: flex;
    flex-direction: column;
}

.newsletter-input {
    flex: 1;
    padding: 12px 20px;
    border-radius: 50px;
    border: 1px solid #ddd;
    font-size: 15px;
    outline: none;
    transition: 0.3s;
    margin-bottom: 10px;
}

.newsletter-input:focus {
    border-color: #000;
    box-shadow: 0 4px 12px rgba(0,0,0,0.08);
}

/* Button */
.newsletter-btn {
    padding: 12px 25px;
    background: #000 !important;
    color: #fff !important;
    border-radius: 50px;
    font-weight: 600;
    cursor: pointer;
    border: none;
    transition: 0.3s;
}

.newsletter-btn:hover {
    background: #333;
}

/* Responsive: make them side by side on larger screens */
@media (min-width: 576px) {
    .newsletter-form {
        flex-direction: row;
        gap: 10px;
    }

    .newsletter-input {
        margin-bottom: 0;
    }
}
</style>



        <!-- End of Newsletter Section -->
    </div>
</asp:Content>

