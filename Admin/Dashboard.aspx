<%@ Page Title="" Language="C#" MasterPageFile="~/Admin/AdminLayout.master" AutoEventWireup="true" CodeBehind="Dashboard.aspx.cs" Inherits="Serena.Admin.Dashboard" %>

<asp:Content ID="Content1" ContentPlaceHolderID="AdminContent" runat="server">
    <style>
        .stat-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
            gap: 20px;
            margin-bottom: 30px;
        }

        .stat-card {
            background: #fff;
            padding: 20px;
            border-radius: 12px;
            border: 1px solid #e2e8f0;
            transition: transform 0.2s;
        }

            .stat-card:hover {
                transform: translateY(-3px);
            }

        .stat-label {
            font-size: 0.85rem;
            color: #64748b;
            font-weight: 600;
            text-transform: uppercase;
            margin-bottom: 8px;
            display: block;
        }

        .stat-value {
            font-size: 1.75rem;
            font-weight: 700;
            color: #1e293b;
        }

        /* Subtle accent colors */
        .accent-products {
            border-top: 4px solid #3b82f6;
        }

        .accent-orders {
            border-top: 4px solid #689f38;
        }

        .accent-users {
            border-top: 4px solid #06b6d4;
        }

        .accent-feedback {
            border-top: 4px solid #f59e0b;
        }

        .table-container {
            background: #fff;
            border-radius: 12px;
            overflow: hidden;
        }

        .grid-view-header {
            background: #f8fafc;
            padding: 15px 20px;
            border-bottom: 1px solid #e2e8f0;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }
    </style>

    <div class="d-flex justify-content-between align-items-center mb-4">
        <h2 style="font-weight: 700; color: #1e293b; margin: 0;">System Overview</h2>
        <asp:LinkButton ID="btnExport" runat="server" CssClass="btn-sm" Style="text-decoration: none; color: #64748b; border: 1px solid #e2e8f0; padding: 8px 15px; border-radius: 6px; background: #fff;">
            <i class="fas fa-file-export"></i> Export Report
        </asp:LinkButton>
    </div>

    <div class="stat-grid">
        <div class="stat-card accent-products">
            <span class="stat-label">Total Products</span>
            <div class="stat-value">
                <asp:Literal ID="litTotalProducts" runat="server" Text="0"></asp:Literal></div>
        </div>
        <div class="stat-card accent-orders">
            <span class="stat-label">Total Orders</span>
            <div class="stat-value">
                <asp:Literal ID="litTotalOrders" runat="server" Text="0"></asp:Literal></div>
        </div>
        <div class="stat-card accent-users">
            <span class="stat-label">Total Users</span>
            <div class="stat-value">
                <asp:Literal ID="litTotalUsers" runat="server" Text="0"></asp:Literal></div>
        </div>
        <div class="stat-card accent-feedback">
            <span class="stat-label">Feedback</span>
            <div class="stat-value">
                <asp:Literal ID="litTotalFeedback" runat="server" Text="0"></asp:Literal></div>
        </div>
    </div>

    <div class="table-container">
        <div class="grid-view-header">
            <h5 style="margin: 0; font-weight: 600;">Recent Transactions</h5>
            <a href="Orders.aspx" style="font-size: 0.8rem; color: #689f38; text-decoration: none;">View All</a>
        </div>
        <div style="padding: 10px;">
            <asp:GridView ID="gvOrders" runat="server" CssClass="table"
                AutoGenerateColumns="False" GridLines="None" Width="100%" HeaderStyle-CssClass="text-muted small text-uppercase">
                <Columns>
                    <asp:BoundField DataField="OrderID" HeaderText="Order ID" />
                    <asp:BoundField DataField="FullName" HeaderText="Customer" />
                    <asp:BoundField DataField="OrderDate" HeaderText="Date" DataFormatString="{0:MMM dd, yyyy}" />
                    <asp:BoundField DataField="TotalAmount" HeaderText="Amount" DataFormatString="${0:N2}" />
                    <asp:TemplateField HeaderText="Status">
                        <ItemTemplate>
                            <asp:Label ID="lblOrderStatus" runat="server"
                                Text='<%# Eval("OrderStatus") %>'
                                CssClass='<%# Eval("OrderStatus").ToString() == "Pending" ? "status-pending" : "status-complete" %>'>
                            </asp:Label>
                        </ItemTemplate>
                    </asp:TemplateField>
                </Columns>
                <EmptyDataTemplate>
                    <div style="text-align: center; padding: 20px; color: #64748b;">No recent orders found.</div>
                </EmptyDataTemplate>
            </asp:GridView>
        </div>
    </div>
</asp:Content>
