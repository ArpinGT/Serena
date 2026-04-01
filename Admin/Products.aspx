<%@ Page Title="" Language="C#" MasterPageFile="~/Admin/AdminLayout.master" AutoEventWireup="true" CodeBehind="Products.aspx.cs" Inherits="Serena.Admin.Products" %>

<asp:Content ID="Content1" ContentPlaceHolderID="AdminContent" runat="server">
    <style>
        .product-header { display: flex; justify-content: space-between; align-items: center; margin-bottom: 25px; }
        .btn-add { background: #689f38; color: white; padding: 10px 20px; border-radius: 8px; font-weight: 600; text-decoration: none; border: none; cursor: pointer; }
        .btn-add:hover { background: #558b2f; }

        /* Table Styling */
        .table-products { width: 100%; border-collapse: collapse; }
        .table-products th { background: #f8fafc; color: #64748b; font-size: 0.75rem; text-transform: uppercase; padding: 12px 20px; text-align: left; border-bottom: 1px solid #e2e8f0; }
        .table-products td { padding: 15px 20px; border-bottom: 1px solid #f1f5f9; vertical-align: middle; }
        
        .img-thumb { width: 45px; height: 45px; object-fit: cover; border-radius: 6px; border: 1px solid #e2e8f0; }
        .stock-badge { padding: 4px 8px; border-radius: 4px; font-size: 0.8rem; font-weight: 600; }
        .stock-low { background: #fef2f2; color: #dc2626; }
        .stock-ok { background: #f0fdf4; color: #16a34a; }

        /* Modal / Form Overlay */
        .modal-overlay { position: fixed; top: 0; left: 0; width: 100%; height: 100%; background: rgba(0,0,0,0.5); display: flex; align-items: center; justify-content: center; z-index: 1000; }
        .modal-content-custom { background: #fff; padding: 30px; border-radius: 12px; width: 500px; box-shadow: 0 20px 25px -5px rgba(0,0,0,0.1); }
        .form-group { margin-bottom: 15px; }
        .form-label { display: block; font-size: 0.875rem; font-weight: 600; color: #475569; margin-bottom: 5px; }
        .form-control-custom { width: 100%; padding: 10px; border: 1px solid #cbd5e1; border-radius: 6px; }
    </style>

    <div class="product-header">
        <h2 style="font-weight: 700; color: #1e293b;">Inventory Management</h2>
        <asp:Button ID="btnOpenAdd" runat="server" Text="+ Add Product" CssClass="btn-add" OnClick="btnOpenAdd_Click" />
    </div>

    <div style="background:#fff; border-radius:12px; border:1px solid #e2e8f0; overflow:hidden;">
        <asp:GridView ID="gvProducts" runat="server" AutoGenerateColumns="False" GridLines="None" 
            CssClass="table-products" DataKeyNames="ProductID" OnRowCommand="gvProducts_RowCommand">
            <Columns>
                <asp:TemplateField HeaderText="Product">
                    <ItemTemplate>
                        <div style="display: flex; align-items: center; gap: 12px;">
                            <img src='<%# "/Upload/images/product/" + Eval("ImageURL") %>' class="img-thumb" onerror="this.src='/Images/no-image.png'" />
                            <div>
                                <div style="font-weight: 600; color: #1e293b;"><%# Eval("ProductName") %></div>
                                <div style="font-size: 0.75rem; color: #94a3b8;">ID: #<%# Eval("ProductID") %></div>
                            </div>
                        </div>
                    </ItemTemplate>
                </asp:TemplateField>
                
                <asp:TemplateField HeaderText="Price">
                    <ItemTemplate>
                        <span style="font-weight: 700;">$<%# Eval("Price", "{0:N2}") %></span>
                    </ItemTemplate>
                </asp:TemplateField>

                <asp:TemplateField HeaderText="Stock Status">
                    <ItemTemplate>
                        <span class='<%# Convert.ToInt32(Eval("Stock")) < 10 ? "stock-badge stock-low" : "stock-badge stock-ok" %>'>
                            <%# Eval("Stock") %> in stock
                        </span>
                    </ItemTemplate>
                </asp:TemplateField>

                <asp:TemplateField HeaderText="Actions">
                    <ItemTemplate>
                        <asp:LinkButton ID="btnEdit" runat="server" CommandName="EditProduct" CommandArgument='<%# Eval("ProductID") %>' style="color: #3b82f6; text-decoration:none; margin-right:15px;"><i class="fas fa-edit"></i> Edit</asp:LinkButton>
                        <asp:LinkButton ID="btnDelete" runat="server" CommandName="DeleteProduct" CommandArgument='<%# Eval("ProductID") %>' style="color: #ef4444; text-decoration:none;" OnClientClick="return confirm('Delete this product permanently?');"><i class="fas fa-trash"></i> Delete</asp:LinkButton>
                    </ItemTemplate>
                </asp:TemplateField>
            </Columns>
        </asp:GridView>
    </div>

    <asp:Panel ID="pnlModal" runat="server" Visible="false" CssClass="modal-overlay">
        <div class="modal-content-custom">
            <h3 style="margin-top:0;"><asp:Literal ID="litModalTitle" runat="server">Add New Product</asp:Literal></h3>
            <hr style="border:0; border-top:1px solid #f1f5f9; margin: 15px 0;" />
            <asp:HiddenField ID="hfProductID" runat="server" />
            
            <div class="form-group">
                <label class="form-label">Product Name</label>
                <asp:TextBox ID="txtProductName" runat="server" CssClass="form-control-custom"></asp:TextBox>
            </div>
            <div style="display:grid; grid-template-columns: 1fr 1fr; gap:15px;">
                <div class="form-group">
                    <label class="form-label">Price ($)</label>
                    <asp:TextBox ID="txtPrice" runat="server" CssClass="form-control-custom" TextMode="Number" step="0.01"></asp:TextBox>
                </div>
                <div class="form-group">
                    <label class="form-label">Stock Quantity</label>
                    <asp:TextBox ID="txtStock" runat="server" CssClass="form-control-custom" TextMode="Number"></asp:TextBox>
                </div>
            </div>
            <div class="form-group">
                <label class="form-label">Category</label>
                <asp:DropDownList ID="ddlCategory" runat="server" CssClass="form-control-custom">
                    <asp:ListItem Text="Select Category" Value="" />
                    <asp:ListItem Text="Vegetables" Value="Vegetables" />
                    <asp:ListItem Text="Fruits" Value="Fruits" />
                </asp:DropDownList>
            </div>
            <div class="form-group">
                <label class="form-label">Product Image</label>
                <asp:FileUpload ID="fuProductImage" runat="server" />
            </div>

            <div style="margin-top:25px; text-align:right;">
                <asp:Button ID="btnCancel" runat="server" Text="Cancel" CssClass="btn-action" style="background:#f1f5f9; color:#64748b; border:none; padding:10px 20px; border-radius:6px; margin-right:10px;" OnClick="btnCancel_Click" />
                <asp:Button ID="btnSave" runat="server" Text="Save Product" CssClass="btn-add" OnClick="btnSave_Click" />
            </div>
        </div>
    </asp:Panel>
</asp:Content>