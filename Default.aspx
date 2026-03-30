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
        <a href="#" class="btn-browse">Browse Products</a>
    </div>

    <!-- ========== FEATURED PRODUCTS SECTION DIV ========== -->
    <div class="featured-section">
        <h2>Featured Products</h2>
        <div class="row g-4">

            <!-- Product Card 1 -->
            <div class="col-md-3 col-sm-6">
                <div class="product-card">
                    <img src="https://placehold.co/400x300/e9ecef/6c757d?text=Souvenir+Box" alt="Serena Souvenir" class="product-img">
                    <div class="card-body">
                        <h5 class="product-title">Serena Souvenir</h5>
                        <p class="product-desc">Souvenir Decorative Box</p>
                        <div class="product-price">$19.00</div>
                        <button class="btn-add-cart">Add to Cart</button>
                    </div>
                </div>
            </div>

            <!-- Product Card 2 -->
            <div class="col-md-3 col-sm-6">
                <div class="product-card">
                    <img src="https://placehold.co/400x300/e9ecef/6c757d?text=Wooden+Keepsake" alt="Serena Souvenir" class="product-img">
                    <div class="card-body">
                        <h5 class="product-title">Serena Souvenir</h5>
                        <p class="product-desc">Souvenir Decorative Mini</p>
                        <div class="product-price">$15.00</div>
                        <button class="btn-add-cart">Add to Cart</button>
                    </div>
                </div>
            </div>

            <!-- Product Card 3 -->
            <div class="col-md-3 col-sm-6">
                <div class="product-card">
                    <img src="https://placehold.co/400x300/e9ecef/6c757d?text=European+Style" alt="Serena Souvenir" class="product-img">
                    <div class="card-body">
                        <h5 class="product-title">Serena Souvenir</h5>
                        <p class="product-desc">Souvenir Decorative</p>
                        <div class="product-price">€15.00</div>
                        <button class="btn-add-cart">Add to Cart</button>
                    </div>
                </div>
            </div>

            <!-- Product Card 4 -->
            <div class="col-md-3 col-sm-6">
                <div class="product-card">
                    <img src="https://placehold.co/400x300/e9ecef/6c757d?text=Wooden+Box" alt="Wooden Box" class="product-img">
                    <div class="card-body">
                        <h5 class="product-title">Serena Souvenir</h5>
                        <p class="product-desc">1/2" Wooden Box with Lid</p>
                        <div class="product-price">$15.00</div>
                        <button class="btn-add-cart">Add to Cart</button>
                    </div>
                </div>
            </div>

            <!-- Product Card 5 -->
            <div class="col-md-3 col-sm-6">
                <div class="product-card">
                    <img src="https://placehold.co/400x300/e9ecef/6c757d?text=Carved+Artifact" alt="Serena Souvenir" class="product-img">
                    <div class="card-body">
                        <h5 class="product-title">Serena Souvenir</h5>
                        <p class="product-desc">Souvenir Decorative Figurine</p>
                        <div class="product-price">$15.00</div>
                        <button class="btn-add-cart">Add to Cart</button>
                    </div>
                </div>
            </div>

            <!-- Product Card 6 -->
            <div class="col-md-3 col-sm-6">
                <div class="product-card">
                    <img src="https://placehold.co/400x300/e9ecef/6c757d?text=French+Inspired" alt="Serena Souvenir" class="product-img">
                    <div class="card-body">
                        <h5 class="product-title">Serena Souvenir</h5>
                        <p class="product-desc">Souvenir Décoration Fleur</p>
                        <div class="product-price">$15.00</div>
                        <button class="btn-add-cart">Add to Cart</button>
                    </div>
                </div>
            </div>

            <!-- Product Card 7 -->
            <div class="col-md-3 col-sm-6">
                <div class="product-card">
                    <img src="https://placehold.co/400x300/e9ecef/6c757d?text=Artisan+Design" alt="Serena Souvenir" class="product-img">
                    <div class="card-body">
                        <h5 class="product-title">Serena Souvenir</h5>
                        <p class="product-desc">Souvenir Décoratif</p>
                        <div class="product-price">$15.00</div>
                        <button class="btn-add-cart">Add to Cart</button>
                    </div>
                </div>
            </div>

            <!-- Product Card 8: Pandora San Merkum -->
            <div class="col-md-3 col-sm-6">
                <div class="product-card">
                    <img src="https://placehold.co/400x300/e9ecef/6c757d?text=Necklace+Set" alt="Pandora San Merkum" class="product-img">
                    <div class="card-body">
                        <h5 class="product-title">Pandora San Merkum</h5>
                        <p class="product-desc">Decorative necklace set in silver</p>
                        <div class="product-price">$19.00</div>
                        <button class="btn-add-cart">Add to Cart</button>
                    </div>
                </div>
            </div>
        </div>
    </div>

</asp:Content>
<asp:Content ID="Content4" ContentPlaceHolderID="ScriptContent" runat="server">
</asp:Content>
