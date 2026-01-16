<%@ Page Title="" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="ViewRegistrations.aspx.cs" Inherits="EventManagementSystem.ViewRegistrations" %>
<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <h2>Registrations</h2>

    <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" CssClass="styled-grid"
        HeaderStyle-CssClass="grid-header" RowStyle-CssClass="grid-row" AlternatingRowStyle-CssClass="grid-alt-row">
        <Columns>
            <asp:BoundField DataField="Name" HeaderText="Name" />
            <asp:BoundField DataField="Email" HeaderText="Email" />
            <asp:BoundField DataField="EventName" HeaderText="EventName" />
        </Columns>
    </asp:GridView>
</asp:Content>
