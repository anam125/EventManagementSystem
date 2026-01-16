<%@ Page Title="" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="ViewEvents.aspx.cs" Inherits="EventManagementSystem.ViewEvents" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <h2>Upcoming Events</h2>

    <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" CssClass="styled-grid"
        HeaderStyle-CssClass="grid-header" RowStyle-CssClass="grid-row" AlternatingRowStyle-CssClass="grid-alt-row">
        <Columns>
            <asp:BoundField DataField="Name" HeaderText="Event Name" />
            <asp:BoundField DataField="Date" HeaderText="Date" DataFormatString="{0:yyyy-MM-dd}" />
            <asp:BoundField DataField="Location" HeaderText="Location" />
        </Columns>
    </asp:GridView>
</asp:Content>

