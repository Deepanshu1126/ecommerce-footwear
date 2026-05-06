<%@ Page Title="Checkout" Language="C#" MasterPageFile="~/MasterPage.master" AutoEventWireup="true" CodeFile="checkout.aspx.cs" Inherits="_checkout" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
          <style>
              /* Checkout Page Styling */
.checkout-wrapper {
    padding: 40px 0;
    background-color: #f5f5f5;
    min-height: 100vh;
}

.container {
    max-width: 1200px;
    margin: 0 auto;
}

.checkout-form {
    background: #ffffff;
    padding: 2rem;
    border-radius: 10px;
    box-shadow: 0 4px 20px rgba(0,0,0,0.1);
}

.checkout-form h2, 
.order-summary h2 {
    font-size: 1.8rem;
    margin-bottom: 1.5rem;
    color: #333;
    text-align: center;
}

.form-grid {
    display: grid;
    grid-template-columns: repeat(2, 1fr);
    gap: 1.5rem;
}

.form-group {
    margin-bottom: 1.25rem;
}

.form-group label {
    display: block;
    font-weight: 600;
    margin-bottom: 0.5rem;
    color: #444;
}

.form-group .form-control {
    width: 100%;
    padding: 0.75rem;
    border: 1px solid #ddd;
    border-radius: 6px;
    font-size: 1rem;
    transition: border-color 0.3s ease;
}

.form-group .form-control:focus {
    border-color: #007bff;
    outline: none;
    box-shadow: 0 0 5px rgba(0,123,255,0.3);
}

/* Payment Methods */
.payment-methods {
    grid-column: span 2;
    margin-top: 0.5rem;
}

.payment-methods .form-check {
    display: flex;
    align-items: center;
    gap: 10px;
    padding: 0.75rem 1rem;
    border: 1px solid #ddd;
    border-radius: 8px;
    margin-bottom: 0.6rem;
    cursor: pointer;
    transition: background-color 0.3s ease, border-color 0.3s ease;
}

.payment-methods .form-check:hover {
    background-color: #f8f9fa;
    border-color: #b5b5b5;
}

.payment-methods input[type="radio"] {
    width: 18px;
    height: 18px;
    cursor: pointer;
}

.payment-methods input[type="radio"]:checked + label {
    font-weight: 700;
    color: #000;
}

/* Button */
.btn-primary {
    background-color: #007bff;
    color: #fff;
    border: none;
    padding: 0.85rem;
    font-size: 1rem;
    border-radius: 6px;
    cursor: pointer;
    transition: background-color 0.3s ease;
    width: 100%;
    text-align: center;
    grid-column: span 2;
}

.btn-primary:hover {
    background-color: #0056b3;
}

/* Order Summary */
.order-summary {
    background: #ffffff;
    padding: 2rem;
    border-radius: 10px;
    box-shadow: 0 4px 20px rgba(0,0,0,0.1);
}

.product-item {
    display: flex;
    align-items: center;
    justify-content: space-between;
    margin-bottom: 1rem;
    padding: 0.75rem;
    border: 1px solid #eee;
    border-radius: 6px;
    background-color: #f9f9f9;
    transition: box-shadow 0.3s ease;
}

.product-item:hover {
    box-shadow: 0 2px 10px rgba(0,0,0,0.05);
}

.product-item img {
    width: 70px;
    height: 70px;
    object-fit: cover;
    border-radius: 6px;
    margin-right: 1rem;
}

.product-item .name {
    flex: 1;
    font-size: 1rem;
    color: #333;
}

.product-item .quantity {
    color: #666;
    margin-right: 1rem;
}

.product-item .price {
    font-weight: 600;
    color: #28a745;
}

.order-totals {
    margin-top: 1.5rem;
    padding-top: 1rem;
    border-top: 1px solid #ddd;
}

.order-totals p {
    font-size: 1.1rem;
    font-weight: 600;
    color: #333;
    margin-bottom: 0.5rem;
    display: flex;
    justify-content: space-between;
}

/* Responsive */
@media (max-width: 768px) {
    .form-grid {
        grid-template-columns: 1fr;
    }
    .payment-methods, .btn-primary {
        grid-column: span 1;
    }
    .checkout-form, .order-summary {
        padding: 1.5rem;
    }
    .row {
        flex-direction: column-reverse;
    }
}

@media (max-width: 576px) {
    .payment-methods .form-check {
        padding: 0.6rem 0.8rem;
        gap: 8px;
        font-size: 14px;
    }
}

          </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <div class="breadcrumb-section">
        <div class="container">
            <nav class="breadcrumb">
                <a class="breadcrumb-item" href="index.aspx">Home</a>
                <a class="breadcrumb-item" href="cart.aspx">Shopping Cart</a>
                <span class="breadcrumb-item active">Checkout</span>
            </nav>
        </div>
    </div>
    <div class="checkout-wrapper">
        <div class="container">
            <div class="row">
                <!-- Billing Details -->
                <div class="col-md-6">
                    <div class="checkout-form">
                        <h2>Billing Details</h2>
                        <asp:Panel ID="pnlCheckout" runat="server">
                            <div class="form-grid">
                                <div class="form-group">
                                    <label>First Name <span class="text-danger">*</span></label>
                                    <asp:TextBox ID="txtFirstName" runat="server" CssClass="form-control" Required="true"></asp:TextBox>
                                </div>
                                <div class="form-group">
                                    <label>Last Name <span class="text-danger">*</span></label>
                                    <asp:TextBox ID="txtLastName" runat="server" CssClass="form-control" Required="true"></asp:TextBox>
                                </div>
                                <div class="form-group">
                                    <label>Email Address <span class="text-danger">*</span></label>
                                    <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control" TextMode="Email" Required="true"></asp:TextBox>
                                </div>
                                <div class="form-group">
                                    <label>Telephone</label>
                                    <asp:TextBox ID="txtPhone" runat="server" CssClass="form-control" TextMode="Phone"></asp:TextBox>
                                </div>
                                <div class="form-group">
                                    <label>Address <span class="text-danger">*</span></label>
                                    <asp:TextBox ID="txtAddress" runat="server" CssClass="form-control" Required="true"></asp:TextBox>
                                </div>
                                <div class="form-group">
                                    <label>City <span class="text-danger">*</span></label>
                                    <asp:TextBox ID="txtCity" runat="server" CssClass="form-control" Required="true"></asp:TextBox>
                                </div>
                                <div class="form-group">
                                    <label>Pin Code <span class="text-danger">*</span></label>
                                    <asp:TextBox ID="txtPinCode" runat="server" CssClass="form-control" TextMode="Number" Required="true"></asp:TextBox>
                                </div>
                                <div class="form-group">
                                    <label>Country <span class="text-danger">*</span></label>
                                    <asp:DropDownList ID="ddlCountry" runat="server" CssClass="form-control" Required="true">
                                        <asp:ListItem Text="--- Please Select ---" Value="" />
                                        <asp:ListItem Text="Argentina" Value="Argentina" />
                                        <asp:ListItem Text="Bangladesh" Value="Bangladesh" />
                                        <asp:ListItem Text="Belgium" Value="Belgium" />
                                        <asp:ListItem Text="Brazil" Value="Brazil" />
                                        <asp:ListItem Text="Germany" Value="Germany" />
                                        <asp:ListItem Text="India" Value="India" />
                                        <asp:ListItem Text="United Kingdom" Value="United Kingdom" />
                                        <asp:ListItem Text="United States" Value="United States" />
                                    </asp:DropDownList>
                                </div>
                            </div>
                        </asp:Panel>
                    </div>
                </div>
                <!-- Order Summary -->
                <div class="col-md-6">
    <div class="order-summary">
        <h2>Your Order</h2>

        <asp:Repeater ID="rptCartItems" runat="server">
            <ItemTemplate>
                <div class="product-item d-flex align-items-center mb-3">
                    <img src='<%# Eval("ImageURL") %>' alt='<%# Eval("ProductName") %>' style="width:70px; height:70px; object-fit:cover; border-radius:8px; margin-right:10px;" />
                    
                    <div class="details">
                        <span class="name d-block fw-semibold"><%# Eval("ProductName") %></span>
                        <span class="size d-block text-muted small">Size: <%# Eval("Size") %></span>
                        <span class="quantity d-block">Qty: <%# Eval("Quantity") %></span>
                        <span class="price d-block fw-semibold">$<%# Eval("Price") %></span>
                    </div>
                </div>
            </ItemTemplate>
        </asp:Repeater>

        <div class="order-totals mt-3 border-top pt-3">
            <p>Subtotal: <span>$<asp:Label ID="lblSubtotal" runat="server" Text="0.00"></asp:Label></span></p>
            <p>Total: <span>$<asp:Label ID="lblTotal" runat="server" Text="0.00"></asp:Label></span></p>
        </div>

        <div class="form-group payment-methods mt-4">
            <label>Payment Method <span class="text-danger">*</span></label>
            <div class="form-check">
                <asp:RadioButton ID="rbCOD" runat="server" GroupName="PaymentMethod" />
                <label class="form-check-label" for="rbCOD">Cash on Delivery</label>
            </div>
        </div>

        <asp:Button ID="btnPlaceOrder" runat="server" Text="Place Order" CssClass="btn btn-primary mt-3" OnClick="btnPlaceOrder_Click" />
    </div>
</div>

            </div>
        </div>
    </div>
</asp:Content>