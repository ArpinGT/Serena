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
            <asp:Panel ID="pnlEmptyCart" runat="server" CssClass="text-center py-5" Visible="false">
                <h4>Your cart is empty</h4>
                <p class="text-muted">Looks like you haven't added anything yet.</p>
                <button type="button" class="btn-warm-green" id="btnEmptyContinueShopping">
                    Continue Shopping
                </button>
            </asp:Panel>

            <!-- Cart Items -->
            <div class="col-lg-8" id="cartItemsContainer" runat="server">
                <asp:Repeater ID="rptCartItems" runat="server" OnItemCommand="rptCartItems_ItemCommand">
                    <ItemTemplate>
                        <div class="cart-item">
                            <img src='<%# string.IsNullOrEmpty(Eval("ImageURL").ToString()) 
                                ? ResolveUrl("~/Images/no-image.png") 
                                : ResolveUrl("~/Uploads/images/product/" + Eval("ImageURL")) %>' 
                                alt='<%# Eval("ProductName") %>' class="item-img">

                            <div class="item-details flex-grow-1">
                                <h6><%# Eval("ProductName") %></h6>
                                <p><%# Eval("Description") %></p>
                            </div>

                            <div class="fw-bold me-4 item-total">
                                $<%# (Convert.ToDecimal(Eval("Price")) * Convert.ToInt32(Eval("Quantity"))).ToString("0.00") %>
                            </div>

                            <div class="quantity-control me-3 d-flex align-items-center gap-1">
                                <asp:LinkButton ID="btnMinus" runat="server" CssClass="btn-qty qty-minus"
                                    CommandName="DecreaseQty" CommandArgument='<%# Eval("ProductID") %>'>-</asp:LinkButton>

                                <input type="text" value='<%# Eval("Quantity") %>' class="qty-input" readonly />

                                <asp:LinkButton ID="btnPlus" runat="server" CssClass="btn-qty qty-plus"
                                    CommandName="IncreaseQty" CommandArgument='<%# Eval("ProductID") %>'>+</asp:LinkButton>
                            </div>

                            <asp:LinkButton ID="btnRemove" runat="server" CssClass="btn btn-outline-secondary btn-sm btn-remove"
                                CommandName="RemoveItem" CommandArgument='<%# Eval("ProductID") %>'>
                                Remove
                            </asp:LinkButton>
                        </div>
                    </ItemTemplate>
                </asp:Repeater>
            </div>

            <!-- Summary -->
            <div class="col-lg-4">
                <div class="summary-card" id="summaryCard" runat="server">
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

            let btnContinueShopping = document.getElementById("btnContinueShopping");
            if (btnContinueShopping) {
                btnContinueShopping.addEventListener("click", function () {
                    window.location.href = "/Products.aspx";
                });
            }

            let btnEmptyContinueShopping = document.getElementById("btnEmptyContinueShopping");
            if (btnEmptyContinueShopping) {
                btnEmptyContinueShopping.addEventListener("click", function () {
                    window.location.href = "/Products.aspx";
                });
            }

            let btnCheckout = document.getElementById("btnCheckout");
            if (btnCheckout) {
                btnCheckout.addEventListener("click", function () {
                    window.location.href = "/User/Checkout.aspx";
                });
            }
        });
    </script>
</asp:Content>