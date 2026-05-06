<%@ Page Title="Privacy Policy" Language="C#" MasterPageFile="~/MasterPage.master" AutoEventWireup="true" CodeFile="privacy.aspx.cs" Inherits="_privacy" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
    <style>
        .privacy-container {
    max-width: 900px;
    margin: 2rem auto;
    padding: 0 1rem;
    font-family: 'Inter', sans-serif;
    color: #333;
    line-height: 1.6;
}

.privacy-banner-wrapper {
    text-align: center;
    margin-bottom: 2rem;
}

.privacy-banner {
    width: 100%;
    max-height: 300px;
    object-fit: cover;
    border-radius: 12px;
    box-shadow: 0 6px 20px rgba(0,0,0,0.1);
}

.privacy-content h1 {
    font-size: 2rem;
    text-align: center;
    margin-bottom: 1rem;
    color: #1a1a1a;
}

.privacy-content p {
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

.privacy-section {
    margin-bottom: 2rem;
}

.privacy-section h2 {
    font-size: 1.25rem;
    color: #1a1a1a;
    margin-bottom: 0.75rem;
    border-left: 4px solid #d4af37;
    padding-left: 0.75rem;
}

.privacy-section ul {
    list-style-type: disc;
    padding-left: 1.5rem;
}

.privacy-section ul li {
    margin-bottom: 0.5rem;
}

.privacy-footer {
    text-align: center;
    margin-top: 3rem;
    padding-top: 2rem;
    border-top: 1px solid #eee;
    font-size: 0.9rem;
    color: #777;
}

.privacy-footer a {
    color: #d4af37;
    text-decoration: none;
}

    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">

    

        <div class="breadcrumb-section bgc-offset mb-full">
        <div class="container">
            <div class="row">
                <div class="col-12">
                    <nav class="breadcrumb">
                        <a class="breadcrumb-item" href="index.aspx">Home</a>
                        <span class="breadcrumb-item active">Privacy Policy</span>
                    </nav>
                </div>
            </div>
        </div>
    </div>

    <div class="privacy-container">

    <!-- Main Content -->
    <div class="privacy-content">

        <!-- Key Info Sections -->
        <div class="privacy-section">
            <h2>1. Information We Collect</h2>
            <p>We collect only what’s necessary to serve you better:</p>
            <ul>
                <li><strong>Personal Info:</strong> Name, email, phone, address, account login.</li>
                <li><strong>Payment Info:</strong> Secured via third-party gateways (Stripe, PayPal).</li>
                <li><strong>Usage Data:</strong> Cookies, browser info, IP for smooth experience.</li>
            </ul>
        </div>

        <div class="privacy-section">
            <h2>2. How We Use It</h2>
            <ul>
                <li>Process orders & deliveries.</li>
                <li>Send confirmations, tracking, and updates.</li>
                <li>Improve website & services.</li>
                <li>Share exclusive offers (opt-out anytime).</li>
            </ul>
        </div>

        <div class="privacy-section">
            <h2>3. Sharing Info</h2>
            <p>We never sell your data. Shared only with trusted partners:</p>
            <ul>
                <li>Payment Processors: Stripe, PayPal.</li>
                <li>Shipping: FedEx, DHL, USPS.</li>
                <li>Analytics & Marketing (with consent).</li>
            </ul>
        </div>

        <div class="privacy-section">
            <h2>4. Data Security</h2>
            <p>We use SSL encryption, secure servers, and strict access controls to keep your info safe.</p>
        </div>

        <div class="privacy-section">
            <h2>5. Your Rights</h2>
            <ul>
                <li>Access, update, or delete your data.</li>
                <li>Opt-out of marketing emails.</li>
                <li>Manage cookies in browser settings.</li>
            </ul>
        </div>

        <div class="privacy-section">
            <h2>6. Contact Us</h2>
            <p>Questions or requests? Reach us at:</p>
            <p>
                <strong>Email:</strong> <a href="mailto:privacy@Lorenzofootwear.com">privacy@Lorenzofootwear.com</a><br>
                <strong>Phone:</strong> +1 (800) 555-FOOT<br>
                <strong>Address:</strong> 123 Sole Street, Fashion District, NY 10001, USA
            </p>
        </div>
    </div>

    <!-- Footer -->
    <footer class="privacy-footer">
        <p>&copy; 2025 Lorenzo Footwear. All rights reserved. | <a href="/terms">Terms of Service</a></p>
    </footer>

</div>


</asp:Content>

