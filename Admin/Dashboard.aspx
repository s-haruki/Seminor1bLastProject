<%@ Page Language="vb" AutoEventWireup="false" CodeBehind="Dashboard.aspx.vb" Inherits="Seminor1bLastProject.Dashboard" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
  <meta charset="utf-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0" />
  <title>管理者ダッシュボード - クリング</title>
</head>
<body>
    <form id="form1" runat="server">
        <div>
          <ul>
            <li>
              <a href="ManageMenu">メニュー（商品）の管理</a>
            </li>
            <li>
              <a href="CreateStuffAccount">スタッフ用アカウントの作成</a>
            </li>
            <li>
              <a href="ManageStaffAccounts">スタッフアカウントの管理</a>
            </li>
            <li>
              <a href="CreateAdminAccount">管理者アカウントの作成</a>
            </li>
            <li>
              <asp:Button runat="server" ID="logoutButton" Text="ログアウト" />
              <script runat="server">
                Protected Sub logoutButton_Click(sender As Object, e As EventArgs) Handles logoutButton.Click
                  Context.GetOwinContext().Authentication.SignOut()
                  Response.Redirect("~/AdminLogin")
                End Sub
               </script>
            </li>
          </ul>
        </div>
    </form>
</body>
</html>
