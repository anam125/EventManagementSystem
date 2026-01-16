<%@ Page Title="" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="CreateEvent.aspx.cs" Inherits="EventManagementSystem.CreateEvent" %>
<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <h2>Create a New Event</h2>

    <asp:Label ID="lblMessage" runat="server" ForeColor="Green" />

    <asp:Label runat="server" Text="Event Name"></asp:Label>
    <asp:TextBox ID="txtName" runat="server"></asp:TextBox>

    <asp:Label runat="server" Text="Event Date"></asp:Label>
    <asp:TextBox ID="txtDate" runat="server" TextMode="Date"></asp:TextBox>

    <asp:Label runat="server" Text="Location"></asp:Label>
    <asp:TextBox ID="txtLocation" runat="server"></asp:TextBox>

    <asp:Button ID="btnAdd" runat="server" CssClass="aspNetButton" Text="Add Event" OnClick="BtnAdd_Click" />

</asp:Content>
