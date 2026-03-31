<%@ Page Title="" Language="C#" MasterPageFile="~/Master/Site.Master" AutoEventWireup="true" CodeBehind="Orders.aspx.cs" Inherits="Serena.User.Orders" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        .orders-wrapper {
            padding: 40px 0;
        }

        .page-title {
            font-weight: 700;
            color: #2c3e50;
            margin-bottom: 25px;
        }

        .order-card {
            background: #fff;
            border-radius: 16px;
            box-shadow: 0 8px 24px rgba(0,0,0,0.08);
            padding: 25px;
            margin-bottom: 25px;
            border: 1px solid #eee;
        }

        .order-top {
            display: flex;
            justify-content: space-between;
            align-items: center;
            flex-wrap: wrap;
            gap: 10px;
            margin-bottom: 18px;
            border-bottom: 1px solid #eee;
            padding-bottom: 15px;
        }

        .order-id {
            font-size: 1.2rem;
            font-weight: 700;
            color: #333;
        }

        .order-date {
            color: #777;
            font-size: 0.95rem;
        }

        .order-meta {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(220px, 1fr));
            gap: 12px;
            margin-bottom: 20px;
        }

        .meta-box {
            background: #f8f9fa;
            border-radius: 12px;
            padding: 14px 16px;
            border: 1px solid #eee;
        }

            .meta-box strong {
                display: block;
                color: #333;
                margin-bottom: 5px;
            }

        .items-title {
            font-weight: 600;
            margin-bottom: 15px;
            color: #2c3e50;
        }

        .order-item {
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: 12px 0;
            border-bottom: 1px dashed #ddd;
            gap: 15px;
        }

            .order-item:last-child {
                border-bottom: none;
            }

        .item-name {
            font-weight: 500;
            color: #333;
        }

        .item-details {
            color: #666;
            font-size: 0.95rem;
        }

        .order-total {
            text-align: right;
            margin-top: 20px;
            font-size: 1.1rem;
            font-weight: 700;
            color: #198754;
        }

        .status-badge {
            padding: 7px 14px;
            border-radius: 50px;
            font-size: 0.85rem;
            font-weight: 600;
            display: inline-block;
        }

        .status-pending {
            background: #fff3cd;
            color: #856404;
        }

        .status-processing {
            background: #cfe2ff;
            color: #084298;
        }

        .status-shipped {
            background: #d1e7dd;
            color: #0f5132;
        }

        .status-delivered {
            background: #d4edda;
            color: #155724;
        }

        .status-cancelled {
            background: #f8d7da;
            color: #842029;
        }

        .status-default {
            background: #e2e3e5;
            color: #41464b;
        }

        .empty-orders {
            background: #fff;
            border-radius: 16px;
            padding: 40px;
            text-align: center;
            box-shadow: 0 8px 24px rgba(0,0,0,0.08);
        }

            .empty-orders h4 {
                margin-bottom: 10px;
                color: #2c3e50;
            }

            .empty-orders p {
                color: #777;
            }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder2" runat="server">
</asp:Content>

<asp:Content ID="Content3" ContentPlaceHolderID="MainContent" runat="server">
    <div class="container orders-wrapper">
        <h2 class="page-title">My Order History</h2>

        <asp:Label ID="lblMessage" runat="server" CssClass="text-danger fw-semibold d-block mb-3"></asp:Label>

        <asp:Repeater ID="rptOrders" runat="server" OnItemDataBound="rptOrders_ItemDataBound">
            <ItemTemplate>
                <div class="order-card">
                    <div class="order-top">
                        <div>
                            <div class="order-id">Order #<%# Eval("OrderID") %></div>
                            <div class="order-date">
                                Placed on <%# Convert.ToDateTime(Eval("OrderDate")).ToString("dd MMM yyyy, hh:mm tt") %>
                            </div>
                        </div>

                        <div>
                            <span class='<%# "status-badge " + 
    (Eval("OrderStatus").ToString().ToLower() == "pending" ? "status-pending" :
    Eval("OrderStatus").ToString().ToLower() == "processing" ? "status-processing" :
    Eval("OrderStatus").ToString().ToLower() == "shipped" ? "status-shipped" :
    Eval("OrderStatus").ToString().ToLower() == "delivered" ? "status-delivered" :
    Eval("OrderStatus").ToString().ToLower() == "cancelled" ? "status-cancelled" :
    "status-default") %>'>
                        </div>
                    </div>

                    <div class="order-meta">
                        <div class="meta-box">
                            <strong>Payment Method</strong>
                            <%# Eval("PaymentMethod") %>
                        </div>

                        <div class="meta-box">
                            <strong>Delivery Address</strong>
                            <%# Eval("DeliveryAddress") %>
                        </div>

                        <div class="meta-box">
                            <strong>Total Amount</strong>
                            $<%# Convert.ToDecimal(Eval("TotalAmount")).ToString("0.00") %>
                        </div>
                    </div>

                    <div class="items-title">Ordered Items</div>

                    <asp:Repeater ID="rptOrderItems" runat="server">
                        <ItemTemplate>
                            <div class="order-item">
                                <div>
                                    <div class="item-name"><%# Eval("ProductName") %></div>
                                    <div class="item-details">
                                        Quantity: <%# Eval("Quantity") %> × $<%# Convert.ToDecimal(Eval("UnitPrice")).ToString("0.00") %>
                                    </div>
                                </div>
                                <div class="fw-semibold">
                                    $<%# Convert.ToDecimal(Eval("SubTotal")).ToString("0.00") %>
                                </div>
                            </div>
                        </ItemTemplate>
                    </asp:Repeater>

                    <div class="order-total">
                        Total: $<%# Convert.ToDecimal(Eval("TotalAmount")).ToString("0.00") %>
                    </div>
                </div>
            </ItemTemplate>
        </asp:Repeater>

        <asp:Panel ID="pnlNoOrders" runat="server" Visible="false" CssClass="empty-orders">
            <h4>No Orders Found</h4>
            <p>You haven't placed any orders yet.</p>
            <a href="/Products.aspx" class="btn btn-success mt-3">Shop Now</a>
        </asp:Panel>
    </div>
</asp:Content>

<asp:Content ID="Content4" ContentPlaceHolderID="ScriptContent" runat="server">
</asp:Content>
