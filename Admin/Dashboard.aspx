<%@ Page Title="" Language="C#" MasterPageFile="~/Admin/Adminmaster.master" AutoEventWireup="true" CodeFile="Dashboard.aspx.cs" Inherits="Admin_Dashboard" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
    <style>
    body {
        font-family: -apple-system, BlinkMacSystemFont, 'Segoe UI', Roboto, Oxygen, Ubuntu, Cantarell, sans-serif;
        background-color: #F9FAFB;
        color: #1F2937;
        margin: 0;
        padding: 0;
    }

    .content-area {
        width: 100%;
        padding: 32px;
        box-sizing: border-box;
    }

    .section-header h2 {
        font-size: 24px;
        font-weight: 700;
        margin-bottom: 24px;
        color: #1F2937;
    }

    /* Updated for horizontal layout */
    .metrics-grid {
        display: flex;           /* flex layout */
        gap: 20px;               /* spacing between cards */
        flex-wrap: wrap;         /* wrap on smaller screens */
        margin-bottom: 32px;
    }

    .metric-card {
        background-color: white;
        padding: 24px;
        border-radius: 12px;
        border: 1px solid #E5E7EB;
        flex: 1 1 220px;         /* flexible width with minimum 220px */
        margin-bottom: 0;        /* remove extra vertical margin since flex handles spacing */
    }

    .metric-title {
        font-size: 14px;
        color: #6B7280;
        margin-bottom: 8px;
    }

    .metric-value {
        font-size: 28px;
        font-weight: 700;
        color: #1F2937;
        margin-bottom: 8px;
    }

    .metric-change.positive { color: #10B981; }
    .metric-change.negative { color: #EF4444; }

    .metric-subtitle {
        font-size: 12px;
        color: #9CA3AF;
        margin-top: 4px;
    }

    .progress-list {
        margin-top: 12px;
    }

    .progress-item {
        display: flex;
        align-items: center;
        justify-content: space-between;
        margin-bottom: 12px;
    }

    .progress-label { font-size: 14px; color: #6B7280; }
    .progress-value { font-size: 14px; font-weight: 600; color: #1F2937; }
    .progress-bar-container {
        flex: 1;
        height: 8px;
        background-color: #E5E7EB;
        border-radius: 4px;
        margin: 0 12px;
        overflow: hidden;
    }
    .progress-bar {
        height: 100%;
        background-color: #3B82F6;
        border-radius: 4px;
    }

    table {
        width: 100%;
        border-collapse: collapse;
    }
    th, td {
        padding: 16px 12px;
        border-top: 1px solid #E5E7EB;
        text-align: left;
    }
    th { font-size: 12px; color: #6B7280; font-weight: 600; text-transform: uppercase; }
    td { color: #1F2937; }
    tr:hover { background-color: #F9FAFB; }

    .status-badge {
        padding: 4px 12px;
        border-radius: 12px;
        font-size: 12px;
        font-weight: 600;
    }
    .status-badge.success { background-color: #D1FAE5; color: #065F46; }
    .status-badge.warning { background-color: #FEF3C7; color: #92400E; }
    .status-badge.danger { background-color: #FEE2E2; color: #991B1B; }

    .hidden { display: none; }
</style>

</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">



    <div class="dashboard">



        <div class="content-area">
        <div id="sales-section">
            <div class="section-header">
                <h2>Sales Overview</h2>
            </div>

            <div class="metrics-grid">
                <div class="metric-card">
                    <div class="metric-title">Total Revenue</div>
                    <div class="metric-value">
                        <asp:Label ID="lblRevenue" runat="server" Text="$0"></asp:Label>
                    </div>
                    <div class="metric-subtitle">vs last month</div>
                </div>

                <div class="metric-card">
                    <div class="metric-title">Registered Users</div>
                    <div class="metric-value">
                        <asp:Label ID="lblUsers" runat="server" Text="0"></asp:Label>
                    </div>
                    <div class="metric-subtitle">vs last month</div>
                </div>

                <div class="metric-card">
                    <div class="metric-title">Products</div>
                    <div class="metric-value">
                        <asp:Label ID="lblProducts" runat="server" Text="0"></asp:Label>
                    </div>
                    <div class="metric-subtitle">vs last month</div>
                </div>

                <div class="metric-card">
                    <div class="metric-title">Total Orders</div>
                    <div class="metric-value">
                        <asp:Label ID="lblOrders" runat="server" Text="0"></asp:Label>
                    </div>
                    <div class="metric-subtitle">vs last month</div>
                </div>
            </div>

            <div class="table-card">
                <div class="table-header">
                    <h3>Top Products</h3>
                </div>

                <asp:GridView ID="gvTopProducts" runat="server" CssClass="dashboard-table"
                    AutoGenerateColumns="False" GridLines="None">
                    <Columns>
                        <asp:BoundField DataField="ProductName" HeaderText="Product" />
                        <asp:BoundField DataField="Revenue" HeaderText="Revenue" DataFormatString="${0:N0}" />
                        <asp:BoundField DataField="Quantity" HeaderText="Quantity" />
                        <asp:BoundField DataField="Status" HeaderText="Status" />
                    </Columns>
                </asp:GridView>
            </div>
        </div>
    </div>




    </div>

    <script>
        function switchSection(sectionId) {
            // Hide all sections
            const sections = ['sales', 'traffic', 'marketing', 'seo', 'operations', 'customers', 'finance', 'tasks'];
            sections.forEach(section => {
                const element = document.getElementById(section + '-section');
            if (element) {
                element.classList.add('hidden');
            }
        });

        // Show selected section
            const selectedSection = document.getElementById(sectionId + '-section');
        if (selectedSection) {
            selectedSection.classList.remove('hidden');
        }

        // Update active nav item
        document.querySelectorAll('.nav-item').forEach(item => {
            item.classList.remove('active');
        });
        event.target.closest('.nav-item').classList.add('active');
        }
    </script>


</asp:Content>

