<%@ Page Title="Order Placed" Language="C#" MasterPageFile="~/MasterPage.master" AutoEventWireup="true" CodeFile="orderplaced.aspx.cs" Inherits="_orderplaced" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
    <link href="https://fonts.googleapis.com/css2?family=Roboto:wght@400;500;700&display=swap" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.4/css/all.min.css" rel="stylesheet">
    <style>
        .order-confirmation {
            background-color: #f9fafb;
            padding: 48px;
            border-radius: 12px;
            box-shadow: 0 4px 12px rgba(0, 0, 0, 0.05);
            margin: 24px auto;
            max-width: 800px;
            text-align: center;
        }
        .checkmark {
            font-size: 3rem;
            color: #28a745;
            background-color: #e9f7ef;
            width: 80px;
            height: 80px;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            margin: 0 auto 24px;
        }
        .order-confirmation h3 {
            font-family: 'Roboto', sans-serif;
            font-size: 2rem;
            font-weight: 500;
            color: #1f2a44;
            margin-bottom: 16px;
        }
        .order-confirmation p {
            font-family: 'Roboto', sans-serif;
            font-size: 1rem;
            color: #1f2a44;
            margin-bottom: 16px;
        }
        .delivery-info {
            font-size: 0.875rem;
            color: #6b7280;
            margin-bottom: 24px;
        }
        .table-responsive {
            border-radius: 8px;
            overflow: hidden;
            background-color: #ffffff;
            margin-top: 24px;
        }
        .table {
            margin-bottom: 0;
            font-family: 'Roboto', sans-serif;
        }
        .table thead th {
            background-color: #3b4b6b;
            color: #f9fafb;
            font-weight: 500;
            text-transform: uppercase;
            padding: 16px;
            border: none;
            font-size: 0.875rem;
            letter-spacing: 0.05em;
        }
        .table tbody tr {
            transition: background-color 0.3s ease;
        }
        .table tbody tr:hover {
            background-color: #f1f3f5;
        }
        .table td {
            padding: 16px;
            vertical-align: middle;
            border-top: 1px solid #e5e7eb;
            color: #1f2a44;
            font-size: 0.9375rem;
        }
        .btn-track, .btn-continue {
            display: inline-block;
            padding: 12px 24px;
            border-radius: 6px;
            font-family: 'Roboto', sans-serif;
            font-size: 0.875rem;
            text-transform: uppercase;
            text-decoration: none;
            margin: 8px;
            transition: background-color 0.3s ease, transform 0.2s ease;
        }
        .btn-track {
            background-color: #6b7280;
            color: #ffffff;
        }
        .btn-track:hover {
            background-color: #1f2a44;
            color: #ffffff;
            transform: translateY(-1px);
        }
        .btn-continue {
            background-color: #28a745;
            color: #ffffff;
        }
        .btn-continue:hover {
            background-color: #218838;
            color: #ffffff;
            transform: translateY(-1px);
        }
        .total-amount {
            margin-top: 24px;
            font-family: 'Roboto', sans-serif;
            font-size: 1rem;
            color: #1f2a44;
            font-weight: 500;
        }
        @media (max-width: 767px) {
            .order-confirmation {
                padding: 24px;
                margin: 16px;
            }
            .checkmark {
                font-size: 2rem;
                width: 60px;
                height: 60px;
            }
            .order-confirmation h3 {
                font-size: 1.5rem;
            }
            .order-confirmation p {
                font-size: 0.875rem;
            }
            .table th, .table td {
                padding: 12px;
                font-size: 0.8125rem;
            }
            .btn-track, .btn-continue {
                padding: 8px 16px;
                font-size: 0.75rem;
            }
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <div class="order-confirmation">
        <div class="checkmark">
            <i class="fas fa-check"></i>
        </div>
        <h3>Order Confirmed!</h3>
        <p>Your order has been placed successfully. Order History</p>
        <div class="delivery-info">
            Get delivery by <asp:Label ID="lblDeliveryDate" runat="server"></asp:Label>
        </div>
        <asp:Repeater ID="rptOrderDetails" runat="server">
            <HeaderTemplate>
                <div class="table-responsive">
                    <table class="table">
                        <thead>
                            <tr>
                                <th>Product</th>
                                <th>Quantity</th>
                                <th>Price</th>
                                <th>Total</th>
                            </tr>
                        </thead>
                        <tbody>
            </HeaderTemplate>
            <ItemTemplate>
                <tr>
                    <td><%# Eval("ProductName") %></td>
                    <td><%# Eval("Quantity") %></td>
                    <td>$<%# Eval("Price", "{0:0.00}") %></td>
                    <td>$<%# Eval("ItemTotal", "{0:0.00}") %></td>
                </tr>
            </ItemTemplate>
            <FooterTemplate>
                        </tbody>
                    </table>
                </div>
            </FooterTemplate>
        </asp:Repeater>
        <div class="total-amount">
            Total Order Amount: $<asp:Label ID="lblTotalPrice" runat="server"></asp:Label>
        </div>
        <asp:HyperLink ID="lnkTrackOrder" runat="server" CssClass="btn-track" NavigateUrl="TrackOrder.aspx">
            <i class="fas fa-truck"></i> Track My Order
        </asp:HyperLink>
        <asp:HyperLink ID="lnkContinueShopping" runat="server" CssClass="btn-continue" NavigateUrl="~/Index.aspx">
            Continue Shopping
        </asp:HyperLink>
    </div>
</asp:Content>