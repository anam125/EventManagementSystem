<%@ Page Title="" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Register.aspx.cs" Inherits="EventManagementSystem.Register" %>
<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
<h2>Register for an Event</h2>

    <asp:Label ID="lblStatus" runat="server" ForeColor="Green" />

    <asp:Label runat="server" Text="Your Name"></asp:Label>
    <asp:TextBox ID="txtName" runat="server"></asp:TextBox>

    <asp:Label runat="server" Text="Email"></asp:Label>
    <asp:TextBox ID="txtEmail" runat="server" TextMode="Email"></asp:TextBox>

    <asp:Label runat="server" Text="Select Event"></asp:Label>
    <asp:DropDownList ID="ddlEvents" runat="server"></asp:DropDownList>

    <asp:Button ID="btnRegister" runat="server" CssClass="aspNetButton" Text="Register" OnClick="BtnRegister_Click" />

    </asp:Content>

