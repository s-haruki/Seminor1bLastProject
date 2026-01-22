<%@ Page Language="vb" AutoEventWireup="false" CodeBehind="Ringer.aspx.vb" Inherits="Seminor1bLastProject.Ringer" %>

<!DOCTYPE html>
<html>
<head runat="server">
  <meta charset="utf-8" />
  <title>スタッフ呼び出し - クリング</title>
  <meta name="viewport" content="width=device-width, initial-scale=1.0" />
  <link rel="stylesheet" href="/Style.css" /> 
</head>
<body>
  <form id="form1" runat="server">
    <div>
      <div class="block center backMenu">
        <a href="Menu"> 戻る</a>
      </div>
      <asp:RadioButton ID="RingRadioButton" CssClass="btn bell center" runat="server" AutoPostBack="True" Text="🔔" />
      <div class="callout block center">
        <asp:Label ID="CalloutLabel" runat="server" Text="↑スタッフ<wbr />呼び出し↑"></asp:Label>
      </div>
    </div>
  </form>
</body>
</html>
