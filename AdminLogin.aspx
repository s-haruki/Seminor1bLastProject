<%@ Page Language="vb" AutoEventWireup="false" CodeBehind="AdminLogin.aspx.vb" Inherits="Seminor1bLastProject.AdminLogin" %>
<%@ Import Namespace="Microsoft.AspNet.Identity.Owin" %>
<%@ Import Namespace="Microsoft.Owin" %>
<%@ Import Namespace="Owin" %>
<%@ Import Namespace="Seminor1bLastProject" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
  <meta charset="utf-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0" />
  <title>管理者ログイン - クリング</title>
</head>
<body>
  <form id="form1" runat="server">
    <div>
      <h2>管理者ログイン</h2>
      <asp:Label ID="Label1" runat="server" Text="ユーザー名:"></asp:Label>
      <asp:TextBox ID="UsernameTextBox" runat="server"></asp:TextBox>
      <br />
      <asp:Label ID="Label2" runat="server" Text="パスワード:"></asp:Label>
      <asp:TextBox ID="PasswordTextBox" runat="server" TextMode="Password"></asp:TextBox>
      <br />
      <asp:Button ID="LoginButton" runat="server" Text="ログイン" OnClick="LoginButton_Click" />
      <br />
      <asp:Label ID="MessageLabel" runat="server" ForeColor="Red"></asp:Label>
      <script runat="server">

        Protected Sub LoginButton_Click(sender As Object, e As EventArgs) Handles LoginButton.Click
          Dim username As String = UsernameTextBox.Text
          Dim password As String = PasswordTextBox.Text

          ' ユーザーのパスワードを検証します
          Dim manager = Context.GetOwinContext().GetUserManager(Of ApplicationUserManager)()
          Dim signinManager = Context.GetOwinContext().GetUserManager(Of ApplicationSignInManager)()

          Dim result = signinManager.PasswordSignIn(username, password, isPersistent:=False, shouldLockout:=False)
          Select Case result
            Case SignInStatus.Success
              ' ログイン成功
              Response.Redirect("~/Admin/Dashboard")
            Case SignInStatus.Failure
              ' ログイン失敗
              MessageLabel.Text = "ユーザー名、またはパスワードが異なります。"
            Case Else
              ' その他のケース（例: ロックアウト、確認が必要など）
              MessageLabel.Text = "ログインに失敗しました。"
          End Select
        End Sub
      </script>
    </div>
  </form>
</body>
</html>
