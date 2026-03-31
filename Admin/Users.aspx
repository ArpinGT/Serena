<%@ Page Title="" Language="C#" MasterPageFile="~/Admin/AdminLayout.master" AutoEventWireup="true" CodeBehind="Users.aspx.cs" Inherits="Serena.Admin.Users" %>

<%@ Page Title="User Management" Language="C#" MasterPageFile="~/Admin/AdminLayout.master" AutoEventWireup="true" CodeBehind="Users.aspx.cs" Inherits="Serena.Admin.Users" %>

<asp:Content ID="Content1" ContentPlaceHolderID="AdminContent" runat="server">
    <style>
        .user-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 25px;
        }

        .btn-add-user {
            background: #689f38;
            color: white;
            padding: 10px 20px;
            border-radius: 8px;
            font-weight: 600;
            text-decoration: none;
            border: none;
            cursor: pointer;
        }

        .table-users {
            width: 100%;
            border-collapse: collapse;
        }

            .table-users th {
                background: #f8fafc;
                color: #64748b;
                font-size: 0.75rem;
                text-transform: uppercase;
                padding: 12px 20px;
                text-align: left;
                border-bottom: 1px solid #e2e8f0;
            }

            .table-users td {
                padding: 15px 20px;
                border-bottom: 1px solid #f1f5f9;
                vertical-align: middle;
                font-size: 0.9rem;
            }

        /* Modal Styling */
        .modal-overlay {
            position: fixed;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background: rgba(0,0,0,0.5);
            display: flex;
            align-items: center;
            justify-content: center;
            z-index: 1000;
        }

        .modal-card {
            background: #fff;
            padding: 30px;
            border-radius: 12px;
            width: 450px;
            box-shadow: 0 20px 25px -5px rgba(0,0,0,0.1);
        }

        .form-group {
            margin-bottom: 15px;
        }

        .form-label {
            display: block;
            font-size: 0.875rem;
            font-weight: 600;
            color: #475569;
            margin-bottom: 5px;
        }

        .form-input {
            width: 100%;
            padding: 10px;
            border: 1px solid #cbd5e1;
            border-radius: 6px;
        }
    </style>

    <div class="user-header">
        <h2 style="font-weight: 700; color: #1e293b; margin: 0;">User Management</h2>
        <asp:Button ID="btnOpenAddUser" runat="server" Text="+ Add New User" CssClass="btn-add-user" OnClick="btnOpenAddUser_Click" />
    </div>

    <div style="background: #fff; border-radius: 12px; border: 1px solid #e2e8f0; overflow: hidden;">
        <asp:GridView ID="gvUsers" runat="server" AutoGenerateColumns="False" GridLines="None"
            CssClass="table-users" DataKeyNames="UserID" OnRowCommand="gvUsers_RowCommand">
            <Columns>
                <asp:BoundField DataField="UserID" HeaderText="ID" ItemStyle-Width="50px" />
                <asp:TemplateField HeaderText="User Details">
                    <ItemTemplate>
                        <div style="font-weight: 600; color: #1e293b;"><%# Eval("FullName") %></div>
                        <div style="font-size: 0.8rem; color: #64748b;"><%# Eval("Email") %></div>
                    </ItemTemplate>
                </asp:TemplateField>
                <asp:BoundField DataField="Username" HeaderText="Username" />
                <asp:TemplateField HeaderText="Role">
                    <ItemTemplate>
                        <span style="font-weight: 500; color: #334155;"><%# Eval("Role") %></span>
                    </ItemTemplate>
                </asp:TemplateField>
                <asp:TemplateField HeaderText="Status">
                    <ItemTemplate>
                        <asp:Label ID="lblUserStatus" runat="server"
                            Text='<%# Convert.ToBoolean(Eval("IsActive")) ? "Active" : "Inactive" %>'
                            CssClass='<%# Convert.ToBoolean(Eval("IsActive")) ? "user-status user-status-active" : "user-status user-status-inactive" %>'>
                        </asp:Label>
                    </ItemTemplate>
                </asp:TemplateField>
                <asp:TemplateField HeaderText="Actions">
                    <ItemTemplate>
                        <asp:LinkButton ID="btnEdit" runat="server" CommandName="EditUser" CommandArgument='<%# Eval("UserID") %>' Style="color: #3b82f6; text-decoration: none; margin-right: 15px;"><i class="fas fa-user-edit"></i> Edit</asp:LinkButton>
                        <asp:LinkButton ID="btnDelete" runat="server" CommandName="DeleteUser" CommandArgument='<%# Eval("UserID") %>' Style="color: #ef4444; text-decoration: none;" OnClientClick="return confirm('Disable this user account?');"><i class="fas fa-user-minus"></i></asp:LinkButton>
                    </ItemTemplate>
                </asp:TemplateField>
            </Columns>
        </asp:GridView>
    </div>

    <asp:Panel ID="pnlUserModal" runat="server" Visible="false" CssClass="modal-overlay">
        <div class="modal-card">
            <h3 style="margin-top: 0;">
                <asp:Literal ID="litUserModalTitle" runat="server">Account Settings</asp:Literal></h3>
            <asp:HiddenField ID="hfUserID" runat="server" />

            <div class="form-group">
                <label class="form-label">Full Name</label>
                <asp:TextBox ID="txtFullName" runat="server" CssClass="form-input"></asp:TextBox>
            </div>
            <div class="form-group">
                <label class="form-label">Email</label>
                <asp:TextBox ID="txtEmail" runat="server" CssClass="form-input" TextMode="Email"></asp:TextBox>
            </div>
            <div class="form-group">
                <label class="form-label">Role</label>
                <asp:DropDownList ID="ddlRole" runat="server" CssClass="form-input">
                    <asp:ListItem Text="User" Value="User" />
                    <asp:ListItem Text="Admin" Value="Admin" />
                </asp:DropDownList>
            </div>
            <div class="form-group">
                <label class="form-label">Status</label>
                <asp:CheckBox ID="chkIsActive" runat="server" Text=" &nbsp;Account Active" Style="font-size: 0.9rem;" />
            </div>

            <div style="margin-top: 25px; text-align: right;">
                <asp:Button ID="btnUserCancel" runat="server" Text="Cancel" OnClick="btnUserCancel_Click" Style="background: #f1f5f9; color: #64748b; border: none; padding: 10px 20px; border-radius: 6px; margin-right: 10px;" />
                <asp:Button ID="btnUserSave" runat="server" Text="Update Account" OnClick="btnUserSave_Click" CssClass="btn-add-user" />
            </div>
        </div>
    </asp:Panel>
</asp:Content>
