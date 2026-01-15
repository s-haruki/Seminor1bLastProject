<%@ Page Language="vb" AutoEventWireup="false" EnableSessionState="True" Inherits="Seminor1bLastProject.RealTimeChatClient" CodeBehind="RealTimeChatClient.aspx.vb"%>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
  <meta charset="utf-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0" />
  <title>チャット</title>
  <script runat="server">
    ' 一人でコード作る分にはCodeBehindいらないと思うのでそのまま書いちゃう
    ' 再利用したいなら普通に別ファイルに分けてからインポートすればいし
    Protected Sub PageLoad() Handles Me.Load
      If Session("UserName") Is Nothing Then
        Response.Redirect("ChatLogin.aspx")
      End If
      NameLabel.Text = Session("UserName")

      ' SSE処理用のスクリプト
      ScriptManager.RegisterClientScriptBlock(Me, Me.GetType(), "SSEInit",
$"var source = new EventSource('chat.sse');
source.addEventListener('OnConnect', (event) => {{
  // 接続完了
}});

source.addEventListener('OnMessage', (event) => {{
  var chatBox = document.getElementById('{ChatTextBox.ClientID}');
  chatBox.value = event.data + '\n'+ chatBox.value;
}});", True)

      If Not IsCallback Then
        ChatTextBox.Text = ""
        ' TextBoxにデータを挿入 (バインドはしない)
        Dim data = sds_chat.Select(New DataSourceSelectArguments())
        For Each row In data
          ChatTextBox.Text &= String.Format("[{0}] {1}: {2}{3}", row("Timestamp"), row("UserName"), row("Message"), Environment.NewLine)
        Next
      End If
    End Sub

    Protected Sub SendButton_Click() Handles SendButton.Click
      sds_chat.InsertParameters("UserName").DefaultValue = Session("UserName")
      sds_chat.InsertParameters("Message").DefaultValue = MessageTextBox.Text
      sds_chat.Insert()

      ChatTextBox.Text = String.Format("[{0}] {1}: {2}{3}", Date.Now().ToString(), Session("UserName"), MessageTextBox.Text, Environment.NewLine) & ChatTextBox.Text
      MessageTextBox.Text = ""
    End Sub
  </script>
</head>
<body>
  <form id="ChatForm" runat="server">
    <div>
      <h1>リアルタイムチャット</h1>
      <div>
        <span>
          <asp:Label ID="NameLabel" runat="server" Text=""></asp:Label>:
          <asp:TextBox ID="MessageTextBox" runat="server" Width="300px"></asp:TextBox>
          <asp:Button ID="SendButton" runat="server" Text="送信" />
        </span>
      </div>
      <asp:TextBox ID="ChatTextBox" runat="server" Width="400px" Height="300px" TextMode="MultiLine" ReadOnly="True"></asp:TextBox>
      <asp:SqlDataSource ID="sds_chat" runat="server" ConnectionString="<%$ ConnectionStrings:SqlServer %>" SelectCommand="SELECT TOP (10) UserName, Message, Timestamp FROM Chat ORDER BY Timestamp DESC" DataSourceMode="DataReader" InsertCommand="INSERT INTO Chat(UserName, Message) VALUES (@UserName, @Message)">
        <InsertParameters>
          <asp:Parameter Name="UserName" />
          <asp:Parameter Name="Message" />
        </InsertParameters>
      </asp:SqlDataSource>
    </div>
  </form>
</body>
</html>
