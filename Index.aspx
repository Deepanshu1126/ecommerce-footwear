<%@ Page Title="Home" Language="C#" MasterPageFile="~/MasterPage.master" AutoEventWireup="true" CodeFile="Index.aspx.cs" Inherits="_Index" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">

    
<style>
    :root {
      --red: #e63946;
      --bg: #fdfdfd;
      --text: #1d1d1f;
      --text-light: #555;
      --border: #eee;
    }




    .section-subtitle {
      font-size: 1rem;
      color: var(--text-light);
      max-width: 600px;
      margin: 0 auto 50px;
    }

    .features-grid {
      display: grid;
      grid-template-columns: 1fr auto 1fr;
      gap: 40px;
      align-items: center;
    }

    .feature-list {
      display: flex;
      flex-direction: column;
      gap: 28px;
    }

    .feature-item {
      display: flex;
      align-items: center;
      gap: 16px;
      text-align: left;
    }

    .feature-item.right {
      flex-direction: row-reverse;
      text-align: right;
    }

    .feature-icon {
      width: 56px;
      height: 56px;
      border: 2px solid var(--red);
      border-radius: 50%;
      display: flex;
      align-items: center;
      justify-content: center;
      flex-shrink: 0;
      background: white;
    }

    .feature-icon i {
      font-size: 22px;
      color: var(--red);
    }

    .feature-content h4 {
      font-size: 1.1rem;
      font-weight: 600;
      margin-bottom: 4px;
    }

    .feature-content p {
      font-size: 0.92rem;
      color: var(--text-light);
    }

    .center-image {
      max-width: 360px;
      width: 100%;
      border-radius: 12px;
      box-shadow: 0 8px 25px rgba(0, 0, 0, 0.08);
    }

    /* Responsive */
    @media (max-width: 992px) {
      .features-grid {
        grid-template-columns: 1fr;
        text-align: center;
      }
      .feature-item,
      .feature-item.right {
        flex-direction: row;
        text-align: left;
      }
      .center-image {
        order: -1;
        margin-bottom: 30px;
      }
    }

    @media (max-width: 576px) {
      .section-title { font-size: 1.8rem; }
      .feature-icon { width: 48px; height: 48px; }
      .feature-icon i { font-size: 20px; }
      .features-section { padding: 60px 0; }
    }
  </style>

<style>
    .section-title .subtitle {
        color: #555;
        text-align: center;
        max-width: 600px;
        margin: 0 auto 30px;
        font-size: 1rem;
    }

    /* ===============================
       SLIDER SECTION
    =============================== */
    .primary-slider-section {
        position: relative;
        overflow: hidden;
        width: 100%;
    }

    #primary_slider {
        width: 100%;
        height: 100%;
    }

    .swiper-slide img {
        width: 100%;
        height: 600px;
        object-fit: cover;
    }

    .slide-content-wrapper {
        text-align: center;
        color: #fff;
    }

    .slide-content .promo-title {
        font-size: 1.2rem;
        font-weight: 500;
    }

    .slide-content .main-title {
        font-size: 3rem;
        font-weight: 700;
        margin: 10px 0;
    }

    .slide-content .subtitle {
        font-size: 1.1rem;
        margin-bottom: 20px;
    }

    .slide-button a.text-btn {
        background: #B22222;
        color: #fff;
        padding: 10px 24px;
        border-radius: 6px;
        text-decoration: none;
        transition: 0.3s;
    }

        .slide-button a.text-btn:hover {
            background: #8b1a1a;
        }

    /* Swiper Arrows */
    .swiper-arrow {
        position: absolute;
        top: 50%;
        transform: translateY(-50%);
        z-index: 10;
        background: rgba(0, 0, 0, 0.4);
        color: #fff;
        font-size: 22px;
        width: 45px;
        height: 45px;
        border-radius: 50%;
        display: flex;
        align-items: center;
        justify-content: center;
        cursor: pointer;
        transition: 0.3s;
    }

        .swiper-arrow:hover {
            background: rgba(0, 0, 0, 0.6);
        }

        .swiper-arrow.next {
            right: 15px;
        }

        .swiper-arrow.prev {
            left: 15px;
        }

    .swiper-pagination {
        bottom: 20px !important;
    }

    @media (max-width: 992px) {
        .swiper-slide img {
            height: 480px;
        }

        .slide-content .main-title {
            font-size: 2.2rem;
        }
    }

    @media (max-width: 768px) {
        .swiper-slide img {
            height: 400px;
        }

        .slide-content .main-title {
            font-size: 1.8rem;
        }

        .swiper-arrow {
            width: 36px;
            height: 36px;
            font-size: 18px;
        }
    }

    @media (max-width: 576px) {
        .swiper-slide img {
            height: 320px;
        }

        .slide-content .main-title {
            font-size: 1.5rem;
        }

        .swiper-arrow {
            display: none;
        }
    }

    /* ===============================
       BANNER SECTION
    =============================== */
    .banner-section {
        padding: 40px 0;
    }

    .promo-banner {
        border-radius: 10px;
        overflow: hidden;
        transition: 0.3s ease;
    }

        .promo-banner:hover {
            transform: scale(1.03);
            box-shadow: 0 4px 18px rgba(0, 0, 0, 0.1);
        }

    /* ===============================
       NEW ARRIVALS SECTION
    =============================== */


    .product-layout {
        text-align: center;
        background: #fff;
        border-radius: 10px;
        transition: 0.3s;
        margin-bottom: 30px;
        box-shadow: 0 4px 15px rgba(0,0,0,0.05);
    }

        .product-layout:hover {
            transform: translateY(-5px);
        }

    .product-image img {
        width: 100%;
        border-radius: 10px 10px 0 0;
        object-fit: cover;
    }

    .product-caption {
        padding: 15px;
    }


    .product-price {
        font-size: 1rem;
        margin-top: 8px;
    }

    .price-old {
        text-decoration: line-through;
        color: #777;
        margin-right: 6px;
    }

    .price-new {
        color: #B22222;
        font-weight: 600;
    }

    /* ===============================
       BLOG SECTION
    =============================== */

    .blog-header {
        text-align: center;
        margin-bottom: 40px;
    }

    .blog-title-main {
        font-size: 2rem;
        font-weight: 700;
        text-transform: uppercase;
        color: #111;
    }

    .blog-subtitle {
        color: #555;
        max-width: 500px;
        margin: 10px auto;
        font-size: 1rem;
    }

    .blog-slider .swiper-wrapper {
        padding-bottom: 40px;
    }

    .blog-slider .swiper-slide {
        display: flex;
        justify-content: center;
        width: 33%;
    }

    .blog-card {
        width: 100%;
        max-width: 330px;
        border-radius: 16px;
        overflow: hidden;
        background: #fff;
        box-shadow: 0 4px 18px rgba(0,0,0,0.08);
        transition: 0.3s;
        display: flex;
        flex-direction: column;
    }

        .blog-card:hover {
            transform: translateY(-6px);
        }

    .blog-card-image img {
        width: 100%;
        height: 220px;
        object-fit: cover;
    }

    .blog-card-image {
        position: relative; /* ✅ Added this so .blog-badge positions correctly inside */
        overflow: hidden;
    }

    .blog-badge {
        position: absolute;
        bottom: 15px;
        left: 15px;
        background: #B22222;
        color: #fff;
        font-size: 13px;
        padding: 6px 14px;
        border-radius: 6px;
        letter-spacing: 0.3px;
        font-weight: 500;
        box-shadow: 0 3px 8px rgba(0, 0, 0, 0.2); /* ✅ subtle depth */
        transition: 0.3s ease;
    }

        .blog-badge:hover {
            background: #8B0000; /* ✅ Slightly darker red on hover */
        }

    .blog-card-body {
        padding: 20px;
        display: flex;
        flex-direction: column;
        flex-grow: 1;
    }

    .blog-card-title {
        font-weight: 600;
        font-size: 1.1rem;
        color: #111;
        text-decoration: none;
    }



    .blog-card-text {
        font-size: 0.9rem;
        color: #666;
        margin: 10px 0 16px;
        line-height: 1.5;
    }

    .blog-card-meta {
        font-size: 0.78rem;
        color: #777;
        display: flex;
        gap: 5px;
    }

    .blog-card-btn {
        font-size: 0.9rem;
        font-weight: 600;
        text-decoration: none;
        color: #B22222;
        margin-top: auto;
    }

        .blog-card-btn:hover {
            text-decoration: underline;
        }

    @media (max-width: 992px) {
        .blog-slider .swiper-slide {
            width: 45%;
        }
    }

    @media (max-width: 768px) {
        .blog-slider .swiper-slide {
            width: 65%;
        }
    }

    @media (max-width: 576px) {
        .blog-slider .swiper-slide {
            width: 85%;
        }
    }

    /* ===============================
       CLIENT SECTION
    =============================== */
    .client-section {
        background: #fff;
        padding: 60px 0;
    }

        .client-section h3 {
            text-align: center;
            font-weight: 600;
            font-size: 1.8rem;
            color: #111;
            margin-bottom: 40px;
        }

    .clients {
        position: relative;
        width: 100%;
    }

    .item-brand {
        display: flex;
        align-items: center;
        justify-content: center;
        padding: 20px 15px;
        opacity: 0.8;
        transition: 0.3s ease;
    }

        .item-brand:hover {
            transform: scale(1.05);
            opacity: 1;
        }

        .item-brand img {
            max-width: 140px;
            max-height: 70px;
            object-fit: contain;
            filter: grayscale(100%);
            transition: 0.3s;
        }

            .item-brand img:hover {
                filter: grayscale(0%);
            }

    @media (max-width: 768px) {
        .item-brand img {
            max-width: 100px;
        }
    }

    .blog-slider::-webkit-scrollbar {
        display: none;
    }
</style>
      
<style>
        .stores-section {
            max-width: 1200px;
            margin: 0 auto;
            padding: 0 20px;
        }

        .store-title {
            font-size: 42px;
            font-weight: 700;
            letter-spacing: 3px;
            margin-bottom: 50px;
            color: #1a1a1a;
            position: relative;
            display: inline-block;
            animation: fadeDown 0.8s ease-in-out;
        }

            .store-title::after {
                content: '';
                position: absolute;
                bottom: -10px;
                left: 50%;
                transform: translateX(-50%);
                width: 80px;
                height: 3px;
                background: #000;
            }

        .carousel {
            position: relative;
            overflow: visible;
        }

        .carousel-inner {
            border-radius: 20px;
            overflow: hidden;
            box-shadow: 0 15px 50px rgba(0, 0, 0, 0.2);
        }

        .carousel-item {
            transition: transform 0.6s ease-in-out, opacity 0.6s ease-in-out;
        }

        .store-card {
            position: relative;
            height: 500px;
            overflow: hidden;
        }

        .store-img {
            width: 100%;
            height: 100%;
            object-fit: cover;
            transition: transform 0.8s ease;
        }

        .carousel-item.active .store-img {
            transform: scale(1.05);
        }


        .carousel-item.active .store-overlay {
            transform: translateY(0);
            opacity: 1;
        }

        .city-name {
            color: #ffffff;
            font-size: 36px;
            font-weight: 700;
            letter-spacing: 4px;
            text-transform: uppercase;
            margin: 0;
            text-shadow: 2px 2px 10px rgba(0, 0, 0, 0.5);
        }
        /* Carousel Controls */
        /* Carousel Controls - Outside Banner, No Background */
        .carousel-control-prev,
        .carousel-control-next {
            width: 50px;
            height: 50px;
            top: 50%;
            transform: translateY(-50%);
            opacity: 0.8;
            transition: all 0.3s ease;
            z-index: 10;
        }

        /* Position arrows outside the carousel */
        .carousel-control-prev {
            left: -70px; /* Banner ke bahar */
        }

        .carousel-control-next {
            right: -70px; /* Banner ke bahar */
        }

            /* Hover effect */
            .carousel-control-prev:hover,
            .carousel-control-next:hover {
                opacity: 1;
                transform: translateY(-50%) scale(1.1);
            }

        /* Icons - Clean, No Background, Only Arrow */
        .carousel-control-prev-icon,
        .carousel-control-next-icon {
            background: none !important;
            background-image: none !important;
            width: 100%;
            height: 100%;
            position: relative;
        }

            /* Custom Arrow using ::before */
            .carousel-control-prev-icon::before,
            .carousel-control-next-icon::before {
                content: '';
                position: absolute;
                top: 50%;
                left: 50%;
                width: 16px;
                height: 16px;
                border: solid #fff;
                border-width: 0 0 3px 3px;
                transform: translate(-50%, -50%) rotate(45deg);
                transition: border-color 0.3s ease;
            }

            .carousel-control-next-icon::before {
                border-width: 3px 3px 0 0;
                transform: translate(-50%, -50%) rotate(45deg);
            }

        /* Hover color change */
        .carousel-control-prev:hover .carousel-control-prev-icon::before,
        .carousel-control-next:hover .carousel-control-next-icon::before {
            border-color: #ffd700; /* Gold accent on hover */
        }

        /* Responsive: Mobile pe arrows hide ya chhote kar do */
        @media (max-width: 768px) {
            .carousel-control-prev,
            .carousel-control-next {
                width: 40px;
                height: 40px;
                opacity: 0.6;
            }

            .carousel-control-prev {
                left: -50px;
            }

            .carousel-control-next {
                right: -50px;
            }
        }

        @media (max-width: 576px) {
            .carousel-control-prev,
            .carousel-control-next {
                display: none; /* Mobile pe arrows hide kar do */
            }
        }
        /* Indicators */
        .carousel-indicators {
            bottom: 15px;
        }

            .carousel-indicators button {
                width: 10px;
                height: 10px;
                border-radius: 50%;
                border: 1px solid #fff;
                opacity: 0.5;
                transition: 0.3s;
            }

                .carousel-indicators button.active {
                    opacity: 1;
                }

        /* Dimming effect for non-active slides */
        .carousel-item:not(.active) .store-card::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            right: 0;
            bottom: 0;
            background: rgba(0, 0, 0, 0.4);
            z-index: 1;
            pointer-events: none;
        }

        @keyframes fadeDown {
            from {
                opacity: 0;
                transform: translateY(-30px);
            }

            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        /* Responsive Design */
        @media (max-width: 992px) {
            .carousel-control-prev {
                left: 10px;
            }

            .carousel-control-next {
                right: 10px;
            }
        }

        @media (max-width: 768px) {
            .store-title {
                font-size: 32px;
                letter-spacing: 2px;
                margin-bottom: 30px;
            }

            .store-card {
                height: 350px;
            }

            .city-name {
                font-size: 26px;
                letter-spacing: 2px;
            }

            .carousel-control-prev-icon,
            .carousel-control-next-icon {
                width: 40px;
                height: 40px;
                padding: 10px;
            }

            .carousel-control-prev,
            .carousel-control-next {
                width: 40px;
                height: 40px;
            }
        }

        @media (max-width: 576px) {
            .store-title {
                font-size: 28px;
                margin-bottom: 25px;
            }

            .store-card {
                height: 280px;
            }

            .city-name {
                font-size: 22px;
                letter-spacing: 1.5px;
            }

            .store-overlay {
                padding: 40px 20px 20px;
            }
        }
    </style>
    
<style>
        .banner-section {
    position: relative;
    width: 100%;
    height: 80vh; /* Adjust the height as needed */
    overflow: hidden;
}

.banner-image {
    position: absolute;
    top: 0;
    left: 0;
    width: 100%;
    height: 100%;
    object-fit: cover; /* ensures full coverage without stretching */
}

.banner-overlay {
    position: absolute;
    top: 0;
    left: 0;
    width: 100%;
    height: 100%;
    background: rgba(0, 0, 0, 0.5); /* dark overlay for readability */
    z-index: 1;
}

.banner-content {
    position: relative;
    z-index: 2;
    color: #fff;
    top: 50%;
    transform: translateY(-50%);
    width: 100%;
}

.banner-title {
    font-size: 3rem;
    font-weight: 700;
    text-transform: uppercase;
    letter-spacing: 2px;
    color:white;
}

.banner-subtitle {
    font-size: 1.2rem;
    margin-top: 10px;
    color: #f8f9fa;
}

.btn-danger {
    background-color: #B22222;
    border-color: #B22222;
    border-radius: 30px;
    padding: 10px 25px;
    font-weight: 500;
    transition: all 0.3s ease;
}

.btn-danger:hover {
    background-color: #8B0000;
}

    </style>

<style>
/* Store container */
.store-card {
    position: relative;
    overflow: hidden;
    border-radius: 10px;
}

/* Store image */
.store-img {
    width: 100%;
    height: 400px;
    object-fit: cover;
    border-radius: 10px;
}

/* Overlay with city name */
.store-overlay {
    position: absolute;
    bottom: 0;
    left: 0;
    right: 0;
    background: rgba(0, 0, 0, 0.5);
    text-align: center;
    padding: 12px 0;
}

/* City name text */
.city-name {
    color: #fff;
    font-size: 1.4rem;
    font-weight: 600;
    letter-spacing: 0.5px;
    text-transform: uppercase;
    margin: 0;
}

/* Responsive design */
@media (max-width: 768px) {
    .store-img {
        height: 250px;
    }
    .city-name {
        font-size: 1.1rem;
    }
}
</style>

</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">


<section class="primary-slider-section mb0 pos-r">
    <div id="primary_slider" class="swiper-container slider-type-2 white-scheme">
        <div class="swiper-wrapper">
            <asp:Repeater ID="rptSlider" runat="server">
                <ItemTemplate>
                    <div class="swiper-slide">
                        <div class="product-item bg-img-wrapper mb-0 position-relative">
                            <img src='<%# ResolveUrl(Eval("ImagePath").ToString()) %>' alt="slider image" class="img-fluid w-100" />
                            <div class="slide-content-wrapper text-center position-absolute"
                                style="top:50%; left:50%; transform:translate(-50%, -50%); width:90%; max-width:1200px;">
                                <div class="slide-content <%# Eval("CssClass") %>">
                                    <p class="promo-title"><%# Eval("PromoTitle") %></p>
                                    <h1 class="main-title"><%# Eval("MainTitle") %></h1>
                                    <p class="subtitle"><%# Eval("SubTitle") %></p>
                                    <div class="slide-button mt-3">
                                        <a class="text-btn"  href='<%# Eval("RedirectUrl") %>' target="_blank">Go Now</a>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </ItemTemplate>
            </asp:Repeater>
        </div>
        <div class="swiper-arrow next"><i class="fa fa-angle-right"></i></div>
        <div class="swiper-arrow prev"><i class="fa fa-angle-left"></i></div>
        <div class="swiper-pagination"></div>
    </div>
</section>

<script>
    document.addEventListener("DOMContentLoaded", function () {
        new Swiper('#primary_slider', {
            loop: true,
            slidesPerView: 1,
            spaceBetween: 0,
            autoplay: {
                delay: 5000,
                disableOnInteraction: false
            },
            navigation: {
                nextEl: '.swiper-arrow.next',
                prevEl: '.swiper-arrow.prev',
            },
            pagination: {
                el: '.swiper-pagination',
                clickable: true,
            },
        });
    });
</script>


                        <div class="banner-section mt-30 mb-half">
    <div class="container">
        <div class="row">
            <asp:Repeater ID="rptBanners" runat="server">
                <ItemTemplate>
                    <div class="col-6 col-sm-6 col-md-4 col-lg-4">
                        <div class="promo-banner hover-effect-1">
                            <a href="#">
                                <img src='<%# ResolveUrl(Eval("BannerImage").ToString()) %>' 
                                     alt='<%# Eval("BannerTitle") %>' 
                                     class="img-fluid" />
                            </a>
                        </div>
                    </div>
                </ItemTemplate>
            </asp:Repeater>
        </div> <!-- end of row -->
    </div> <!-- end of container -->
</div>

<section class="banner-section">
    <asp:Repeater ID="rptStaticBanner" runat="server">
        <ItemTemplate>
            <div class="banner-overlay"></div>
            <img src='<%# Eval("ImagePath") %>' alt="Banner Image" class="banner-image">

            <div class="banner-content text-center">
                <h1 class="banner-title"><%# Eval("Title") %></h1>
                <p class="banner-subtitle"><%# Eval("Subtitle") %></p>
                <a href='<%# Eval("ButtonLink") %>' class="btn btn-danger mt-3" target="_blank"><%# Eval("ButtonText") %></a>
            </div>
        </ItemTemplate>
    </asp:Repeater>
</section>


            <!-- Start of New Arrivals Section -->
           <section class="new-arrivals-section">
                <div class="container">
                    <div class="row">
                        <div class="col-12 col-sm-12 col-md-12">
                            <div class="section-title">
                                <h2>New Trending Products</h2>
                              <p class="subtitle">Step into comfort and style with our latest footwear collection</p>
                            </div>
                        </div>
                    </div> <!-- end of row -->
                </div> <!-- end of container -->

                <asp:ListView ID="lvProducts" runat="server" GroupItemCount="4">
    <LayoutTemplate>
        <div class="row m-0">
            <asp:PlaceHolder runat="server" ID="groupPlaceholder"></asp:PlaceHolder>
        </div>
    </LayoutTemplate>

    <GroupTemplate>
        <div class="row">
            <asp:PlaceHolder runat="server" ID="itemPlaceholder"></asp:PlaceHolder>
        </div>
    </GroupTemplate>

    <ItemTemplate>
        <div class="col-md-3 col-sm-6 ">
            <article class="product-layout">
                <div class="product-thumb">
                    <div class="product-inner">
                        <div class="product-image">
                            <a href='singleproduct.aspx?id=<%# Eval("ProductID") %>' target="_blank">
                                <img src='<%# Eval("ImageURL") %>' alt='<%# Eval("ProductName") %>' title='<%# Eval("ProductName") %>' />
                            </a>
                        </div>
                        <div class="product-caption">
                            <h4 class="product-name">
                                <a href='singleproduct.aspx?id=<%# Eval("ProductID") %>' target="_blank"><%# Eval("ProductName") %></a>
                            </h4>
                            <p class="product-price">
                                <asp:Literal ID="litPrice" runat="server" 
                                    Text='<%# string.IsNullOrEmpty(Eval("DiscountedPrice").ToString()) 
                                        ? "<span class=\"price-new\">$" + Eval("OriginalPrice") + "</span>" 
                                        : "<span class=\"price-old\">$" + Eval("OriginalPrice") + "</span> <span class=\"price-new\">$" + Eval("DiscountedPrice") + "</span>" %>' 
                                    Mode="PassThrough" />
                            </p>
                        </div>
                    </div>
                </div>
            </article>
        </div>
    </ItemTemplate>
</asp:ListView>

            </section>




            <!-- Start of Promo Banner Section -->
            <asp:ListView ID="lvBanner" runat="server">
    <ItemTemplate>
        <section class="promo-banner-section bg-img-wrapper">
            <div class="image-placeholder pos-r">
                <div class="container">
                    <div class="row">
                        <div class="col-12">
                            <div class="banner-with-text">
                                <img src='<%# "Admin/Uploads/Banners/" + Eval("BannerImage") %>' 
                                     class="visually-hidden" 
                                     alt='<%# Eval("BannerTitle") %>' />

                                <div class="promo-text">
                                    <h1><%# Eval("BannerTitle") %></h1>
                                    <h2><span><%# Eval("BannerTitle") %></span> Daily Deal Of The Day</h2>
                                    <p><%# Eval("Description") %></p>
                                    <a href='<%# Eval("RedirectUrl") %>' class="default-btn large">Discover Now</a>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </section>
    </ItemTemplate>
</asp:ListView>



  <section class="features-section">
    <div class="container">
      <h2 class="section-title">Shoes That Do More</h2>
      <p class="section-subtitle">
        Comfortable. Durable. Effortlessly stylish. Built for your every step.
      </p>

      <div class="features-grid">
        <!-- Left Column -->
        <div class="feature-list">
          <div class="feature-item">
            <div class="feature-icon"><i class="bi bi-wind"></i></div>
            <div class="feature-content">
              <h4>Breathable</h4>
              <p>AirFlow keeps feet fresh all day.</p>
            </div>
          </div>
          <div class="feature-item">
            <div class="feature-icon"><i class="bi bi-bullseye"></i></div>
            <div class="feature-content">
              <h4>Perfect Fit</h4>
              <p>Designed for lasting comfort.</p>
            </div>
          </div>
          <div class="feature-item">
            <div class="feature-icon"><i class="bi bi-feather"></i></div>
            <div class="feature-content">
              <h4>Lightweight</h4>
              <p>Move freely with ease.</p>
            </div>
          </div>
        </div>

        <!-- Center Image -->
        <img src="https://assets.adidas.com/images/h_840,f_auto,q_auto,fl_lossy,c_fill,g_auto/968fffe9fa9748498102caa411b5a3b9_9366/CLOUDFOAM_COMFY_LE_4_White_JL4519_01_00_standard.jpg" 
             alt="Premium Sneakers" class="center-image">

        <!-- Right Column -->
        <div class="feature-list">
          <div class="feature-item right">
            <div class="feature-icon"><i class="bi bi-shield-check"></i></div>
            <div class="feature-content">
              <h4>Durable</h4>
              <p>Premium materials that last.</p>
            </div>
          </div>
          <div class="feature-item right">
            <div class="feature-icon"><i class="bi bi-star"></i></div>
            <div class="feature-content">
              <h4>Stylish</h4>
              <p>From street to office.</p>
            </div>
          </div>
          <div class="feature-item right">
            <div class="feature-icon"><i class="bi bi-droplet"></i></div>
            <div class="feature-content">
              <h4>Easy Clean</h4>
              <p>Wipe and go.</p>
            </div>
          </div>
        </div>
      </div>
    </div>
  </section>



            <!-- Start of Mini Blog Section -->
<section class="blog-section">
    <div class="container my-blog-container" >
        <div class="blog-header">
            <h2 class="blog-title-main">Latest From Our Collection</h2>
            <p class="blog-subtitle">Minimal design, timeless comfort — crafted for every step.</p>
        </div>

        <div class="swiper blog-slider" ">
            <div class="swiper-wrapper">
                <asp:Repeater ID="rptBlogs" runat="server">
                    <ItemTemplate>
                        <div class="swiper-slide">
                            <div class="blog-card">

                                <a href='blogdetails.aspx?id=<%# Eval("BlogID") %>' class="blog-card-image">
<img src='<%# ResolveUrl("~/Admin/uploads/blog/") 
          + System.IO.Path.GetFileName(Eval("ImageUrl").ToString()) %>'
     alt="Blog" />

                                    <span class="blog-badge"><%# Eval("Category") %></span>
                                </a>

                                <div class="blog-card-body">
                                    <a class="blog-card-title"  href='blogdetails.aspx?id=<%# Eval("BlogID") %>'>
                                        <%# Eval("Title") %>
                                    </a>

                                    <p class="blog-card-text">
                                        <%# Eval("Content").ToString().Length > 90 
                                            ? Eval("Content").ToString().Substring(0,90) + "..." 
                                            : Eval("Content") %>
                                    </p>

                                    <div class="blog-card-meta">
                                        <span><%# String.Format("{0:MMM dd, yyyy}", Eval("PublishedDate")) %></span>
                                        <span>•</span>
                                        <span><%# Eval("Author") %></span>
                                    </div>

                                    <a class="blog-card-btn" style="text-decoration:none;" href='blogdetails.aspx?id=<%# Eval("BlogID") %>'>
                                        Read More →
                                    </a>
                                </div>

                            </div>
                        </div>
                    </ItemTemplate>
                </asp:Repeater>
            </div>
        </div>
    </div>
</section>




            <!-- End of Mini Blog Section -->

    <div class="client-section ">
    <div class="container-full">
        <div class="row m-0">
            <div class="col-12 col-sm-12 col-md-12">
                <div class="clients element-carousel"
                    data-visible-slide="5" 
                    ... 
                    data-space-between="0" 
                    data-effect="slide">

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
            </div> 
        </div> 
    </div> 
</div>


     <div id="form1" runat="server">
        <div class="stores-section text-center">
            <h2 class="store-title">STORES</h2>

            <div id="storeCarousel" class="carousel slide" data-bs-ride="carousel" data-bs-interval="4000">

                <div class="carousel-inner" runat="server" id="carouselInner"></div>

                <button class="carousel-control-prev" type="button" data-bs-target="#storeCarousel" data-bs-slide="prev">
                    <span class="carousel-control-prev-icon" aria-hidden="true"></span>
                    <span class="visually-hidden">Previous</span>
                </button>
                <button class="carousel-control-next" type="button" data-bs-target="#storeCarousel" data-bs-slide="next">
                    <span class="carousel-control-next-icon" aria-hidden="true"></span>
                    <span class="visually-hidden">Next</span>
                </button>
            </div>
        </div>
    </div>



    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>


            <!-- Start of Instagram Section -->
            <section class="instagram-section">
                <div class="container">
                    <div class="row">
                        <div class="col-12 col-sm-12 col-md-12">
                            <div class="section-title type-2 pt-full top-bordered">
                                <h2>Follow us On Instagram</h2>
<p class="subtitle">Quality shoes that blend fashion with function, giving your feet the care they deserve.</p>
                            </div>
                        </div>
                    </div> <!-- end of row -->

                    <div class="row">
                        <div class="col-12 col-sm-12 col-md-12">
                            <div class="instagram-container">
                                <!-- Slides -->
                                <div id="instagram_feed" class="swiper-wrapper image-popup">
                                </div> <!-- end of swiper-wrapper -->
                            </div> <!-- end of instagram-carousel -->
                            <div class="follow-link">
                                <a href="https://www.instagram.com/themeitems/" target="_blank">Follow us On
                                    Instagram</a>
                            </div>
                        </div>
                    </div> <!-- end of row -->
                </div> <!-- end of container -->
            </section>
            <!-- End of Instagram Section -->
</asp:Content>

