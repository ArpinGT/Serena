<%@ Page Title="" Language="C#" MasterPageFile="~/Master/Site.Master" AutoEventWireup="true" CodeBehind="Profile.aspx.cs" Inherits="Serena.User.Profile" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        .profile-wrapper { max-width: 900px; margin: 40px auto; padding: 0 20px; }
        .profile-grid { display: grid; grid-template-columns: 300px 1fr; gap: 30px; }
        
        .profile-sidebar { 
            background: #f8fafc; 
            padding: 30px; 
            border-radius: 12px; 
            border: 1px solid #e2e8f0;
            text-align: center;
        }
        .profile-avatar { 
            width: 80px; height: 80px; background: #689f38; color: white; 
            border-radius: 50%; display: flex; align-items: center; 
            justify-content: center; font-size: 2rem; margin: 0 auto 15px; 
        }
        
        .profile-main { 
            background: #fff; 
            padding: 30px; 
            border-radius: 12px; 
            border: 1px solid #e2e8f0; 
            box-shadow: 0 1px 3px rgba(0,0,0,0.1);
        }
        
        .form-group { margin-bottom: 20px; }
        .form-label { font-weight: 600; color: #475569; display: block; margin-bottom: 8px; }
        .form-control-profile {
            width: 100%; padding: 12px; border: 1px solid #cbd5e1;
            border-radius: 6px; background: #fdfdfd;
        }
        .btn-save {
            background-color: #689f38; color: white; padding: 12px 30px;
            border: none; border-radius: 6px; font-weight: 600; cursor: pointer;
        }
        .btn-save:hover { background-color: #558b2f; }
        
        @media (max-width: 768px) { .profile-grid { grid-template-columns: 1fr; } }
    </style>
</asp:Content>

<asp:Content ID="Content3" ContentPlaceHolderID="MainContent" runat="server">
    <div class="profile-wrapper">
        <div class="profile-grid">
            <div class="profile-sidebar">
                <div class="profile-avatar">
                    <asp:Literal ID="litInitial" runat="server">U</asp:Literal>
                </div>
                <h4 class="mb-1"><asp:Literal ID="litSideName" runat="server"></asp:Literal></h4>
                <p class="text-muted small"><asp:Literal ID="litEmailStatic" runat="server"></asp:Literal></p>
                <hr />
                <div class="text-start small">
                    <p><strong>Role:</strong> <asp:Literal ID="litRole" runat="server"></asp:Literal></p>
                    <p><strong>Joined:</strong> <asp:Literal ID="litJoined" runat="server"></asp:Literal></p>
                </div>
                <a href="ChangePassword.aspx" style="color: #689f38; font-size: 16px;margin-top: 10px; text-decoration: none;">Change Password</a>
            </div>

            <div class="profile-main">
                <h3 class="mb-4">Account Details</h3>
                <asp:Label ID="lblMsg" runat="server" CssClass="d-block mb-3"></asp:Label>

                <div class="form-group">
                    <label class="form-label">Full Name</label>
                    <asp:TextBox ID="txtFullName" runat="server" CssClass="form-control-profile"></asp:TextBox>
                </div>

                <div class="form-group">
                    <label class="form-label">Phone Number</label>
                    <asp:TextBox ID="txtPhone" runat="server" CssClass="form-control-profile"></asp:TextBox>
                </div>

                <div class="form-group">
                    <label class="form-label">Delivery Address</label>
                    <asp:TextBox ID="txtAddress" runat="server" CssClass="form-control-profile" TextMode="MultiLine" Rows="3"></asp:TextBox>
                </div>

                <asp:Button ID="btnUpdateProfile" runat="server" Text="Save Changes" CssClass="btn-save" OnClick="btnUpdateProfile_Click" />
            </div>
        </div>
    </div>
</asp:Content>