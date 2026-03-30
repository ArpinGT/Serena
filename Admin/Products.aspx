<%@ Page Title="" Language="C#" MasterPageFile="~/Admin/AdminLayout.master" AutoEventWireup="true" CodeBehind="Products.aspx.cs" Inherits="Serena.Admin.Products" %>

<asp:Content ID="Content1" ContentPlaceHolderID="AdminContent" runat="server">
    
    <div class="d-flex justify-content-between flex-wrap flex-md-nowrap align-items-center pb-2 mb-3 border-bottom">
        <h1 class="h2">Products Management</h1>
        <div>
            <asp:Button ID="btnAddProduct" runat="server" Text="Add New Product" 
                CssClass="btn btn-primary" OnClick="btnAddProduct_Click" />
        </div>
    </div>
    
    <div class="card">
        <div class="card-body">
            <asp:GridView ID="gvProducts" runat="server" CssClass="table table-striped table-bordered" 
                AutoGenerateColumns="False" DataKeyNames="ProductID" OnRowCommand="gvProducts_RowCommand">
                <Columns>
                    <asp:BoundField DataField="ProductID" HeaderText="ID" />
                    <asp:BoundField DataField="ProductName" HeaderText="Product Name" />
                    <asp:BoundField DataField="Price" HeaderText="Price" DataFormatString="{0:C}" />
                    <asp:BoundField DataField="Stock" HeaderText="Stock" />
                    <asp:TemplateField HeaderText="Actions">
                        <ItemTemplate>
                            <asp:Button ID="btnEdit" runat="server" Text="Edit" CommandName="EditProduct" 
                                CommandArgument='<%# Eval("ProductID") %>' CssClass="btn btn-sm btn-warning" />
                            <asp:Button ID="btnDelete" runat="server" Text="Delete" CommandName="DeleteProduct" 
                                CommandArgument='<%# Eval("ProductID") %>' CssClass="btn btn-sm btn-danger" />
                        </ItemTemplate>
                    </asp:TemplateField>
                </Columns>
            </asp:GridView>
        </div>
    </div>
    
</asp:Content>