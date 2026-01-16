<%@ Page Title="Contact" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="ContactUs.aspx.cs" Inherits="EventManagementSystem.Contact" %>

<asp:Content ID="Content" ContentPlaceHolderID="MainContent" runat="server">
    <h2>Contact Us</h2>

    <asp:Label ID="lblMessage" runat="server" ForeColor="Green" />

    <asp:Label runat="server" Text="Your Name"></asp:Label>
    <asp:TextBox ID="txtName" runat="server"></asp:TextBox>

    <asp:Label runat="server" Text="Email"></asp:Label>
    <asp:TextBox ID="txtEmail" runat="server" TextMode="Email"></asp:TextBox>

    <asp:Label runat="server" Text="Message"></asp:Label>
    <asp:TextBox ID="txtMessage" runat="server" TextMode="MultiLine" Rows="5"></asp:TextBox>

    <asp:Button ID="btnSend" runat="server" CssClass="aspNetButton" Text="Send Message" OnClick="BtnSend_Click" />

</asp:Content>
