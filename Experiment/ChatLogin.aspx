<%@ Page Language="vb" AutoEventWireup="false" EnableSessionState="True" CodeBehind="ChatLogin.aspx.vb" Inherits="Seminor1bLastProject.ChatLogin" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
  <meta charset="utf-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0" />
  <title>ログイン</title>
  <script runat="server">
    Protected Sub LoginButton_Click(sender As Object, e As EventArgs) Handles LoginButton.Click
      Session("UserName") = NameTextBox.Text
      Response.Redirect("RealTimeChatClient.aspx")
    End Sub
  </script>
</head>
<body>
  <form id="LoginForm" runat="server">
    <div>
      <p>名前を入力:</p> <asp:TextBox ID="NameTextBox" runat="server"></asp:TextBox>
      <asp:Button ID="LoginButton" runat="server" Text="入室" OnClick="LoginButton_Click" />
    </div>
  </form>
</body>
</html>
