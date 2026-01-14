<%@ Page Language="vb" AutoEventWireup="false" CodeBehind="Default.aspx.vb" Inherits="Seminor1bLastProject.Default_aspx" %>

<!DOCTYPE html>
<html>
<head runat="server">
  <meta charset="utf-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0" />
  <title>Hello, world!</title>
</head>
<body>
<form id="topPageForm" runat="server">
  <div>
    <h1>
    Hello, world!
    </h1>
    <p>
      Checkout my favorite website:
    </p>
    <asp:ListView ID="linkListView" runat="server" DataSourceID="sds_link">
      <ItemTemplate>
        <div style="margin-bottom:20px;">
          <h2>
            <a href='<%# Eval("Url") %>' target="_blank"><%# Eval("Title") %></a>
          </h2>
          <p>
            <%# Eval("Description") %>
          </p>
        </div>
      </ItemTemplate>
    </asp:ListView>
  </div>
  <asp:SqlDataSource ID="sds_link" runat="server" ConnectionString="<%$ ConnectionStrings:MainDB %>" ProviderName="<%$ ConnectionStrings:MainDB.ProviderName %>" SelectCommand="SELECT [Url], [Title], [Description] FROM [Link] ORDER BY [Id]"></asp:SqlDataSource>
</form>
</body>
</html>
