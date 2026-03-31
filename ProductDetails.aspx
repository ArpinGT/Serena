<%@ Page Title="" Language="C#" MasterPageFile="~/Master/Site.Master" AutoEventWireup="true" CodeBehind="ProductDetails.aspx.cs" Inherits="Serena.ProductDetails" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        /* Custom Wrapper instead of Bootstrap Container */
        .pd-wrapper {
            max-width: 1200px;
            margin: 40px auto;
            padding: 0 20px;
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 40px;
        }

        .pd-image-section {
            background: #f8fafc;
            border-radius: 16px;
            padding: 20px;
            display: flex;
            align-items: center;
            justify-content: center;
            border: 1px solid #e2e8f0;
        }

        .pd-image-section img {
            max-width: 100%;
            height: auto;
            border-radius: 8px;
            transition: transform 0.3s ease;
        }

        .pd-info-card {
            padding: 20px;
        }

        .pd-badge {
            display: inline-block;
            background: #e3f2fd;
            color: #1976d2;
            padding: 4px 12px;
            border-radius: 20px;
            font-size: 0.85rem;
            font-weight: 600;
            margin-bottom: 15px;
        }

        .pd-title { font-size: 2.5rem; font-weight: 700; color: #1e293b; margin-bottom: 10px; }
        .pd-price { font-size: 1.8rem; font-weight: 600; color: #689f38; margin-bottom: 20px; }
        .pd-desc { font-size: 1.05rem; color: #64748b; line-height: 1.6; margin-bottom: 30px; }

        .pd-stock-status { margin-bottom: 20px; font-weight: 500; }
        .text-success { color: #689f38; }
        .text-danger { color: #dc3545; }

        .qty-input {
            width: 80px;
            padding: 10px;
            border: 1px solid #cbd5e1;
            border-radius: 6px;
            margin-right: 15px;
        }

        .btn-add-cart {
            background-color: #689f38;
            color: white;
            padding: 12px 40px;
            border: none;
            border-radius: 8px;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s ease;
        }

        .btn-add-cart:hover { background-color: #558b2f; transform: translateY(-2px); }

        @media (max-width: 768px) {
            .pd-wrapper { grid-template-columns: 1fr; }
        }
    </style>
</asp:Content>

<asp:Content ID="Content3" ContentPlaceHolderID="MainContent" runat="server">
    <div class="pd-wrapper">
        <div class="pd-image-section">
            <asp:Image ID="imgProduct" runat="server" ImageUrl="~/Images/placeholder.png" AlternateText="Product Image" />
        </div>

        <div class="pd-info-card">
            <asp:Label ID="lblCategory" runat="server" CssClass="pd-badge" Text="Product Item"></asp:Label>
            <h1 class="pd-title"><asp:Literal ID="litProductName" runat="server"></asp:Literal></h1>
            <p class="pd-price">$<asp:Literal ID="litPrice" runat="server"></asp:Literal></p>
            
            <p class="pd-desc">
                <asp:Literal ID="litDescription" runat="server"></asp:Literal>
            </p>

            <div class="pd-stock-status">
                Availability: <asp:Label ID="lblStockStatus" runat="server"></asp:Label>
            </div>

            <hr style="border: 0; border-top: 1px solid #e2e8f0; margin: 30px 0;" />

            <div class="d-flex align-items-center">
                <asp:TextBox ID="txtQty" runat="server" TextMode="Number" Text="1" CssClass="qty-input" min="1"></asp:TextBox>
                <asp:Button ID="btnAddToCart" runat="server" Text="Add to Cart" CssClass="btn-add-cart" OnClick="btnAddToCart_Click" />
            </div>

            <asp:Label ID="lblMsg" runat="server" CssClass="d-block mt-3"></asp:Label>
        </div>
    </div>
</asp:Content>