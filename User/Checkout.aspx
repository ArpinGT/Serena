<%@ Page Title="" Language="C#" MasterPageFile="~/Master/Site.Master" AutoEventWireup="true" CodeBehind="Checkout.aspx.cs" Inherits="Serena.User.Checkout" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder2" runat="server">
</asp:Content>
<asp:Content ID="Content3" ContentPlaceHolderID="MainContent" runat="server">
    <div class="container checkout-wrapper">
        <div class="checkout-header">
            <h1 class="h2 mb-0">Checkout & Payment</h1>
        </div>

        <div class="row g-4">
            <div class="col-lg-7">
                <div class="checkout-card">
                    <h5 class="mb-4">1. Choose Payment Method</h5>
                    
                    <div class="payment-method-toggle">
                        <div class="method-option active" id="optCard" onclick="togglePayment('card')">
                            <i>💳</i>
                            <span>Credit Card</span>
                        </div>
                        <div class="method-option" id="optCOD" onclick="togglePayment('cod')">
                            <i>💵</i>
                            <span>Cash on Delivery</span>
                        </div>
                    </div>

                    <div id="cardSection">
                        <input type="text" class="form-control-custom" placeholder="Card Number" />
                        <div class="row g-2">
                            <div class="col-8">
                                <input type="text" class="form-control-custom" placeholder="MM / YY" />
                            </div>
                            <div class="col-4">
                                <input type="text" class="form-control-custom" placeholder="CVV" />
                            </div>
                        </div>
                    </div>

                    <div id="codSection" style="display:none;">
                        <div class="alert alert-light border">
                            <strong>Note:</strong> You will pay in cash when your order is delivered to your doorstep.
                        </div>
                    </div>

                    <hr class="my-4" />
                    
                    <h5 class="mb-3">Billing Address</h5>
                    <div class="p-3 border rounded bg-light">
                        <p class="mb-1"><strong>Serenia Address</strong></p>
                        <p class="text-muted mb-0">4331 Pairmord Street,<br />Camrada, UN</p>
                    </div>
                </div>
            </div>

            <div class="col-lg-5">
                <div class="checkout-card">
                    <h5 class="mb-4">2. Review Your Items</h5>
                    
                    <div class="order-items-mini mb-4">
                        <div class="summary-item">
                            <span>Wooden Turtle (x1)</span>
                            <span>$19.00</span>
                        </div>
                        <div class="summary-item">
                            <span>Beaded Necklace (x1)</span>
                            <span>$15.00</span>
                        </div>
                        <div class="summary-item">
                            <span>Serena's Floument (x1)</span>
                            <span>$15.00</span>
                        </div>
                    </div>

                    <h5 class="mb-3">3. Final Order Total</h5>
                    <div class="total-row d-flex justify-content-between align-items-center">
                        <span>Total:</span>
                        <span class="text-warm-green">$49.00</span>
                    </div>

                    <asp:Button ID="btnPlaceOrder" runat="server" Text="Confirm Payment & Place Order" CssClass="btn-confirm" OnClientClick="return false;" />
                    
                    <div class="text-center mt-3 text-muted" style="font-size: 0.85rem;">
                        <i class="fas fa-lock"></i> Secure Payment via Authorized Gateway
                    </div>
                </div>
            </div>
        </div>
    </div>
</asp:Content>

<asp:Content ID="Content4" ContentPlaceHolderID="ScriptContent" runat="server">
    <script>
        function togglePayment(method) {
            const cardSection = document.getElementById('cardSection');
            const codSection = document.getElementById('codSection');
            const optCard = document.getElementById('optCard');
            const optCOD = document.getElementById('optCOD');

            if (method === 'card') {
                cardSection.style.display = 'block';
                codSection.style.display = 'none';
                optCard.classList.add('active');
                optCOD.classList.remove('active');
            } else {
                cardSection.style.display = 'none';
                codSection.style.display = 'block';
                optCard.classList.remove('active');
                optCOD.classList.add('active');
            }
        }
    </script>
</asp:Content>