<%@ Page Title="" Language="C#" MasterPageFile="~/Master/Site.Master" AutoEventWireup="true" CodeBehind="Register.aspx.cs" Inherits="Serena.Register" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder2" runat="server">
     <style>
     .reg-header { background-color: #e3f2fd; padding: 40px; text-align: center; border-radius: 8px 8px 0 0; }
     .reg-card { 
         background: #fff; 
         border: 1px solid #e2e8f0; 
         border-radius: 12px; 
         max-width: 500px; 
         margin: -20px auto 40px; 
         padding: 30px;
         box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.1);
     }
     .input-group-custom { position: relative; margin-bottom: 20px; }
     .input-group-custom i {
         position: absolute;
         left: 15px;
         top: 12px;
         color: #64748b;
     }
     .form-control-reg {
         width: 100%;
         padding: 10px 15px 10px 40px;
         border: 1px solid #cbd5e1;
         border-radius: 6px;
         background-color: #f8fafc;
     }
     /* Style for fields without icons like First/Last Name */
     .form-control-reg.no-icon { padding-left: 15px; }
     
     .btn-register {
         background-color: #689f38;
         color: white;
         width: 100%;
         padding: 12px;
         border: none;
         border-radius: 6px;
         font-weight: 600;
         cursor: pointer;
     }
     .btn-register:hover { opacity: 0.9; }
     .validation-error { color: #dc3545; font-size: 0.8rem; display: block; margin-top: 2px; }
 </style>
</asp:Content>
<asp:Content ID="Conten3" ContentPlaceHolderID="MainContent" runat="server">
    <div class="reg-header">
        <h1 class="h2">Create a New Member Account</h1>
    </div>

    <div class="reg-card">
        <asp:Label ID="lblStatus" runat="server" CssClass="d-block mb-3 text-center"></asp:Label>

        <div class="input-group-custom">
            <asp:TextBox ID="txtFirstName" runat="server" CssClass="form-control-reg no-icon" placeholder="First Name"></asp:TextBox>
            <asp:RequiredFieldValidator ID="rfvFirst" runat="server" ControlToValidate="txtFirstName" 
                ErrorMessage="First name is required" CssClass="validation-error" Display="Dynamic"></asp:RequiredFieldValidator>
        </div>

        <div class="input-group-custom">
            <asp:TextBox ID="txtLastName" runat="server" CssClass="form-control-reg no-icon" placeholder="Last Name"></asp:TextBox>
            <asp:RequiredFieldValidator ID="rfvLast" runat="server" ControlToValidate="txtLastName" 
                ErrorMessage="Last name is required" CssClass="validation-error" Display="Dynamic"></asp:RequiredFieldValidator>
        </div>

        <div class="input-group-custom">
            <i>📧</i>
            <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control-reg" placeholder="Email Address" TextMode="Email"></asp:TextBox>
            <asp:RequiredFieldValidator ID="rfvEmail" runat="server" ControlToValidate="txtEmail" 
                ErrorMessage="Email is required" CssClass="validation-error" Display="Dynamic"></asp:RequiredFieldValidator>
            <asp:RegularExpressionValidator ID="revEmail" runat="server" ControlToValidate="txtEmail" 
                ValidationExpression="\w+([-+.']\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*" 
                ErrorMessage="Invalid email format" CssClass="validation-error" Display="Dynamic"></asp:RegularExpressionValidator>
        </div>

        <div class="input-group-custom">
            <i>🔒</i>
            <asp:TextBox ID="txtPassword" runat="server" CssClass="form-control-reg" placeholder="Create Password" TextMode="Password"></asp:TextBox>
            <asp:RequiredFieldValidator ID="rfvPass" runat="server" ControlToValidate="txtPassword" 
                ErrorMessage="Password is required" CssClass="validation-error" Display="Dynamic"></asp:RequiredFieldValidator>
        </div>

        <div class="input-group-custom">
            <asp:TextBox ID="txtConfirmPassword" runat="server" CssClass="form-control-reg no-icon" placeholder="Confirm Password" TextMode="Password"></asp:TextBox>
            <asp:CompareValidator ID="cvPass" runat="server" ControlToCompare="txtPassword" ControlToValidate="txtConfirmPassword" 
                ErrorMessage="Passwords do not match" CssClass="validation-error" Display="Dynamic"></asp:CompareValidator>
        </div>

        <asp:Button ID="btnRegister" runat="server" Text="Register" CssClass="btn-register" OnClick="btnRegister_Click" />

        <div class="text-center mt-3">
            <p class="text-muted small">Already a member? <a href="Login.aspx" class="text-decoration-none fw-bold">Login here</a></p>
        </div>
    </div>
</asp:Content>
<asp:Content ID="Content4" ContentPlaceHolderID="ScriptContent" runat="server">
</asp:Content>


