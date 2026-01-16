<%@ Page Title="" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="AdminLogin.aspx.cs" Inherits="EventManagementSystem.AdminLogin" %>
<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <h2 style="color: #007bff;">Admin Login</h2>
    <asp:Label ID="lblMessage" runat="server" ForeColor="Red"></asp:Label><br /><br />

    <asp:Label Text="Username:" runat="server" />
    <asp:TextBox ID="txtUsername" runat="server"></asp:TextBox><br /><br />

    <asp:Label Text="Password:" runat="server" />
    <asp:TextBox ID="txtPassword" TextMode="Password" runat="server"></asp:TextBox><br /><br />

    <asp:Button ID="btnLogin" runat="server" Text="Login" OnClick="BtnLogin_Click" />

</asp:Content>
