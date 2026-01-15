<%@ Page Language="vb" AutoEventWireup="false" CodeBehind="CreateAdminAccount.aspx.vb" Inherits="Seminor1bLastProject.CreateAdminAccount" %>
<%@ Import Namespace="Microsoft.AspNet.Identity.Owin" %>
<%@ Import Namespace="Microsoft.Owin" %>
<%@ Import Namespace="Owin" %>
<%@ Import Namespace="Seminor1bLastProject" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
  <meta charset="utf-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0" />
  <title>管理者アカウント作成 - クリング</title>
</head>
<body>
  <form id="form1" runat="server">
    <div>
      <h2>管理者アカウント作成</h2>
      <asp:Label ID="Label1" runat="server" Text="ユーザー名:"></asp:Label>
      <asp:TextBox ID="UsernameTextBox" runat="server"></asp:TextBox>
      <br />
      <asp:Label ID="Label2" runat="server" Text="パスワード:"></asp:Label>
      <asp:TextBox ID="PasswordTextBox" runat="server" TextMode="Password"></asp:TextBox>
      <br />
      <asp:Button ID="CreateAccountButton" runat="server" Text="アカウント作成" OnClick="CreateAccountButton_Click" />
      <br />
      <asp:Label ID="MessageLabel" runat="server" ForeColor="Red"></asp:Label>
      <script runat="server">
        Protected Sub CreateAccountButton_Click(sender As Object, e As EventArgs) Handles CreateAccountButton.Click
          Dim username As String = UsernameTextBox.Text
          Dim password As String = PasswordTextBox.Text
          ' 新しい管理者アカウントを作成します
          Dim manager = Context.GetOwinContext().GetUserManager(Of ApplicationUserManager)()
          Dim user = New ApplicationUser() With {
                    .UserName = username,
                    .ShopID = manager.FindByNameAsync(Context.User.Identity.Name).Result.ShopID
                  }
          Dim result = manager.CreateAsync(user, password).Result
          If result.Succeeded Then
            ' 管理者ロールをユーザーに割り当てます
            manager.AddToRoleAsync(user.Id, "admin").Wait()
            MessageLabel.ForeColor = System.Drawing.Color.Green
            MessageLabel.Text = "管理者アカウントが正常に作成されました。"
          Else
            ' エラーメッセージを表示します
            MessageLabel.Text = String.Join("<br/>", result.Errors)
          End If
        End Sub
      </script>
    </div>
  </form>
</body>
</html>
