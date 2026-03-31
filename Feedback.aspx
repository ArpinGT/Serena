<%@ Page Title="" Language="C#" MasterPageFile="~/Master/Site.Master" AutoEventWireup="true" CodeBehind="Feedback.aspx.cs" Inherits="Serena.Feedback" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        .feedback-header { background-color: #e3f2fd; padding: 40px; text-align: center; border-radius: 8px 8px 0 0; }
        .feedback-card { 
            background: #fff; 
            border: 1px solid #e2e8f0; 
            border-radius: 12px; 
            max-width: 600px; 
            margin: -20px auto 40px; 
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
        .btn-submit {
            background-color: #689f38;
            color: white;
            width: 100%;
            padding: 14px;
            border: none;
            border-radius: 8px;
            font-weight: 600;
            margin-top: 15px;
            cursor: pointer;
        }
        .btn-submit:hover { opacity: 0.9; }
        .validation-error { color: #dc3545; font-size: 0.85rem; margin-bottom: 15px; display: block; }
    </style>
</asp:Content>

<asp:Content ID="Content3" ContentPlaceHolderID="MainContent" runat="server">
    <div class="feedback-header">
        <h1 class="h2">Get in Touch</h1>
        <p class="text-muted">We value your feedback and suggestions.</p>
    </div>

    <div class="feedback-card">
        <asp:Label ID="lblStatus" runat="server" CssClass="d-block mb-3 text-center"></asp:Label>

        <label class="form-label">Full Name</label>
        <asp:TextBox ID="txtName" runat="server" CssClass="form-control-custom" placeholder="Enter your name"></asp:TextBox>
        <asp:RequiredFieldValidator ID="rfvName" runat="server" ControlToValidate="txtName" 
            ErrorMessage="Name is required" CssClass="validation-error" Display="Dynamic"></asp:RequiredFieldValidator>

        <label class="form-label">Email Address</label>
        <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control-custom" placeholder="Enter your email" TextMode="Email"></asp:TextBox>
        <asp:RequiredFieldValidator ID="rfvEmail" runat="server" ControlToValidate="txtEmail" 
            ErrorMessage="Email is required" CssClass="validation-error" Display="Dynamic"></asp:RequiredFieldValidator>

        <label class="form-label">Your Message</label>
        <asp:TextBox ID="txtMessage" runat="server" CssClass="form-control-custom" placeholder="How can we help?" TextMode="MultiLine" Rows="5"></asp:TextBox>
        <asp:RequiredFieldValidator ID="rfvMessage" runat="server" ControlToValidate="txtMessage" 
            ErrorMessage="Please enter a message" CssClass="validation-error" Display="Dynamic"></asp:RequiredFieldValidator>

        <asp:Button ID="btnSubmitFeedback" runat="server" Text="Send Message" CssClass="btn-submit" OnClick="btnSubmitFeedback_Click" />
    </div>
</asp:Content>