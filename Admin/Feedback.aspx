<%@ Page Title="" Language="C#" MasterPageFile="~/Admin/AdminLayout.master" AutoEventWireup="true" CodeBehind="Feedback.aspx.cs" Inherits="Serena.Admin.Feedback" %>

<asp:Content ID="Content1" ContentPlaceHolderID="AdminContent" runat="server">
    <style>
        .feedback-header { margin-bottom: 25px; }
        .feedback-header h2 { font-weight: 700; color: #1e293b; }
        
        .rating-badge {
            background-color: #fef3c7;
            color: #d97706;
            padding: 4px 10px;
            border-radius: 6px;
            font-weight: 600;
            font-size: 0.85rem;
        }

        .btn-action {
            padding: 6px 12px;
            border-radius: 6px;
            font-size: 0.85rem;
            border: 1px solid #e2e8f0;
            background: #fff;
            transition: all 0.2s;
            cursor: pointer;
            text-decoration: none;
            display: inline-block;
        }

        .btn-reply { color: #689f38; }
        .btn-reply:hover { background: #f0fdf4; border-color: #689f38; }
        
        .btn-delete { color: #dc2626; margin-left: 8px; }
        .btn-delete:hover { background: #fef2f2; border-color: #dc2626; }

        .table-feedback { width: 100%; border-collapse: collapse; margin-top: 10px; }
        .table-feedback th { text-align: left; background: #f8fafc; padding: 12px 15px; color: #64748b; font-size: 0.75rem; text-transform: uppercase; }
        .table-feedback td { padding: 15px; border-bottom: 1px solid #f1f5f9; vertical-align: top; font-size: 0.9rem; }
        
        .comment-text { color: #475569; line-height: 1.5; max-width: 400px; }
    </style>

    <div class="feedback-header">
        <h2>Customer Feedback</h2>
        <p class="text-muted">Review and manage messages from your users.</p>
    </div>

    <div class="card-container" style="background:#fff; border-radius:12px; border:1px solid #e2e8f0; overflow:hidden;">
        <asp:GridView ID="gvFeedback" runat="server" AutoGenerateColumns="False" 
            GridLines="None" CssClass="table-feedback" OnRowCommand="gvFeedback_RowCommand">
            <Columns>
                <asp:BoundField DataField="FeedbackID" HeaderText="ID" />
                
                <asp:TemplateField HeaderText="Customer">
                    <ItemTemplate>
                        <div style="font-weight:600;"><%# Eval("CustomerName") %></div>
                        <div style="font-size:0.8rem; color:#94a3b8;"><%# Eval("Email") %></div>
                    </ItemTemplate>
                </asp:TemplateField>

                <asp:TemplateField HeaderText="Rating">
                    <ItemTemplate>
                        <span class="rating-badge">
                            <i class="fas fa-star" style="font-size:0.75rem;"></i> <%# Eval("Rating") %>/5
                        </span>
                    </ItemTemplate>
                </asp:TemplateField>

                <asp:TemplateField HeaderText="Comment">
                    <ItemTemplate>
                        <div class="comment-text"><%# Eval("Comment") %></div>
                        <div style="font-size:0.75rem; color:#cbd5e1; margin-top:5px;">
                            Submitted on: <%# Eval("Date", "{0:MMM dd, yyyy}") %>
                        </div>
                    </ItemTemplate>
                </asp:TemplateField>

                <asp:TemplateField HeaderText="Actions">
                    <ItemTemplate>
                        <asp:LinkButton ID="btnReply" runat="server" CommandName="ReplyFeedback" 
                            CommandArgument='<%# Eval("FeedbackID") %>' CssClass="btn-action btn-reply">
                            <i class="fas fa-reply"></i> Reply
                        </asp:LinkButton>
                        
                        <asp:LinkButton ID="btnDelete" runat="server" CommandName="DeleteFeedback" 
                            CommandArgument='<%# Eval("FeedbackID") %>' CssClass="btn-action btn-delete"
                            OnClientClick="return confirm('Are you sure you want to remove this feedback?');">
                            <i class="fas fa-trash"></i>
                        </asp:LinkButton>
                    </ItemTemplate>
                </asp:TemplateField>
            </Columns>
            <EmptyDataTemplate>
                <div style="padding: 40px; text-align: center; color: #94a3b8;">
                    No feedback received yet.
                </div>
            </EmptyDataTemplate>
        </asp:GridView>
    </div>
</asp:Content>