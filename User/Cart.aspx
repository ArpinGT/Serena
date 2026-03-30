<%@ Page Title="" Language="C#" MasterPageFile="~/Master/Site.Master" AutoEventWireup="true" CodeBehind="Cart.aspx.cs" Inherits="Serena.User.Cart" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder2" runat="server">
</asp:Content>
<asp:Content ID="Content3" ContentPlaceHolderID="MainContent" runat="server">
    <!-- ========== BREADCRUMB SECTION WITH TITLE ========== -->
    <div class="breadcrumb-section">
        <nav aria-label="breadcrumb">
            <ol class="breadcrumb">
                <li class="breadcrumb-item"><a href="#">Home</a></li>
                <li class="breadcrumb-item active" aria-current="page">Cart</li>
            </ol>
        </nav>
        <h1>Cart</h1>
    </div>

    <div class="cart-wrapper">
        <div class="row g-4">
            <!-- Empty State -->
            <div id="emptyCartMessage" class="text-center py-5" style="display: none;">
                <h4>Your cart is empty</h4>
                <p class="text-muted">Looks like you haven't added anything yet.</p>
                <button type="button" class="btn-warm-green" id="btnEmptyContinueShopping">
                    Continue Shopping
    
                </button>
            </div>
            <div class="col-lg-8" id="cartItemsContainer">



                <!-- Cart Item 1 -->
                <div class="cart-item" data-price="19.00">
                    <img src="https://placehold.co/100x100/e2e8f0/64748b?text=Turtle" alt="Wooden Turtle" class="item-img">
                    <div class="item-details flex-grow-1">
                        <h6>Wooden Turtle</h6>
                        <p>Description in some wooden Turtle...</p>
                    </div>
                    <div class="fw-bold me-4 item-total">$19.00</div>
                    <div class="quantity-control me-3">
                        <button type="button" class="btn-qty qty-minus">-</button>
                        <input type="text" value="1" class="qty-input" readonly>
                        <button type="button" class="btn-qty qty-plus">+</button>
                    </div>
                    <button type="button" class="btn btn-outline-secondary btn-sm btn-remove">Remove</button>
                </div>

                <!-- Cart Item 2 -->
                <div class="cart-item" data-price="15.00">
                    <img src="https://placehold.co/100x100/e2e8f0/64748b?text=Necklace" alt="Beaded Necklace" class="item-img">
                    <div class="item-details flex-grow-1">
                        <h6>Beaded Necklace</h6>
                        <p>Description Souvenirs</p>
                    </div>
                    <div class="fw-bold me-4 item-total">$15.00</div>
                    <div class="quantity-control me-3">
                        <button type="button" class="btn-qty qty-minus">-</button>
                        <input type="text" value="1" class="qty-input" readonly>
                        <button type="button" class="btn-qty qty-plus">+</button>
                    </div>
                    <button type="button" class="btn btn-outline-secondary btn-sm btn-remove">Remove</button>
                </div>

                <!-- Cart Item 3 -->
                <div class="cart-item" data-price="15.00">
                    <img src="https://placehold.co/100x100/e2e8f0/64748b?text=Box" alt="Floument" class="item-img">
                    <div class="item-details flex-grow-1">
                        <h6>Serena's Floument</h6>
                        <p>Description Immersation...</p>
                    </div>
                    <div class="fw-bold me-4 item-total">$15.00</div>
                    <div class="quantity-control me-3">
                        <button type="button" class="btn-qty qty-minus">-</button>
                        <input type="text" value="1" class="qty-input" readonly>
                        <button type="button" class="btn-qty qty-plus">+</button>
                    </div>
                    <button type="button" class="btn btn-outline-secondary btn-sm btn-remove">Remove</button>
                </div>

            </div>

            <div class="col-lg-4">
                <div class="summary-card" id="summaryCard">
                    <h5>Order Summary</h5>

                    <div class="d-flex justify-content-between mb-2">
                        <span>Items:</span>
                        <span id="summaryItems">3</span>
                    </div>

                    <div class="d-flex justify-content-between mb-2">
                        <span>Subtotal:</span>
                        <span id="summarySubtotal">$49.00</span>
                    </div>

                    <div class="d-flex justify-content-between mb-3 border-bottom pb-3">
                        <span>Shipping:</span>
                        <span id="summaryShipping">$0.00</span>
                    </div>

                    <div class="d-flex justify-content-between mb-4">
                        <span class="fw-bold">Total:</span>
                        <span class="text-green fw-bold">
                            <span class="text-green" id="summaryTotal">$49.00</span>
                        </span>
                    </div>

                    <button type="button" class="btn-warm-green" id="btnCheckout">Proceed to Checkout</button>
                    <button type="button" class="btn-warm-green" id="btnContinueShopping">Continue Shopping</button>
                </div>
            </div>
        </div>
    </div>
</asp:Content>

<asp:Content ID="Content4" ContentPlaceHolderID="ScriptContent" runat="server">
    <script>
        document.addEventListener("DOMContentLoaded", function () {

            function updateCartSummary() {
                let cartItems = document.querySelectorAll(".cart-item");
                let totalItems = 0;
                let subtotal = 0;
                let shipping = 0;

                cartItems.forEach(function (item) {
                    let price = parseFloat(item.getAttribute("data-price")) || 0;
                    let qtyInput = item.querySelector(".qty-input");
                    let qty = parseInt(qtyInput.value) || 1;

                    let itemTotal = price * qty;
                    totalItems += qty;
                    subtotal += itemTotal;

                    let itemTotalElement = item.querySelector(".item-total");
                    if (itemTotalElement) {
                        itemTotalElement.textContent = "$" + itemTotal.toFixed(2);
                    }
                });

                let total = subtotal + shipping;

                document.getElementById("summaryItems").textContent = totalItems;
                document.getElementById("summarySubtotal").textContent = "$" + subtotal.toFixed(2);
                document.getElementById("summaryShipping").textContent = "$" + shipping.toFixed(2);
                document.getElementById("summaryTotal").textContent = "$" + total.toFixed(2);

                toggleEmptyCart();
            }

            function toggleEmptyCart() {
                let cartItems = document.querySelectorAll(".cart-item");
                let emptyCartMessage = document.getElementById("emptyCartMessage");
                let summaryCard = document.getElementById("summaryCard");

                if (cartItems.length === 0) {
                    emptyCartMessage.style.display = "block";
                    summaryCard.style.display = "none";
                } else {
                    emptyCartMessage.style.display = "block";
                    summaryCard.style.display = "block";
                    emptyCartMessage.style.display = "none";
                }
            }

            // Plus button
            document.querySelectorAll(".qty-plus").forEach(function (button) {
                button.addEventListener("click", function () {
                    let cartItem = this.closest(".cart-item");
                    let qtyInput = cartItem.querySelector(".qty-input");
                    let qty = parseInt(qtyInput.value) || 1;
                    qtyInput.value = qty + 1;
                    updateCartSummary();
                });
            });

            // Minus button
            document.querySelectorAll(".qty-minus").forEach(function (button) {
                button.addEventListener("click", function () {
                    let cartItem = this.closest(".cart-item");
                    let qtyInput = cartItem.querySelector(".qty-input");
                    let qty = parseInt(qtyInput.value) || 1;

                    if (qty > 1) {
                        qtyInput.value = qty - 1;
                        updateCartSummary();
                    }
                });
            });

            // Remove button
            document.querySelectorAll(".btn-remove").forEach(function (button) {
                button.addEventListener("click", function () {
                    let cartItem = this.closest(".cart-item");
                    cartItem.remove();
                    updateCartSummary();
                });
            });

            // Continue Shopping
            document.getElementById("btnContinueShopping").addEventListener("click", function () {
                window.location.href = "/Products.aspx";
            });

            // Empty State Continue Shopping
            document.getElementById("btnEmptyContinueShopping").addEventListener("click", function () {
                window.location.href = "/Products.aspx";
            });

            // Checkout
            document.getElementById("btnCheckout").addEventListener("click", function () {
                window.location.href = "/User/Checkout.aspx";
            });

            // Initial load
            updateCartSummary();
        });
    </script>
</asp:Content>
