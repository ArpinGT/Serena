<%@ Page Title="" Language="C#" MasterPageFile="~/Admin/AdminLayout.master" AutoEventWireup="true" CodeBehind="Users.aspx.cs" Inherits="Serena.Admin.Users" %>

<asp:Content ID="Content1" ContentPlaceHolderID="AdminContent" runat="server">
    
    <div class="d-flex justify-content-between flex-wrap flex-md-nowrap align-items-center pb-2 mb-3 border-bottom">
        <h1 class="h2">User Management</h1>
        <div>
            <asp:Button ID="btnAddUser" runat="server" Text="Add New User" 
                CssClass="btn btn-primary" OnClick="btnAddUser_Click" />
        </div>
    </div>
    
    <div class="card">
        <div class="card-body">
            <asp:GridView ID="gvUsers" runat="server" CssClass="table table-striped table-hover" 
                AutoGenerateColumns="False" DataKeyNames="UserID" OnRowCommand="gvUsers_RowCommand">
                <Columns>
                    <asp:BoundField DataField="UserID" HeaderText="ID" />
                    <asp:BoundField DataField="Username" HeaderText="Username" />
                    <asp:BoundField DataField="FullName" HeaderText="Full Name" />
                    <asp:BoundField DataField="Email" HeaderText="Email" />
                    <asp:BoundField DataField="Role" HeaderText="Role" />
                    <asp:BoundField DataField="RegistrationDate" HeaderText="Registered" DataFormatString="{0:dd/MM/yyyy}" />
                    <asp:TemplateField HeaderText="Status">
                        <ItemTemplate>
                            <asp:Label ID="lblStatus" runat="server" Text='<%# Eval("IsActive").ToString() == "True" ? "Active" : "Inactive" %>' 
                                CssClass='<%# Eval("IsActive").ToString() == "True" ? "badge bg-success" : "badge bg-danger" %>' />
                        </ItemTemplate>
                    </asp:TemplateField>
                    <asp:TemplateField HeaderText="Actions">
                        <ItemTemplate>
                            <asp:Button ID="btnEdit" runat="server" Text="Edit" CommandName="EditUser" 
                                CommandArgument='<%# Eval("UserID") %>' CssClass="btn btn-sm btn-warning" />
                            <asp:Button ID="btnDelete" runat="server" Text="Delete" CommandName="DeleteUser" 
                                CommandArgument='<%# Eval("UserID") %>' CssClass="btn btn-sm btn-danger" />
                        </ItemTemplate>
                    </asp:TemplateField>
                </Columns>
            </asp:GridView>
        </div>
    </div>
    
</asp:Content>