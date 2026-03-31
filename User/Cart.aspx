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
                <li class="breadcrumb-item"><a href="<%= ResolveUrl("~/Default.aspx") %>">Home</a></li>
                <li class="breadcrumb-item active" aria-current="page">Cart</li>
            </ol>
        </nav>
        <h1>Cart</h1>
    </div>

    <div class="cart-wrapper">
        <div class="row g-4">

            <!-- Empty State -->
            <asp:Panel ID="pnlEmptyCart" runat="server" CssClass="text-center py-5" style="display: none;">
                <h4>Your cart is empty</h4>
                <p class="text-muted">Looks like you haven't added anything yet.</p>
                <button type="button" class="btn-warm-green" id="btnEmptyContinueShopping">
                    Continue Shopping
                </button>
            </asp:Panel>

            <!-- Cart Items -->
            <div class="col-lg-8" id="cartItemsContainer" runat="server">
                <asp:Repeater ID="rptCartItems" runat="server">
                    <ItemTemplate>
                        <div class="cart-item" data-price='<%# Eval("Price") %>'>
                            <img src='<%# ResolveUrl(Eval("ImageURL").ToString()) %>' alt='<%# Eval("ProductName") %>' class="item-img">
                            <div class="item-details flex-grow-1">
                                <h6><%# Eval("ProductName") %></h6>
                                <p><%# Eval("Description") %></p>
                            </div>
                            <div class="fw-bold me-4 item-total">$<%# (Convert.ToDecimal(Eval("Price")) * Convert.ToInt32(Eval("Quantity"))).ToString("0.00") %></div>
                            <div class="quantity-control me-3">
                                <button type="button" class="btn-qty qty-minus">-</button>
                                <input type="text" value='<%# Eval("Quantity") %>' class="qty-input" readonly>
                                <button type="button" class="btn-qty qty-plus">+</button>
                            </div>
                            <button type="button" class="btn btn-outline-secondary btn-sm btn-remove">Remove</button>
                        </div>
                    </ItemTemplate>
                </asp:Repeater>
            </div>

            <!-- Summary -->
            <div class="col-lg-4">
                <div class="summary-card" id="summaryCard">
                    <h5>Order Summary</h5>

                    <div class="d-flex justify-content-between mb-2">
                        <span>Items:</span>
                        <span id="summaryItems"><%= CartItemCount %></span>
                    </div>

                    <div class="d-flex justify-content-between mb-2">
                        <span>Subtotal:</span>
                        <span id="summarySubtotal">$<%= CartSubtotal.ToString("0.00") %></span>
                    </div>

                    <div class="d-flex justify-content-between mb-3 border-bottom pb-3">
                        <span>Shipping:</span>
                        <span id="summaryShipping">$0.00</span>
                    </div>

                    <div class="d-flex justify-content-between mb-4">
                        <span class="fw-bold">Total:</span>
                        <span class="text-green fw-bold">
                            <span class="text-green" id="summaryTotal">$<%= CartSubtotal.ToString("0.00") %></span>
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
                let emptyCartMessage = document.getElementById("<%= pnlEmptyCart.ClientID %>");
                let summaryCard = document.getElementById("summaryCard");
                let cartContainer = document.getElementById("<%= cartItemsContainer.ClientID %>");

                if (cartItems.length === 0) {
                    emptyCartMessage.style.display = "block";
                    summaryCard.style.display = "none";
                    cartContainer.style.display = "none";
                } else {
                    emptyCartMessage.style.display = "none";
                    summaryCard.style.display = "block";
                    cartContainer.style.display = "block";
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
                window.location.href = "/Default.aspx";
            });

            // Empty State Continue Shopping
            document.getElementById("btnEmptyContinueShopping").addEventListener("click", function () {
                window.location.href = "/Default.aspx";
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