<%@ Page Title="" Language="C#" MasterPageFile="~/Master/Site.Master" AutoEventWireup="true" CodeBehind="Products.aspx.cs" Inherits="Serena.Products" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>

<asp:Content ID="Content3" ContentPlaceHolderID="MainContent" runat="server">
    <!-- Breadcrumb -->
    <div class="breadcrumb-section">
        <nav aria-label="breadcrumb">
            <ol class="breadcrumb">
                <li class="breadcrumb-item"><a href="#">Home</a></li>
                <li class="breadcrumb-item active" aria-current="page">Shop</li>
            </ol>
        </nav>
        <h1>Shop Our Collection</h1>
    </div>

    <div class="mb-5">
        <div class="row">
            <!-- Filter Sidebar -->
            <div class="col-lg-3">
                <div class="filter-sidebar">
                    <h5><i class="fas fa-filter me-2"></i>Filters</h5>

                    <!-- Search Filter -->
                    <div class="filter-group">
                        <label class="fw-bold mb-2">Search Products</label>
                        <asp:TextBox ID="txtSearch" runat="server" CssClass="form-control" placeholder="Search by name..." AutoPostBack="true" OnTextChanged="FilterChanged"></asp:TextBox>
                    </div>

                    <!-- Price Filter -->
                    <div class="filter-group">
                        <label class="fw-bold mb-2">Max Price</label>
                        <asp:TextBox ID="txtMaxPrice" runat="server" CssClass="form-control" placeholder="50" AutoPostBack="true" OnTextChanged="FilterChanged"></asp:TextBox>
                    </div>

                    <button id="resetFilters" class="btn btn-outline-secondary w-100 mt-3" runat="server" onserverclick="ResetFilters_ServerClick">
                        <i class="fas fa-undo-alt me-2"></i>Reset Filters
                    </button>
                </div>
            </div>

            <!-- Product Grid -->
            <div class="col-lg-9">
                <p class="text-muted mb-0" id="resultsCount">
                    Showing
                    <asp:Label ID="lblResultCount" runat="server"></asp:Label>
                    products
                </p>

                <div class="row g-4">
                    <asp:Repeater ID="rptProducts" runat="server">
                        <ItemTemplate>
                            <div class="col-md-6 col-lg-4">
                                <div class="product-card">
                                    <img src='<%# string.IsNullOrEmpty(Eval("ImageURL").ToString()) 
? "https://placehold.co/400x300/e9ecef/6c757d?text=No+Image" 
: "/Upload/images/product/" + Eval("ImageURL") %>'
                                        alt='<%# Eval("ProductName") %>' class="product-img" />
                                    <div class="card-body">
                                        <h5 class="product-title"><%# Eval("ProductName") %></h5>
                                        <p class="product-desc"><%# Eval("Description") %></p>
                                        <div class="product-price">$<%# Eval("Price") %></div>
                                        <asp:Button ID="btnAddCart" runat="server" CssClass="btn-add-cart" Text="Add to Cart"
                                            CommandArgument='<%# Eval("ProductID") %>' OnClick="btnAddCart_Click" />
                                    </div>
                                </div>
                            </div>
                        </ItemTemplate>
                    </asp:Repeater>
                </div>
            </div>
        </div>
    </div>
</asp:Content>
