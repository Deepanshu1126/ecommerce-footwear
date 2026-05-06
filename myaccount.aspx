<%@ Page Title="My Account" Language="C#" MasterPageFile="~/MasterPage.master" AutoEventWireup="true" CodeFile="myaccount.aspx.cs" Inherits="_myaccount" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.2/css/all.min.css" />
    <style>
        .account-wrapper {
            background: #fff;
            padding: 1.2rem;
            border-radius: 8px;
            margin: 1rem auto;
            max-width: 1000px;
            transition: transform 0.3s ease;
        }

            .account-wrapper:hover {
                transform: translateY(-2px); /* Subtle lift effect */
            }
        /* Sidebar Tabs */
        .nav-pills .nav-link {
            padding: 0.5rem 1rem;
            margin-bottom: 0.2rem;
            color: #2c3e50;
            border-radius: 6px;
            font-weight: 500;
            display: flex;
            align-items: center;
            transition: all 0.3s ease;
        }

            .nav-pills .nav-link i {
                margin-right: 0.5rem;
                font-size: 1rem;
                transition: transform 0.3s ease;
            }

            .nav-pills .nav-link:hover {
                background: #6786c9;
                color: #fff;
                transform: scale(1.02); /* Subtle scale effect */
            }

                .nav-pills .nav-link:hover i {
                    transform: scale(1.1); /* Icon animation */
                }

            .nav-pills .nav-link.active {
                background: #4b6cb7;
                color: #fff;
            }

        .account-header {
            padding-bottom: 0.8rem;
            margin-bottom: 1rem;
            border-bottom: 1px solid #e9ecef;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

            .account-header h5 {
                margin: 0;
                font-size: 1.4rem;
                color: #2c3e50;
                font-weight: 600;
            }

        h4 {
            font-size: 1.3rem;
            color: #2c3e50;
            margin-bottom: 0.8rem;
        }

        p {
            color: #6c757d;
            font-size: 0.9rem;
        }

        .table {
            width: 100%;
            border-collapse: collapse;
            border-radius: 6px;
            overflow: hidden;
        }

            .table th, .table td {
                padding: 0.6rem;
                border-bottom: 1px solid #e9ecef;
            }

            .table th {
                background: #f8f9fa;
                font-weight: 500;
                color: #2c3e50;
            }

            .table tr:hover {
                background: rgba(75, 108, 183, 0.05); /* Subtle hover in primary shade */
            }

        .btn-sm {
            padding: 0.3rem 0.7rem;
            font-size: 0.85rem;
            border-radius: 6px;
            transition: all 0.3s ease;
        }

            .btn-sm:hover {
                transform: translateY(-1px); /* Subtle lift on hover */
            }

        .btn-primary {
            background: #4b6cb7;
            border: none;
        }

            .btn-primary:hover {
                background: #6786c9;
            }

        .btn-outline-primary {
            color: #4b6cb7;
            border-color: #4b6cb7;
        }

            .btn-outline-primary:hover {
                background: #4b6cb7;
                color: #fff;
            }

        .welcome-card {
            background: linear-gradient(135deg, #b71c1c, #ff4d4f);
            color: #fff;
            border-radius: 8px;
            padding: 1rem;
            margin-bottom: 1rem;
            position: relative;
            overflow: hidden;
        }

            .welcome-card::before {
                content: '';
                position: absolute;
                top: 0;
                left: 0;
                width: 100%;
                height: 100%;
                background: radial-gradient(circle, rgba(255,255,255,0.1) 0%, transparent 70%);
                opacity: 0.5;
            }

            .welcome-card h4 {
                margin-bottom: 0.5rem;
                color: #fff;
                font-weight: 600;
                position: relative;
            }

            .welcome-card p {
                margin: 0;
                color: #fff;
                opacity: 0.9;
                position: relative;
            }

        @media (max-width: 767px) {
            .account-wrapper {
                padding: 0.8rem;
                margin: 0.8rem;
            }

            .nav-pills {
                flex-direction: row;
                overflow-x: auto;
                margin-bottom: 0.8rem;
                white-space: nowrap;
            }

                .nav-pills .nav-link {
                    margin-right: 0.4rem;
                    margin-bottom: 0;
                }

            .table {
                font-size: 0.85rem;
            }
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
    <!-- Breadcrumb -->
    <div class="bg-light py-2 mb-2">
        <div class="container">
            <nav class="breadcrumb mb-0">
                <a class="breadcrumb-item" href="index.aspx">Home</a>
                <span class="breadcrumb-item active">My Account</span>
            </nav>
        </div>
    </div>
    <!-- My Account Section -->
    <div class="container">
        <div class="account-wrapper">
            <!-- User Info -->
            <div class="account-header">
                <asp:Label ID="lblUserName" runat="server" CssClass="h5"></asp:Label>
                <asp:HyperLink ID="hlCart" runat="server" CssClass="btn btn-outline-danger btn-sm" NavigateUrl="cart.aspx">
                    <i class="fas fa-shopping-cart"></i> View Cart
                </asp:HyperLink>
            </div>
            <div class="row">
                <!-- Sidebar Nav -->
                <div class="col-md-3 mb-2">
                    <ul class="nav nav-pills">
                        <li><a class="nav-link active" data-bs-toggle="tab" href="#dashboard"><i class="fas fa-tachometer-alt"></i>Dashboard</a></li>
                        <li><a class="nav-link" data-bs-toggle="tab" href="#orders"><i class="fas fa-shopping-bag"></i>Orders</a></li>
                        <li><a class="nav-link" data-bs-toggle="tab" href="#address"><i class="fas fa-map-marker-alt"></i>Addresses</a></li>
                        <li><a class="nav-link text-danger" href="logout.aspx"><i class="fas fa-sign-out-alt"></i>Logout</a></li>
                    </ul>
                </div>
                <!-- Main Content -->
                <div class="col-md-9 tab-content">
                    <!-- Dashboard -->
                    <div id="dashboard" class="tab-pane fade show active">
                        <div class="welcome-card">
                            <h4>Welcome Back!</h4>
                            <p>Explore your account details and manage your orders.</p>
                        </div>
                        <h4>Account Details</h4>
                        <div class="card p-2">
                            <div class="row">
                                <div class="col-md-6 mb-2">
                                    <strong>Full Name:</strong>
                                    <asp:Label ID="lblFullName" runat="server" CssClass="d-block text-muted"></asp:Label>
                                </div>
                                <div class="col-md-6 mb-2">
                                    <strong>Email:</strong>
                                    <asp:Label ID="lblEmail" runat="server" CssClass="d-block text-muted"></asp:Label>
                                </div>
                                <div class="col-md-6 mb-2">
                                    <strong>Date of Birth:</strong>
                                    <asp:Label ID="lblDob" runat="server" CssClass="d-block text-muted"></asp:Label>
                                </div>
                                <div class="col-md-6 mb-2">
                                    <strong>Address:</strong>
                                    <asp:Label ID="lblUserAddress" runat="server" CssClass="d-block text-muted"></asp:Label>
                                </div>
                            </div>
                        </div>
                    </div>
                    <!-- Orders -->
                    <div id="orders" class="tab-pane fade">
                        <h4>My Orders</h4>
                        <asp:GridView ID="gvOrders" runat="server" CssClass="table" AutoGenerateColumns="False" OnRowCommand="gvOrders_RowCommand">
                            <Columns>
                                <asp:BoundField DataField="OrderID" HeaderText="Order" />
                                <asp:BoundField DataField="CreatedAt" HeaderText="Date" DataFormatString="{0:MMM dd, yyyy}" />
                                <asp:BoundField DataField="TotalPrice" HeaderText="Total" DataFormatString="${0}" />
                                <asp:BoundField DataField="PaymentMethod" HeaderText="Payment" />
                                <asp:TemplateField HeaderText="Status">
                                    <ItemTemplate>
                                        <span class="badge bg-info"><%# Eval("Status") %></span>
                                    </ItemTemplate>
                                </asp:TemplateField>
                                <asp:TemplateField HeaderText="Action">
                                    <ItemTemplate>
                                        <asp:Button ID="btnCancel" runat="server" Text="Cancel" CssClass="btn btn-sm btn-danger"
                                            CommandName="CancelOrder" CommandArgument='<%# Eval("OrderID") %>' OnClientClick="return confirm('Are you sure you want to cancel this order?');" />
                                    </ItemTemplate>
                                </asp:TemplateField>
                            </Columns>
                        </asp:GridView>
                    </div>
                    <!-- Addresses -->
                    <div id="address" class="tab-pane fade">
    <h4>Addresses</h4>

    <!-- Display Section -->
    <div id="viewAddress" runat="server">
        <p><strong>Shipping Address:</strong></p>
        <p><asp:Label ID="lblShipping" runat="server" CssClass="text-muted"></asp:Label></p>

        <p><strong>Billing Address:</strong></p>
        <p><asp:Label ID="lblBilling" runat="server" CssClass="text-muted"></asp:Label></p>

        <asp:Button ID="btnEditAddress" runat="server" Text="Edit Address" CssClass="btn btn-warning"
            OnClick="btnEditAddress_Click" />
    </div>

    <!-- Edit Section -->
    <div id="editAddress" runat="server" style="display:none; margin-top:10px;">
        <h5>Edit Address</h5>

        <label>Shipping Address</label>
        <asp:TextBox ID="txtShipping" runat="server" CssClass="form-control" TextMode="MultiLine"></asp:TextBox>

        <label class="mt-2">Billing Address</label>
        <asp:TextBox ID="txtBilling" runat="server" CssClass="form-control" TextMode="MultiLine"></asp:TextBox>

        <br />
        <asp:Button ID="btnUpdateAddress" runat="server" Text="Update" CssClass="btn btn-success"
            OnClick="btnUpdateAddress_Click" />

        <asp:Button ID="btnCancelEdit" runat="server" Text="Cancel" CssClass="btn btn-secondary ms-2"
            OnClick="btnCancelEdit_Click" />
        <br /><br />
        <asp:Label ID="lblAddressMsg" runat="server" Font-Bold="true"></asp:Label>
    </div>
</div>

                </div>
            </div>
        </div>
    </div>
</asp:Content>
