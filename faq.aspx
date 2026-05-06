<%@ Page Title="FAQ" Language="C#" MasterPageFile="~/MasterPage.master" AutoEventWireup="true" CodeFile="faq.aspx.cs" Inherits="_faq" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">

    <style>
        .faqs-accordion .card-header button {
            text-decoration: none;
        }
    </style>

</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
    <div class="breadcrumb-section bgc-offset mb-full">
        <div class="container">
            <div class="row">
                <div class="col-12 col-sm-12 col-md-12">
                    <nav class="breadcrumb">
                        <a class="breadcrumb-item" href="index.aspx">Home</a>
                        <span class="breadcrumb-item active">FAQs</span>
                    </nav>
                </div>
            </div>
            <!-- end of row -->
        </div>
        <!-- end of container -->
    </div>
    <div id="content" class="main-content-wrapper">

        <!-- Start of About US Section -->
        <section class="faqs-section">
            <div class="container">
                <div class="row">
                    <div class="col-12 col-sm-12 col-md-12">
                        <div class="faqs-intro mb-half">
                            <div class="section-title">
                                <h2>Welcome To Lorenzo Store FAQs!</h2>
                            </div>
                            <p>Our Footwear Store is crafted with style, comfort, and performance in mind — delivering a modern, premium shopping experience for shoe lovers. From casual sneakers to elegant heels and sporty footwear, we bring you a collection designed to elevate your everyday look.</p>
                            <p>We provide a complete range of high-quality footwear styles to match your taste and lifestyle. Explore trending designs, trusted brands, and exclusive collections — all in one place, to help you step confidently and comfortably wherever you go.</p>
                        </div>
                    </div>
                </div>
                <!-- end of row -->

                <div class="row">
                    <div class="col-12">
                        <div class="faqs-area">
                            <div class="faqs-accordion" id="faqs_accordion">

                                <asp:Repeater ID="rptFAQ" runat="server">
                                    <ItemTemplate>
                                        <div class="card">
                                            <div class="card-header" id='heading<%# Eval("FAQ_ID") %>'>
                                                <h5 class="mb-0">
                                                    <button class="btn btn-link collapsed"
                                                        type="button"
                                                        data-bs-toggle="collapse"
                                                        data-bs-target="#collapse<%# Eval("FAQ_ID") %>"
                                                        aria-expanded="false"
                                                        aria-controls="collapse<%# Eval("FAQ_ID") %>">
                                                        <%# Eval("Question") %>
                                                    </button>
                                                </h5>
                                            </div>

                                            <div id='collapse<%# Eval("FAQ_ID") %>'
                                                class="collapse"
                                                aria-labelledby="heading<%# Eval("FAQ_ID") %>"
                                                data-bs-parent="#faqs_accordion">
                                                <div class="card-body">
                                                    <p><%# Eval("Answer") %></p>
                                                </div>
                                            </div>
                                        </div>
                                    </ItemTemplate>
                                </asp:Repeater>

                            </div>
                        </div>
                    </div>
                </div>


            </div>
            <!-- end of container -->
        </section>
        <!-- End of About US Section -->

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
    </div>
</asp:Content>

