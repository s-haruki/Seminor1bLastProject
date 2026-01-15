<%@ Page Language="vb" AutoEventWireup="false" CodeBehind="ShopConfig.aspx.vb" Inherits="Seminor1bLastProject.ShopConfig" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
<meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
    <title></title>
</head>
<body>
  <form id="form1" runat="server">
    <asp:FormView ID="FormView1" runat="server" DataKeyNames="Id" DataSourceID="SqlDataSource1">
      <EditItemTemplate>
        Id:
        <asp:Label ID="IdLabel1" runat="server" Text='<%# Eval("Id") %>' />
        <br />
        Name:
        <asp:TextBox ID="NameTextBox" runat="server" Text='<%# Bind("Name") %>' />
        <br />
        Location:
        <asp:TextBox ID="LocationTextBox" runat="server" Text='<%# Bind("Location") %>' />
        <br />
        <asp:LinkButton ID="UpdateButton" runat="server" CausesValidation="True" CommandName="Update" Text="更新" />
        &nbsp;<asp:LinkButton ID="UpdateCancelButton" runat="server" CausesValidation="False" CommandName="Cancel" Text="キャンセル" />
      </EditItemTemplate>
      <InsertItemTemplate>
        Id:
        <asp:TextBox ID="IdTextBox" runat="server" Text='<%# Bind("Id") %>' />
        <br />
        Name:
        <asp:TextBox ID="NameTextBox" runat="server" Text='<%# Bind("Name") %>' />
        <br />
        Location:
        <asp:TextBox ID="LocationTextBox" runat="server" Text='<%# Bind("Location") %>' />
        <br />
        <asp:LinkButton ID="InsertButton" runat="server" CausesValidation="True" CommandName="Insert" Text="挿入" />
        &nbsp;<asp:LinkButton ID="InsertCancelButton" runat="server" CausesValidation="False" CommandName="Cancel" Text="キャンセル" />
      </InsertItemTemplate>
      <ItemTemplate>
        店舗名:
        <asp:Label ID="NameLabel" runat="server" Text='<%# Bind("Name") %>' />
        <br />
        場所:
        <asp:Label ID="LocationLabel" runat="server" Text='<%# Bind("Location") %>' />
        <br />
      </ItemTemplate>
    </asp:FormView>
    <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="<%$ ConnectionStrings:SqlServer %>" SelectCommand="SELECT * FROM [Shop]"></asp:SqlDataSource>
  </form>
</body>
</html>
