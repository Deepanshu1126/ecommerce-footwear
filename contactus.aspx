<%@ Page Title="Contact Us" Language="C#" MasterPageFile="~/MasterPage.master" AutoEventWireup="true" CodeFile="contactus.aspx.cs" Inherits="_contactus" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
    <div class="breadcrumb-section bgc-offset mb-full">
        <div class="container">
            <div class="row">
                <div class="col-12 col-sm-12 col-md-12">
                    <nav class="breadcrumb">
                        <a class="breadcrumb-item" href="index.aspx">Home</a>
                        <span class="breadcrumb-item active">Contact Us</span>
                    </nav>
                </div>
            </div>
            <!-- end of row -->
        </div>
        <!-- end of container -->
    </div>
    <main id="content" class="main-content-wrapper page-about">
            
            <!-- Start of Contact Section -->
            <section class="contact-section">
                <div class="container">
                    <div class="row">
                        <div class="col-12 col-sm-12 col-md-6 col-lg-6">
                            <div class="mapouter">
                                <div class="gmap_canvas">
                                    <iframe id="gmap_canvas" src="https://www.google.com/maps/embed?pb=!1m18!1m12!1m3!1d14420.369883419058!2d74.61070343125303!3d25.368217167516885!2m3!1f0!2f0!3f0!3m2!1i1024!2i768!4f13.1!3m3!1m2!1s0x3968c2f872d94011%3A0x186a2546a9564fee!2sSubhash%20Nagar%2C%20Bhilwara%2C%20Rajasthan%20311001!5e0!3m2!1sen!2sin!4v1761828351491!5m2!1sen!2sin" width="600" height="450" style="border:0;" allowfullscreen="" loading="lazy" referrerpolicy="no-referrer-when-downgrade" frameborder="0" scrolling="no" marginheight="0" marginwidth="0"></iframe>
                                    <a href="https://sites.google.com/view/maps-api-v2/mapv2"></a>
                                </div>
                            </div>
                        </div>
                        <div class="col-12 col-sm-12 col-md-6 col-lg-6">
                            <div class="contact-form-wrapper">
                                <div class="section-title left-aligned with-border">
                                    <h2>get In Touch</h2>
                                </div>
<asp:Panel ID="pnlContact" runat="server">
    <div class="form-row mb-2">
        <div class="form-group col-12 col-sm-12 col-md-6">
            <asp:TextBox ID="txtName" runat="server" CssClass="form-control" 
                placeholder="Your Name *" required></asp:TextBox>
        </div>
        <div class="form-group col-12 col-sm-12 col-md-6">
            <asp:TextBox ID="txtEmail" TextMode="Email" runat="server" CssClass="form-control"
                placeholder="Your Email *" required></asp:TextBox>
        </div>
    </div>
    
    <div class="form-row mb-2">
        <div class="form-group col-12 col-sm-12 col-md-12">
            <asp:TextBox ID="txtSubject" runat="server" CssClass="form-control"
                placeholder="Your Subject"></asp:TextBox>
        </div>
    </div>

    <div class="form-row mb-2">
        <div class="form-group col-12 col-sm-12 col-md-12">
            <asp:TextBox ID="txtMessage" TextMode="MultiLine" Rows="4" runat="server" CssClass="form-control"
                placeholder="Type Your Message....." required></asp:TextBox>
        </div>
    </div>

    <div class="form-row">
        <div class="col-12 col-sm-12 col-md-12">
            <asp:Button ID="btnSend" runat="server" CssClass="btn btn-secondary"
                Text="Send Your Message" OnClick="btnSend_Click" />
        </div>
    </div>

    <asp:Label ID="lblStatus" runat="server"></asp:Label>
</asp:Panel>

                                <p class="form-messege"></p>
                            </div> <!-- end of contact-form-wrapper -->
                        </div>
                    </div> <!-- end of row -->
                </div> <!-- end of container -->
            </section>
            <!-- End of Contact Section -->

            <!-- Start of Team Section -->
            <section class="team-section pt-full pb-half bgc-offset">
                <div class="container">
                    <div class="row">
                        <div class="col-12 col-sm-12 col-md-6 col-lg-4">
                            <div class="info-box">
                                <div class="info-icon">
                                    <i class="ion ion-md-locate"></i>
                                </div>
                                <div class="info-content">
                                    <h4>Our Location</h4>
                                    <p>G-84, Subhash nagar ,rajput colony</p>
                                    <p>Rajasthan (Ind.)</p>
                                </div>
                            </div>
                        </div>
                        <div class="col-12 col-sm-12 col-md-6 col-lg-4">
                            <div class="info-box">
                                <div class="info-icon">
                                    <i class="ion ion-ios-call"></i>
                                </div>
                                <div class="info-content">
                                    <h4>Contact Us Anytime</h4>
                                    <p>Mobile: <a href="#">(+1) 800 555 888</a></p>
                                    <p>Fax: (+1) 800 666 999</p>
                                </div>
                            </div>
                        </div>
                        <div class="col-12 col-sm-12 col-md-12 col-lg-4">
                            <div class="info-box">
                                <div class="info-icon">
                                    <i class="ion ion-md-mail-open"></i>
                                </div>
                                <div class="info-content">
                                    <h4>Write Some Words</h4>
                                    <p><a href="#">support24/7@example.com</a></p>
                                    <p><a href="#">Lorenzo.com</a></p>
                                </div>
                            </div>
                        </div>
                    </div> <!-- end of row -->
                </div> <!-- end of container -->
            </section>
            <!-- End of Team Section -->
            

            <!-- Start of Client Section -->
            <div class="client-section mb-full">
                <div class="container">
                    <div class="row">
                        <div class="col-12 col-sm-12 col-md-12">
                            <div class="clients element-carousel" data-visible-slide="5" data-visible-xl-slide="5" data-visible-lg-slide="5" data-visible-md-slide="4" data-visible-sm-slide="3" data-visible-xs-slide="2" data-loop="true" data-autoplay-delay="3000" data-space-between="0" data-effect="slide">

                                <!-- Slides -->
                                <div class="swiper-wrapper">
                                    <div class="item-brand swiper-slide">
                                        <img src="assets/images/brand/client-logo-1.jpg" alt="Client Logo">
                                    </div>
                                    <div class="item-brand swiper-slide">
                                        <img src="assets/images/brand/client-logo-2.jpg" alt="Client Logo">
                                    </div>
                                    <div class="item-brand swiper-slide">
                                        <img src="assets/images/brand/client-logo-3.jpg" alt="Client Logo">
                                    </div>
                                    <div class="item-brand swiper-slide">
                                        <img src="assets/images/brand/client-logo-4.jpg" alt="Client Logo">
                                    </div>
                                    <div class="item-brand swiper-slide">
                                        <img src="assets/images/brand/client-logo-5.jpg" alt="Client Logo">
                                    </div>
                                    <div class="item-brand swiper-slide">
                                        <img src="assets/images/brand/client-logo-6.jpg" alt="Client Logo">
                                    </div>
                                    <div class="item-brand swiper-slide">
                                        <img src="assets/images/brand/client-logo-7.jpg" alt="Client Logo">
                                    </div>
                                    <div class="item-brand swiper-slide">
                                        <img src="assets/images/brand/client-logo-8.jpg" alt="Client Logo">
                                    </div>
                                </div>
                            </div> <!-- end of element-carousel -->
                        </div> <!-- end of col -->
                    </div> <!-- end of row -->
                </div> <!-- end of container -->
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
         margin: 0px;
         margin-top: 10px;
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
        </main>
</asp:Content>

