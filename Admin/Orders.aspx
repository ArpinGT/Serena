<%@ Page Title="" Language="C#" MasterPageFile="~/Admin/AdminLayout.master" AutoEventWireup="true" CodeBehind="Orders.aspx.cs" Inherits="Serena.Admin.Orders" %>


<asp:Content ID="Content1" ContentPlaceHolderID="AdminContent" runat="server">
    <style>
        .orders-header {
            margin-bottom: 25px;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

            .orders-header h2 {
                font-weight: 700;
                color: #1e293b;
                margin: 0;
            }

        .filter-section {
            display: flex;
            align-items: center;
            gap: 10px;
        }

        .filter-label {
            font-size: 0.85rem;
            font-weight: 600;
            color: #64748b;
        }

        .dropdown-custom {
            padding: 8px 12px;
            border-radius: 8px;
            border: 1px solid #e2e8f0;
            font-size: 0.9rem;
            color: #1e293b;
            outline: none;
            background: #fff;
        }

        .table-orders {
            width: 100%;
            border-collapse: collapse;
            margin-top: 10px;
        }

            .table-orders th {
                text-align: left;
                background: #f8fafc;
                padding: 12px 20px;
                color: #64748b;
                font-size: 0.75rem;
                text-transform: uppercase;
                font-weight: 700;
            }

            .table-orders td {
                padding: 16px 20px;
                border-bottom: 1px solid #f1f5f9;
                vertical-align: middle;
                font-size: 0.9rem;
                color: #334155;
            }

        .btn-view {
            padding: 6px 14px;
            border-radius: 6px;
            font-size: 0.85rem;
            font-weight: 600;
            border: 1px solid #e2e8f0;
            background: #fff;
            color: #64748b;
            text-decoration: none;
            display: inline-block;
            transition: all 0.2s;
        }

            .btn-view:hover {
                background: #f8fafc;
                color: #689f38;
                border-color: #689f38;
            }
    </style>

    <div class="orders-header">
        <div>
            <h2>Orders Management</h2>
            <p class="text-muted small">Track and process customer transactions.</p>
        </div>
        <div class="filter-section">
            <span class="filter-label">Filter Status:</span>
            <asp:DropDownList ID="ddlStatus" runat="server" CssClass="dropdown-custom" AutoPostBack="True" OnSelectedIndexChanged="ddlStatus_SelectedIndexChanged">
                <asp:ListItem Text="All Orders" Value="All" />
                <asp:ListItem Text="Pending" Value="Pending" />
                <asp:ListItem Text="Processing" Value="Processing" />
                <asp:ListItem Text="Completed" Value="Completed" />
                <asp:ListItem Text="Cancelled" Value="Cancelled" />
            </asp:DropDownList>
        </div>
    </div>

    <div class="card-container" style="background: #fff; border-radius: 12px; border: 1px solid #e2e8f0; overflow: hidden;">
        <asp:GridView ID="gvOrders" runat="server" AutoGenerateColumns="False"
            GridLines="None" CssClass="table-orders" OnRowCommand="gvOrders_RowCommand">
            <Columns>
                <asp:BoundField DataField="OrderID" HeaderText="Order ID" />

                <asp:TemplateField HeaderText="Customer">
                    <ItemTemplate>
                        <div style="font-weight: 600;"><%# Eval("CustomerName") %></div>
                    </ItemTemplate>
                </asp:TemplateField>

                <asp:BoundField DataField="OrderDate" HeaderText="Date" DataFormatString="{0:MMM dd, yyyy}" />

                <asp:TemplateField HeaderText="Total">
                    <ItemTemplate>
                        <span style="font-weight: 700; color: #1e293b;">$<%# Eval("TotalAmount", "{0:N2}") %></span>
                    </ItemTemplate>
                </asp:TemplateField>

                <asp:TemplateField HeaderText="Status">
                    <ItemTemplate>
                        <asp:Label ID="lblStatus" runat="server"
                            Text='<%# Eval("Status") %>'
                            CssClass='<%# GetStatusStyle(Eval("Status").ToString()) %>'>
                        </asp:Label>
                    </ItemTemplate>
                </asp:TemplateField>

                <asp:TemplateField HeaderText="Actions">
                    <ItemTemplate>
                        <asp:LinkButton ID="btnView" runat="server" CommandName="ViewOrder"
                            CommandArgument='<%# Eval("OrderID") %>' CssClass="btn-view">
                            <i class="fas fa-eye"></i> Details
                        </asp:LinkButton>
                    </ItemTemplate>
                </asp:TemplateField>
            </Columns>
            <EmptyDataTemplate>
                <div style="padding: 50px; text-align: center; color: #94a3b8;">
                    <i class="fas fa-box-open" style="font-size: 2rem; margin-bottom: 10px; display: block;"></i>
                    No orders found for the selected status.
                </div>
            </EmptyDataTemplate>
        </asp:GridView>
    </div>
</asp:Content>
