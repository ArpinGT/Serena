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

        /* Modal */
        .modal-overlay {
            position: fixed;
            inset: 0;
            background: rgba(15, 23, 42, 0.55);
            display: flex;
            justify-content: center;
            align-items: center;
            z-index: 9999;
            padding: 20px;
            height: 100%;
            width: 100%;
        }

        .modal-card {
            width: 100%;
            max-width: 850px;
            background: #fff;
            border-radius: 16px;
            overflow: auto;
            box-shadow: 0 25px 50px rgba(0,0,0,0.15);
            max-height: 90vh;
            border-radius: 10px;
            clip-path: content-box;
        }

        .modal-header {
            padding: 20px 24px;
            border-bottom: 1px solid #e2e8f0;
            display: flex;
            justify-content: space-between;
            align-items: center;
            border-radius: 10px 10px 0px 0px;
        }

        .modal-title {
            margin: 0;
            font-size: 1.2rem;
            font-weight: 700;
            color: #1e293b;
        }

        .modal-body {
            padding: 24px;
        }

        .detail-grid {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 16px 24px;
            margin-bottom: 24px;
        }

        .detail-box {
            background: #f8fafc;
            border: 1px solid #e2e8f0;
            border-radius: 10px;
            padding: 14px 16px;
        }

        .detail-label {
            font-size: 0.75rem;
            text-transform: uppercase;
            color: #64748b;
            margin-bottom: 6px;
            font-weight: 700;
        }

        .detail-value {
            font-size: 0.95rem;
            color: #1e293b;
            font-weight: 600;
        }

        .items-table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 10px;
            border: 1px solid #e2e8f0;
            border-radius: 12px;
            overflow: hidden;
        }

            .items-table th {
                background: #f8fafc;
                padding: 12px 16px;
                text-align: left;
                font-size: 0.75rem;
                text-transform: uppercase;
                color: #64748b;
            }

            .items-table td {
                padding: 14px 16px;
                border-top: 1px solid #f1f5f9;
                color: #334155;
                font-size: 0.9rem;
            }

        .status-update-box {
            margin-top: 24px;
            padding: 18px;
            border: 1px solid #e2e8f0;
            border-radius: 12px;
            background: #fafafa;
        }

        .btn-save {
            background: #689f38;
            color: white;
            border: none;
            padding: 10px 18px;
            border-radius: 8px;
            font-weight: 600;
            cursor: pointer;
        }

            .btn-save:hover {
                background: #558b2f;
            }

        .btn-cancel {
            background: #f1f5f9;
            color: #64748b;
            border: none;
            padding: 10px 18px;
            border-radius: 8px;
            font-weight: 600;
            cursor: pointer;
            margin-right: 10px;
        }

            .btn-cancel:hover {
                background: #e2e8f0;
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

    <!-- MODAL -->
    <asp:Panel ID="pnlOrderModal" runat="server" Visible="false" CssClass="modal-overlay">
        <div class="modal-card">
            <div class="modal-header">
                <h3 class="modal-title">Order Details</h3>
                <asp:Button ID="btnCloseTop" runat="server" Text="✕" OnClick="btnCloseModal_Click"
                    Style="background: none; border: none; font-size: 20px; cursor: pointer; color: #64748b;" />
            </div>

            <div class="modal-body">
                <asp:HiddenField ID="hfOrderID" runat="server" />

                <div class="detail-grid">
                    <div class="detail-box">
                        <div class="detail-label">Order ID</div>
                        <div class="detail-value">#<asp:Literal ID="lblOrderID" runat="server"></asp:Literal></div>
                    </div>

                    <div class="detail-box">
                        <div class="detail-label">Order Date</div>
                        <div class="detail-value">
                            <asp:Literal ID="lblOrderDate" runat="server"></asp:Literal></div>
                    </div>

                    <div class="detail-box">
                        <div class="detail-label">Customer Name</div>
                        <div class="detail-value">
                            <asp:Literal ID="lblCustomerName" runat="server"></asp:Literal></div>
                    </div>

                    <div class="detail-box">
                        <div class="detail-label">Email</div>
                        <div class="detail-value">
                            <asp:Literal ID="lblCustomerEmail" runat="server"></asp:Literal></div>
                    </div>

                    <div class="detail-box">
                        <div class="detail-label">Phone</div>
                        <div class="detail-value">
                            <asp:Literal ID="lblCustomerPhone" runat="server"></asp:Literal></div>
                    </div>

                    <div class="detail-box">
                        <div class="detail-label">Payment Method</div>
                        <div class="detail-value">
                            <asp:Literal ID="lblPaymentMethod" runat="server"></asp:Literal></div>
                    </div>

                    <div class="detail-box" style="grid-column: span 2;">
                        <div class="detail-label">Delivery Address</div>
                        <div class="detail-value">
                            <asp:Literal ID="lblDeliveryAddress" runat="server"></asp:Literal></div>
                    </div>

                    <div class="detail-box" style="grid-column: span 2;">
                        <div class="detail-label">Total Amount</div>
                        <div class="detail-value">
                            <asp:Literal ID="lblTotalAmount" runat="server"></asp:Literal></div>
                    </div>
                </div>

                <h4 style="margin-bottom: 10px; color: #1e293b;">Ordered Items</h4>
                <asp:GridView ID="gvOrderItems" runat="server" AutoGenerateColumns="False" CssClass="items-table" GridLines="None">
                    <Columns>
                        <asp:BoundField DataField="ProductName" HeaderText="Product" />
                        <asp:BoundField DataField="Quantity" HeaderText="Qty" />
                        <asp:BoundField DataField="UnitPrice" HeaderText="Unit Price" DataFormatString="${0:N2}" />
                        <asp:BoundField DataField="SubTotal" HeaderText="Subtotal" DataFormatString="${0:N2}" />
                    </Columns>
                </asp:GridView>

                <div class="status-update-box">
                    <h5 style="margin-top: 0; color: #1e293b;">Update Order Status</h5>
                    <div style="display: flex; gap: 12px; align-items: center; flex-wrap: wrap;">
                        <asp:DropDownList ID="ddlUpdateStatus" runat="server" CssClass="dropdown-custom">
                            <asp:ListItem Text="Pending" Value="Pending" />
                            <asp:ListItem Text="Processing" Value="Processing" />
                            <asp:ListItem Text="Completed" Value="Completed" />
                            <asp:ListItem Text="Cancelled" Value="Cancelled" />
                        </asp:DropDownList>

                        <asp:Button ID="btnUpdateStatus" runat="server" Text="Update Status"
                            CssClass="btn-save" OnClick="btnUpdateStatus_Click" />
                    </div>
                </div>

                <div style="margin-top: 25px; text-align: right;">
                    <asp:Button ID="btnCloseModal" runat="server" Text="Close" CssClass="btn-cancel" OnClick="btnCloseModal_Click" />
                </div>
            </div>
        </div>
    </asp:Panel>
</asp:Content>
