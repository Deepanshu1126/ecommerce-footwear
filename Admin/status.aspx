<%@ Page Title="" Language="C#" MasterPageFile="~/Admin/Adminmaster.master" AutoEventWireup="true" CodeFile="status.aspx.cs" Inherits="Admin_status" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
    <style>
        body {
            background-color: #f4f6f9;
        }

        .container {
            max-width: 1400px;
            margin: 40px auto;
            padding: 10px;
            background-color: #ffffff;
            border-radius: 10px;
            box-shadow: 0 4px 12px rgba(0, 0, 0, 0.05);
        }
        h2 {
            color: #2c3e50;
            text-align: center;
            font-weight: 500;
            margin-bottom: 25px;
            font-size: 1.8em;
        }
        .table {
            width: 100%;
            border-collapse: separate;
            border-spacing: 0;
            border-radius: 8px;
            overflow: hidden;
        }
        .table th, .table td {
            padding: 12px 15px;
            text-align: left;
            vertical-align: middle;
            font-size: 0.95em;
        }
        .table th {
            background-color: #34495e;
            color: #ffffff;
            font-weight: 500;
            text-transform: uppercase;
            letter-spacing: 0.5px;
        }
        .table td {
            background-color: #ffffff;
            border-bottom: 1px solid #e9ecef;
        }
        .table tr:hover td {
            background-color: #f8f9fa;
        }
        .text-success {
            display: block;
            text-align: center;
            margin-bottom: 20px;
            font-size: 1em;
            font-weight: 500;
            color: #28a745;
        }
        .btn-primary {
            background-color: #3498db;
            border: none;
            padding: 8px 16px;
            font-size: 0.9em;
            border-radius: 5px;
            transition: background-color 0.3s ease;
        }
        .btn-primary:hover {
            background-color: #2980b9;
        }
        .form-control {
            padding: 6px 12px;
            font-size: 0.9em;
            border-radius: 5px;
            border: 1px solid #ced4da;
            background-color: #f8f9fa;
        }
        .form-control:focus {
            border-color: #3498db;
            box-shadow: 0 0 5px rgba(52, 152, 219, 0.3);
        }
        @media (max-width: 768px) {
            .container {
                margin: 15px;
                padding: 15px;
            }
            .table th, .table td {
                font-size: 0.85em;
                padding: 10px;
            }
            .btn-primary {
                padding: 6px 12px;
                font-size: 0.85em;
            }
            h2 {
                font-size: 1.5em;
            }
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <div class="container">
        <h2>Manage Order Status</h2>
        <asp:Label ID="lblMessage" runat="server" CssClass="text-success"></asp:Label>
        <asp:GridView ID="gvOrders" runat="server" AutoGenerateColumns="False" CssClass="table" OnRowCommand="gvOrders_RowCommand">
            <Columns>
                <asp:BoundField DataField="OrderID" HeaderText="Order ID" ReadOnly="True" />
                <asp:BoundField DataField="FirstName" HeaderText="First Name" />
                <asp:BoundField DataField="LastName" HeaderText="Last Name" />
                <asp:BoundField DataField="Email" HeaderText="Email" />
                <asp:BoundField DataField="TotalPrice" HeaderText="Total Price" DataFormatString="{0:C}" />
                <asp:BoundField DataField="PaymentMethod" HeaderText="Payment Method" />
                <asp:BoundField DataField="CreatedAt" HeaderText="Date" DataFormatString="{0:dd MMM yyyy}" />
                <asp:TemplateField HeaderText="Status">
                    <ItemTemplate>
                        <asp:DropDownList ID="ddlStatus" runat="server" CssClass="form-control" SelectedValue='<%# BindStatus(Eval("Status")) %>'>
                            <asp:ListItem Value="Pending">Pending</asp:ListItem>
                            <asp:ListItem Value="Processing">Processing</asp:ListItem>
                            <asp:ListItem Value="Delivered">Delivered</asp:ListItem>
                            <asp:ListItem Value="Cancelled">Cancelled</asp:ListItem>
                        </asp:DropDownList>
                    </ItemTemplate>
                </asp:TemplateField>
                <asp:TemplateField HeaderText="Action">
                    <ItemTemplate>
                        <asp:Button ID="btnUpdate" runat="server" CommandName="UpdateStatus"
                            CommandArgument='<%# Eval("OrderID") %>' Text="Update" CssClass="btn btn-sm btn-primary" />
                    </ItemTemplate>
                </asp:TemplateField>
            </Columns>
        </asp:GridView>
    </div>
</asp:Content>