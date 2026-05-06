<%@ Page Title="Terms & Conditions" Language="C#" MasterPageFile="~/MasterPage.master" AutoEventWireup="true" CodeFile="terms.aspx.cs" Inherits="_terms" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
    <style>
        .terms-container {
            max-width: 900px;
            margin: 2rem auto;
            padding: 0 1rem;
            font-family: 'Inter', sans-serif;
            color: #333;
            line-height: 1.6;
        }

        .terms-banner-wrapper {
            text-align: center;
            margin-bottom: 2rem;
        }

        .terms-banner {
            width: 100%;
            max-height: 250px;
            object-fit: cover;
            border-radius: 12px;
            box-shadow: 0 6px 20px rgba(0,0,0,0.1);
        }

        .terms-content h1 {
            font-size: 2rem;
            text-align: center;
            margin-bottom: 1rem;
            color: #1a1a1a;
        }

        .terms-content p {
            font-size: 0.95rem;
            color: #555;
            margin-bottom: 1rem;
        }

        .last-updated {
            font-style: italic;
            font-size: 0.85rem;
            color: #999;
            text-align: center;
            margin-bottom: 2rem;
        }

        .terms-section {
            margin-bottom: 2rem;
        }

            .terms-section h2 {
                font-size: 1.25rem;
                color: #1a1a1a;
                margin-bottom: 0.75rem;
                border-left: 4px solid #d4af37;
                padding-left: 0.75rem;
            }

            .terms-section ul {
                list-style-type: disc;
                padding-left: 1.5rem;
            }

                .terms-section ul li {
                    margin-bottom: 0.5rem;
                }

        .terms-footer {
            text-align: center;
            margin-top: 3rem;
            padding-top: 2rem;
            border-top: 1px solid #eee;
            font-size: 0.9rem;
            color: #777;
        }

            .terms-footer a {
                color: #d4af37;
                text-decoration: none;
            }
    </style>

</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
            <!-- Main Content -->
        <div class="terms-content">
      <div class="breadcrumb-section bgc-offset mb-full">
        <div class="container">
            <div class="row">
                <div class="col-12">
                    <nav class="breadcrumb">
                        <a class="breadcrumb-item" href="index.aspx">Home</a>
                        <span class="breadcrumb-item active">Terms & Condition</span>
                    </nav>
                </div>
            </div>
        </div>
    </div>

    <div class="terms-container">
            <div class="terms-section">
                <h2>1. Use of Website</h2>
                <ul>
                    <li>You must be at least 18 years old to use our services.</li>
                    <li>All content on this website is for personal, non-commercial use only.</li>
                    <li>Unauthorized copying, reproduction, or distribution of content is prohibited.</li>
                </ul>
            </div>

            <div class="terms-section">
                <h2>2. Account Responsibilities</h2>
                <ul>
                    <li>You are responsible for maintaining account security and keeping your login details confidential.</li>
                    <li>All activities under your account are your responsibility.</li>
                </ul>
            </div>

            <div class="terms-section">
                <h2>3. Orders & Payments</h2>
                <ul>
                    <li>All orders are subject to availability and confirmation of the order price.</li>
                    <li>Payments are securely processed via Stripe, PayPal, or other trusted gateways. We do not store full card details.</li>
                    <li>StepStyle Footwear reserves the right to refuse or cancel orders in case of fraud, error, or suspected misuse.</li>
                </ul>
            </div>

            <div class="terms-section">
                <h2>4. Shipping & Delivery</h2>
                <ul>
                    <li>Delivery times are estimated and may vary depending on location and shipping partner.</li>
                    <li>Risk of loss or damage passes to the customer upon delivery by the courier.</li>
                </ul>
            </div>

            <div class="terms-section">
                <h2>5. Returns & Refunds</h2>
                <ul>
                    <li>Return requests must be made within 14 days of receiving the product.</li>
                    <li>Products must be unused, in original packaging, and include all tags.</li>
                    <li>Refunds will be issued using the original payment method after inspection.</li>
                    <li>Customized or final sale items are non-returnable.</li>
                </ul>
            </div>

            <div class="terms-section">
                <h2>6. Intellectual Property</h2>
                <ul>
                    <li>All trademarks, logos, images, and content belong to StepStyle Footwear or licensed partners.</li>
                    <li>Use of our content without permission is strictly prohibited.</li>
                </ul>
            </div>

            <div class="terms-section">
                <h2>7. Limitation of Liability</h2>
                <p>StepStyle Footwear is not liable for indirect, incidental, or consequential damages arising from the use of this website or products purchased. Our total liability is limited to the purchase price of the product involved.</p>
            </div>

            <div class="terms-section">
                <h2>8. Privacy & Cookies</h2>
                <p>Your use of our site is subject to our <a href="/privacy">Privacy Policy</a>, which explains how we collect, use, and protect your personal information. Cookies are used to enhance your shopping experience.</p>
            </div>

            <div class="terms-section">
                <h2>9. Governing Law</h2>
                <p>These terms are governed by the laws of [Your State/Country]. Any disputes will be resolved under the exclusive jurisdiction of local courts.</p>
            </div>

            <div class="terms-section">
                <h2>10. Changes to Terms</h2>
                <p>We may update these Terms & Conditions from time to time. Changes will be posted on this page with the “Last Updated” date. Continued use constitutes acceptance of the updated terms.</p>
            </div>

            <div class="terms-section">
                <h2>11. Contact Us</h2>
                <p>If you have questions or concerns, contact us:</p>
                <p>
                    <strong>Email:</strong> <a href="mailto:support@stepstylefootwear.com">support@stepstylefootwear.com</a><br>
                    <strong>Phone:</strong> +1 (800) 555-FOOT<br>
                    <strong>Address:</strong> 123 Sole Street, Fashion District, NY 10001, USA
                </p>
            </div>

        </div>

        <!-- Footer -->
        <footer class="terms-footer">
            <p>&copy; 2025 StepStyle Footwear. All rights reserved. | <a href="/privacy">Privacy Policy</a></p>
        </footer>

    </div>

</asp:Content>

