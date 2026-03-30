<%@ Page Title="" Language="C#" MasterPageFile="~/Admin/AdminLayout.master" AutoEventWireup="true" CodeBehind="Feedback.aspx.cs" Inherits="Serena.Admin.Feedback" %>

<asp:Content ID="Content1" ContentPlaceHolderID="AdminContent" runat="server">
    
    <div class="d-flex justify-content-between flex-wrap flex-md-nowrap align-items-center pb-2 mb-3 border-bottom">
        <h1 class="h2">Customer Feedback</h1>
    </div>
    
    <div class="card">
        <div class="card-body">
            <asp:GridView ID="gvFeedback" runat="server" CssClass="table table-striped" 
                AutoGenerateColumns="False" OnRowCommand="gvFeedback_RowCommand">
                <Columns>
                    <asp:BoundField DataField="FeedbackID" HeaderText="ID" />
                    <asp:BoundField DataField="CustomerName" HeaderText="Customer" />
                    <asp:BoundField DataField="Email" HeaderText="Email" />
                    <asp:BoundField DataField="Rating" HeaderText="Rating" />
                    <asp:BoundField DataField="Comment" HeaderText="Comment" />
                    <asp:BoundField DataField="Date" HeaderText="Date" DataFormatString="{0:dd/MM/yyyy}" />
                    <asp:TemplateField HeaderText="Actions">
                        <ItemTemplate>
                            <asp:Button ID="btnReply" runat="server" Text="Reply" CommandName="ReplyFeedback" 
                                CommandArgument='<%# Eval("FeedbackID") %>' CssClass="btn btn-sm btn-primary" />
                            <asp:Button ID="btnDelete" runat="server" Text="Delete" CommandName="DeleteFeedback" 
                                CommandArgument='<%# Eval("FeedbackID") %>' CssClass="btn btn-sm btn-danger" />
                        </ItemTemplate>
                    </asp:TemplateField>
                </Columns>
            </asp:GridView>
        </div>
    </div>
    
</asp:Content>