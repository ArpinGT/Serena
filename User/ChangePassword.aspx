<%@ Page Title="" Language="C#" MasterPageFile="~/Master/Site.Master" AutoEventWireup="true" CodeBehind="ChangePassword.aspx.cs" Inherits="Serena.User.ChangePassword" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        .cp-header { background-color: #f8fafc; padding: 30px; text-align: center; border-bottom: 1px solid #e2e8f0; }
        .cp-card { 
            background: #fff; 
            border: 1px solid #e2e8f0; 
            border-radius: 12px; 
            max-width: 500px; 
            margin: 40px auto; 
            padding: 30px;
            box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.1);
        }
        .form-label { font-weight: 600; color: #475569; margin-bottom: 8px; display: block; }
        .form-control-custom {
            width: 100%;
            padding: 12px;
            margin-bottom: 5px;
            border: 1px solid #cbd5e1;
            border-radius: 6px;
            background-color: #f8fafc;
        }
        .btn-update {
            background-color: #689f38;
            color: white;
            width: 100%;
            padding: 14px;
            border: none;
            border-radius: 8px;
            font-weight: 600;
            margin-top: 20px;
            cursor: pointer;
        }
        .btn-update:hover { background-color: #558b2f; }
        .validation-error { color: #dc3545; font-size: 0.85rem; display: block; margin-bottom: 10px; }
    </style>
</asp:Content>

<asp:Content ID="Content3" ContentPlaceHolderID="MainContent" runat="server">
    <div class="cp-header">
        <h1 class="h3">Security Settings</h1>
        <p class="text-muted">Update your account password regularly to stay secure.</p>
    </div>

    <div class="cp-card">
        <asp:Label ID="lblStatus" runat="server" CssClass="d-block mb-3 text-center"></asp:Label>

        <label class="form-label">Current Password</label>
        <asp:TextBox ID="txtCurrentPass" runat="server" CssClass="form-control-custom" TextMode="Password" placeholder="••••••••"></asp:TextBox>
        <asp:RequiredFieldValidator ID="rfvCurr" runat="server" ControlToValidate="txtCurrentPass" 
            ErrorMessage="Current password is required" CssClass="validation-error" Display="Dynamic"></asp:RequiredFieldValidator>

        <hr style="border:0; border-top: 1px solid #e2e8f0; margin: 20px 0;" />

        <label class="form-label">New Password</label>
        <asp:TextBox ID="txtNewPass" runat="server" CssClass="form-control-custom" TextMode="Password" placeholder="Enter new password"></asp:TextBox>
        <asp:RequiredFieldValidator ID="rfvNew" runat="server" ControlToValidate="txtNewPass" 
            ErrorMessage="New password is required" CssClass="validation-error" Display="Dynamic"></asp:RequiredFieldValidator>

        <label class="form-label">Confirm New Password</label>
        <asp:TextBox ID="txtConfirmPass" runat="server" CssClass="form-control-custom" TextMode="Password" placeholder="Confirm new password"></asp:TextBox>
        <asp:CompareValidator ID="cvPass" runat="server" ControlToCompare="txtNewPass" ControlToValidate="txtConfirmPass" 
            ErrorMessage="Passwords do not match" CssClass="validation-error" Display="Dynamic"></asp:CompareValidator>

        <asp:Button ID="btnChangePassword" runat="server" Text="Update Password" CssClass="btn-update" OnClick="btnChangePassword_Click" />
    </div>
</asp:Content>