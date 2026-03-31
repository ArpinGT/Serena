<%@ Page Title="" Language="C#" MasterPageFile="~/Master/Site.Master" AutoEventWireup="true" CodeBehind="Login.aspx.cs" Inherits="Serena.Login" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        .login-header { background-color: #e3f2fd; padding: 40px; text-align: center; border-radius: 8px 8px 0 0; }
        .login-card { 
            background: #fff; 
            border: 1px solid #e2e8f0; 
            border-radius: 12px; 
            max-width: 450px; 
            margin: -20px auto 40px; 
            padding: 30px;
            box-shadow: 0 10px 15px -3px rgba(0, 0, 0, 0.1);
        }
        .input-group-custom { position: relative; margin-bottom: 20px; }
        .input-group-custom i {
            position: absolute;
            left: 15px;
            top: 12px;
            color: #64748b;
        }
        .form-control-login {
            width: 100%;
            padding: 10px 15px 10px 40px;
            border: 1px solid #cbd5e1;
            border-radius: 6px;
            background-color: #f8fafc;
        }
        .btn-login {
            background-color: #689f38;
            color: white;
            width: 100%;
            padding: 12px;
            border: none;
            border-radius: 6px;
            font-weight: 600;
            cursor: pointer;
            transition: background 0.3s;
        }
        .btn-login:hover { background-color: #558b2f; }
        .validation-error { color: #dc3545; font-size: 0.85rem; display: block; margin-top: 5px; }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder2" runat="server">
</asp:Content>

<asp:Content ID="Content3" ContentPlaceHolderID="MainContent" runat="server">
    <div class="login-header">
        <h1 class="h2">Member Login</h1>
    </div>

    <div class="login-card">
        <asp:Label ID="lblMessage" runat="server" CssClass="d-block mb-3 text-center"></asp:Label>

        <div class="input-group-custom">
            <i>📧</i>
            <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control-login" placeholder="Email Address" TextMode="Email"></asp:TextBox>
            <asp:RequiredFieldValidator ID="rfvEmail" runat="server" ControlToValidate="txtEmail"
                ErrorMessage="Email is required" CssClass="validation-error" Display="Dynamic"></asp:RequiredFieldValidator>
        </div>

        <div class="input-group-custom">
            <i>🔒</i>
            <asp:TextBox ID="txtPassword" runat="server" CssClass="form-control-login" placeholder="Password" TextMode="Password"></asp:TextBox>
            <asp:RequiredFieldValidator ID="rfvPass" runat="server" ControlToValidate="txtPassword"
                ErrorMessage="Password is required" CssClass="validation-error" Display="Dynamic"></asp:RequiredFieldValidator>
        </div>

        <asp:Button ID="btnLogin" runat="server" Text="Login" CssClass="btn-login" OnClick="btnLogin_Click" />

        <div class="text-center mt-4">
            <p class="text-muted small">Not a member? 
                <a href="Register.aspx" class="text-decoration-none fw-bold" style="color: #689f38;">Create account</a>
            </p>
        </div>
    </div>
</asp:Content>