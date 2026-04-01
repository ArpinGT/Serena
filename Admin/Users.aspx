<%@ Page Title="" Language="C#" MasterPageFile="~/Admin/AdminLayout.master" AutoEventWireup="true" CodeBehind="Users.aspx.cs" Inherits="Serena.Admin.Users" %>

<asp:Content ID="Content1" ContentPlaceHolderID="AdminContent" runat="server">
    <style>
        .admin-card { background:#fff; border-radius:16px; padding:24px; box-shadow:0 6px 18px rgba(0,0,0,0.06); margin-top:20px; }
        .page-title { font-weight:700; font-size:1.8rem; color:#1f2937; }
        .btn-add-user { background:#16a34a; color:white; border:none; border-radius:10px; padding:10px 18px; font-weight:600; }
        .btn-add-user:hover { background:#15803d; }
        .grid-action-btn { border:none; padding:6px 12px; border-radius:8px; font-size:0.8rem; font-weight:600; margin-right:5px; }
        .edit-btn { background:#dbeafe; color:#2563eb; }
        .delete-btn { background:#fee2e2; color:#dc2626; }
        .modal-panel { position:fixed; top:0; left:0; width:100%; height:100%; background:rgba(0,0,0,0.45); display:flex; justify-content:center; align-items:center; z-index:9999; }
        .modal-box { background:white; width:100%; max-width:500px; border-radius:16px; padding:25px; box-shadow:0 10px 30px rgba(0,0,0,0.12); }
        .form-control-custom { width:100%; padding:10px 14px; border:1px solid #d1d5db; border-radius:10px; margin-bottom:14px; }
        .btn-save { background:#16a34a; color:white; border:none; border-radius:10px; padding:10px 18px; font-weight:600; }
        .btn-cancel { background:#e5e7eb; color:#374151; border:none; border-radius:10px; padding:10px 18px; font-weight:600; }
    </style>


    <div class="admin-card">
        <div class="d-flex justify-content-between align-items-center mb-4">
            <h2 class="page-title mb-0">Manage Users</h2>
            <asp:Button ID="btnOpenAddUser" runat="server" Text="+ Add New User" CssClass="btn-add-user" OnClick="btnOpenAddUser_Click" />
        </div>

        <asp:GridView ID="gvUsers" runat="server" AutoGenerateColumns="False" CssClass="table table-hover align-middle"
            OnRowCommand="gvUsers_RowCommand" DataKeyNames="UserID">
            <Columns>
                <asp:BoundField DataField="UserID" HeaderText="ID" />
                <asp:BoundField DataField="FullName" HeaderText="Full Name" />
                <asp:BoundField DataField="Email" HeaderText="Email" />
                <asp:BoundField DataField="Role" HeaderText="Role" />
                <asp:BoundField DataField="CreatedAt" HeaderText="Created At" DataFormatString="{0:yyyy-MM-dd}" />
                <asp:TemplateField HeaderText="Status">
                    <ItemTemplate>
                        <span style='<%# GetUserStatusStyle(Eval("IsActive").ToString()) %>'>
                            <%# GetUserStatusText(Eval("IsActive").ToString()) %>
                        </span>
                    </ItemTemplate>
                </asp:TemplateField>
                <asp:TemplateField HeaderText="Actions">
                    <ItemTemplate>
                        <asp:LinkButton ID="btnEdit" runat="server" CommandName="EditUser"
                            CommandArgument='<%# Eval("UserID") %>' CssClass="grid-action-btn edit-btn">Edit</asp:LinkButton>

                        <asp:LinkButton ID="btnDelete" runat="server" CommandName="DeleteUser"
                            CommandArgument='<%# Eval("UserID") %>'
                            OnClientClick="return confirm('Are you sure you want to deactivate this user?');"
                            CssClass="grid-action-btn delete-btn">Deactivate</asp:LinkButton>
                    </ItemTemplate>
                </asp:TemplateField>
            </Columns>
        </asp:GridView>
    </div>

    <!-- USER MODAL -->
    <asp:Panel ID="pnlUserModal" runat="server" CssClass="modal-panel" Visible="false">
        <div class="modal-box">
            <h4 class="mb-4"><asp:Literal ID="litUserModalTitle" runat="server"></asp:Literal></h4>

            <asp:HiddenField ID="hfUserID" runat="server" />

            <asp:TextBox ID="txtFullName" runat="server" CssClass="form-control-custom" placeholder="Full Name"></asp:TextBox>
            <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control-custom" placeholder="Email"></asp:TextBox>

            <asp:DropDownList ID="ddlRole" runat="server" CssClass="form-control-custom">
                <asp:ListItem Text="Member" Value="Member"></asp:ListItem>
                <asp:ListItem Text="Admin" Value="Admin"></asp:ListItem>
            </asp:DropDownList>

            <div class="form-check mb-3">
                <asp:CheckBox ID="chkIsActive" runat="server" CssClass="form-check-input" />
                <label class="form-check-label ms-2" for="chkIsActive">Active User</label>
            </div>
            <div style="border: 1px solid #ff4242;background-color:#f4f4f4; text-align:center;padding: 30px 10px;">
                <h6>Note: Default User password is "user123" ! Please change password.</h6>
            </div>

            <div class="d-flex gap-2">
                <asp:Button ID="btnUserSave" runat="server" Text="Save User" CssClass="btn-save" OnClick="btnUserSave_Click" />
                <asp:Button ID="btnUserCancel" runat="server" Text="Cancel" CssClass="btn-cancel" OnClick="btnUserCancel_Click" />
            </div>
        </div>
    </asp:Panel>

</asp:Content>