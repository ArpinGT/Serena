<%@ Page Title="" Language="C#" MasterPageFile="~/Master/Site.Master" AutoEventWireup="true" CodeBehind="Default.aspx.cs" Inherits="Serena.Default" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder2" runat="server">
</asp:Content>
<asp:Content ID="Content3" ContentPlaceHolderID="MainContent" runat="server">
    <!-- ========== HERO SECTION DIV ========== -->
    <div class="hero-section">
        <h1>Welcome to Serena's Souvenir Sanctuary</h1>
        <p>Explore Unique Handcrafted Souvenirs.</p>
        <a href="/Products.aspx" class="btn-browse">Browse Products</a>
    </div>

    <!-- ========== FEATURED PRODUCTS SECTION DIV ========== -->
<div class="featured-section">
    <h2>Featured Products</h2>
    <div class="row g-4">
        <asp:Repeater ID="rptProducts" runat="server">
            <ItemTemplate>
                <div class="col-md-3 col-sm-6">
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

</asp:Content>
<asp:Content ID="Content4" ContentPlaceHolderID="ScriptContent" runat="server">
</asp:Content>
