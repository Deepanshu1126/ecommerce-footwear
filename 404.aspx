<%@ Page Title="404 - Page Not Found" Language="C#" MasterPageFile="~/MasterPage.master" AutoEventWireup="true" CodeFile="404.aspx.cs" Inherits="_404" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
            <div class="breadcrumb-section bgc-offset mb-full">
            <div class="container">
                <div class="row">
                    <div class="col-12 col-sm-12 col-md-12">
                        <nav class="breadcrumb">
                            <a class="breadcrumb-item" href="index.aspx">Home</a>
                            <span class="breadcrumb-item active">404</span>
                        </nav>
                    </div>
                </div> <!-- end of row -->
            </div> <!-- end of container -->
        </div>
           <div id="content" class="main-content-wrapper">
            
            <!-- Start of Error 404 Section -->
            <section class="error-section">
                <div class="container">
                    <div class="row">
                        <div class="col-md-12">
                            <div class="error-wrapper text-center">
                                <div class="error-text">
                                    <h1>404</h1>
                                    <h2>Oops! Something went wrong.</h2>
                                    <p>Sorry, the page you are looking for does not exist, have been removed, name changed or is temporarity unavailable. </p>
                                    <p>You can try searching with a keyword below:</p>
                                </div>
                                <div class="error-button mt-half">
                                    <a href="index.aspx" class="btn btn-secondary">Back to home page</a>
                                </div>
                            </div>
                        </div>
                    </div>
                </div> <!-- end of container -->
            </section>
            <!-- End of Error 404 Section -->

            <!-- Start of Newsletter Section -->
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
                    <div class="col-12 col-lg-3">
                        <div id="Form1" runat="server" class="newsletter-form">
                            <div class="newsletter-input-group">
                                <asp:TextBox ID="txtNewsletterEmail" runat="server" CssClass="newsletter-input"
                                    placeholder="Enter your email address" TextMode="Email"></asp:TextBox>

                                <asp:Button ID="btnSubscribe" runat="server" Text="Subscribe"
                                    CssClass="newsletter-btn" OnClick="btnSubscribe_Click"
                                    Style="background: #000000; color: white; border: none;" />
                            </div>
                        </div>

                        <asp:Label ID="lblNewsletterMsg" runat="server" Text="" Style="margin-top: 10px; display: block;"></asp:Label>

                    </div>

                </div>
            </div>
        </section>
        <style>
            .newsletter-section h6 {
                font-weight: 700;
                font-size: 16px;
                text-transform: uppercase;
                color: #000;
                margin-bottom: 8px;
                letter-spacing: 1px;
            }

            .newsletter-section .newsletter-title h3 {
                margin: 0px;
                margin-top: 10px;
            }

            .newsletter-section h3 {
                font-size: 20px;
                line-height: 1.6;
                color: #444;
            }

            /* Modern input group */
            .newsletter-input-group {
                display: flex;
                width: 100%;
                max-width: 450px;
                background: #fff;
                border-radius: 50px;
                padding: 5px;
                border: 1px solid #ddd;
                transition: .3s;
            }

                .newsletter-input-group:hover {
                    border-color: #000;
                    box-shadow: 0 4px 12px rgba(0,0,0,0.08);
                }

                .newsletter-input-group input {
                    flex: 1;
                    border: none;
                    border-radius: 50px;
                    font-size: 15px;
                    outline: none;
                }

                /* Button */
                .newsletter-input-group button {
                    background: #000;
                    color: #fff;
                    border: none;
                    border-radius: 50px;
                    font-weight: 600;
                    cursor: pointer;
                    transition: .3s;
                }

                    .newsletter-input-group button:hover {
                        background: #333;
                    }
        </style>

            <!-- End of Newsletter Section -->
        </div>
</asp:Content>

