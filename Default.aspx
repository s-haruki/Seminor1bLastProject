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
    <p>利便性のありそうなリンク</p>
    <ul>
      <li><a href="/OnBoarding.aspx?s=hoge">お客さん用リンク</a> (席: 01)</li>
      <ul>
        <li><a href="/Menu.aspx">メニュー画面</a></li>
        <li><a href="/Ringer.aspx">スタッフ呼び出し画面</a></li>
      </ul>
      <li><a href="/Staff/StuffLogin.aspx">スタッフ用ログイン</a></li>
      <li><a href="/Admin/AdminLogin.aspx">管理者用ログイン</a></li>
    </ul>
    <ul>
      <li>実験</li>
      <ul>
        <li><a href="/Experiment/ChatLogin.aspx">チャット</a></li>
      </ul>
    </ul>
  </div>
</form>
</body>
</html>
