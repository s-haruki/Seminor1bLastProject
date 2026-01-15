<%@ Page Language="vb" AutoEventWireup="false" CodeBehind="Dashboard.aspx.vb" Inherits="Seminor1bLastProject.StuffDashboard" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
  <meta charset="utf-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0" />
  <title>ダッシュボード - クリング</title>
  <style>
    * {
      box-sizing: border-box;
    }
    body {
      font-family: sans-serif;
      background-color: #f5f5f5;
      margin: 0;
      padding: 20px;
    }
    h1, h2 {
      color: #333;
      margin-bottom: 20px;
    }
    h2 {
      margin-top: 30px;
      font-size: 1.3em;
    }
    .notification {
      position: fixed;
      top: 20px;
      right: 20px;
      background-color: #4CAF50;
      color: white;
      padding: 15px 25px;
      border-radius: 8px;
      box-shadow: 0 4px 12px rgba(0,0,0,0.15);
      display: none;
      z-index: 1000;
      animation: slideIn 0.3s ease-out;
    }
    @keyframes slideIn {
      from { transform: translateX(100%); opacity: 0; }
      to { transform: translateX(0); opacity: 1; }
    }
    .connection-status {
      padding: 8px 15px;
      border-radius: 20px;
      display: inline-block;
      margin-bottom: 15px;
      font-size: 14px;
    }
    .connected { background-color: #4CAF50; color: white; }
    .disconnected { background-color: #f44336; color: white; }
    .grid-container {
      background: white;
      border-radius: 10px;
      box-shadow: 0 2px 10px rgba(0,0,0,0.1);
      overflow: hidden;
      margin-bottom: 20px;
    }
    .orders-grid, .rings-grid {
      width: 100%;
      border-collapse: collapse;
    }
    .orders-grid th {
      background-color: #3f51b5;
      color: white;
      padding: 15px;
      text-align: left;
      font-weight: 500;
    }
    .rings-grid th {
      background-color: #ff9800;
      color: white;
      padding: 15px;
      text-align: left;
      font-weight: 500;
    }
    .orders-grid td, .rings-grid td {
      padding: 12px 15px;
      border-bottom: 1px solid #eee;
    }
    .orders-grid tr:hover, .rings-grid tr:hover {
      background-color: #f9f9f9;
    }
    .status-badge {
      padding: 5px 12px;
      border-radius: 15px;
      font-size: 12px;
      font-weight: bold;
    }
    .status-0 { background-color: #ffeb3b; color: #333; }
    .status-1 { background-color: #2196F3; color: white; }
    .status-2 { background-color: #4CAF50; color: white; }
    .status-3 { background-color: #9e9e9e; color: white; }
    .ring-status-0 { background-color: #ff5722; color: white; }
    .ring-status-1 { background-color: #2196F3; color: white; }
    .ring-status-2 { background-color: #9e9e9e; color: white; }
    .refresh-btn {
      background-color: #3f51b5;
      color: white;
      border: none;
      padding: 10px 20px;
      border-radius: 5px;
      cursor: pointer;
      margin-bottom: 15px;
    }
    .refresh-btn:hover {
      background-color: #303f9f;
    }
    .detail-btn {
      background-color: #eeeeee;
      color: black;
      border: none;
      padding: 6px 14px;
      border-radius: 4px;
      border: 1px solid black;
      cursor: pointer;
      font-size: 12px;
      text-decoration: none;
    }
    .detail-btn:hover {
      background-color: #dddddd;
    }
    .complete-btn {
      background-color: #4CAF50;
      color: white;
      border: none;
      padding: 6px 14px;
      border-radius: 4px;
      cursor: pointer;
      font-size: 12px;
    }
    .complete-btn:hover {
      background-color: #388E3C;
    }
    .empty-message {
      text-align: center;
      padding: 40px;
      color: #666;
    }
  </style>
</head>
<body>
  <form id="form1" runat="server">
    <h1>スタッフダッシュボード</h1>
    <span id="connectionStatus" class="connection-status disconnected">切断中</span>
    <asp:Button ID="btnRefresh" runat="server" Text="更新" CssClass="refresh-btn" OnClick="btnRefresh_Click" />
    
    <div id="notification" class="notification">新しい注文が入りました！</div>

    <!-- 呼び出し管理セクション -->
    <h2>🔔 呼び出し管理</h2>
    <asp:SqlDataSource ID="RingsDataSource" runat="server" 
        ConnectionString="<%$ ConnectionStrings:SqlServer %>"
        SelectCommand="SELECT RingId, SeiriUUID, RingTime, Status, ShopId FROM dbo.Rings WHERE Status = 0 ORDER BY RingId ASC"
        UpdateCommand="UPDATE dbo.Rings SET Status = @Status WHERE RingId = @RingId">
      <UpdateParameters>
        <asp:Parameter Name="Status" Type="Int32" />
        <asp:Parameter Name="RingId" Type="Int32" />
      </UpdateParameters>
    </asp:SqlDataSource>
    
    <div class="grid-container">
      <asp:GridView ID="gvRings" runat="server" AutoGenerateColumns="False" CssClass="rings-grid"
          DataSourceID="RingsDataSource" DataKeyNames="RingId"
          EmptyDataText="呼び出しはありません" ShowHeaderWhenEmpty="True"
          OnRowCommand="gvRings_RowCommand">
        <Columns>
          <asp:BoundField DataField="RingId" HeaderText="番号" ReadOnly="True" />
          <asp:BoundField DataField="RingTime" HeaderText="呼び出し日時" DataFormatString="{0:yyyy/MM/dd HH:mm:ss}" ReadOnly="True" />
          <asp:TemplateField HeaderText="状態">
            <ItemTemplate>
              <span class='<%# "status-badge ring-status-" & Eval("Status").ToString() %>'>
                <%# GetRingStatusText(Eval("Status")) %>
              </span>
            </ItemTemplate>
          </asp:TemplateField>
          <asp:TemplateField HeaderText="操作">
            <ItemTemplate>
              <asp:Button ID="btnComplete" runat="server" Text="対応完了" CssClass="complete-btn"
                  CommandName="CompleteRing" CommandArgument='<%# Eval("RingId") %>' />
            </ItemTemplate>
          </asp:TemplateField>
        </Columns>
      </asp:GridView>
    </div>

    <!-- オーダー管理セクション -->
    <h2>📋 オーダー管理</h2>
    <div class="grid-container">
      <asp:GridView ID="gvOrders" runat="server" AutoGenerateColumns="False" CssClass="orders-grid" 
          EmptyDataText="注文はありません" ShowHeaderWhenEmpty="True">
        <Columns>
          <asp:BoundField DataField="OrderId" HeaderText="注文番号" />
          <asp:BoundField DataField="TableNumber" HeaderText="テーブル番号" />
          <asp:BoundField DataField="OrderTime" HeaderText="注文日時" DataFormatString="{0:yyyy/MM/dd HH:mm}" />
          <asp:BoundField DataField="TotalAmount" HeaderText="合計金額" DataFormatString="{0:C0}" />
          <asp:TemplateField HeaderText="状態">
            <ItemTemplate>
              <span class='<%# "status-badge status-" & Eval("Status").ToString() %>'>
                <%# GetStatusText(Eval("Status")) %>
              </span>
            </ItemTemplate>
          </asp:TemplateField>
          <asp:TemplateField HeaderText="内容">
            <ItemTemplate>
              <a href='<%# "OrderDetail.aspx?id=" & Eval("OrderId").ToString() %>' class="detail-btn">内容</a>
            </ItemTemplate>
          </asp:TemplateField>
        </Columns>
      </asp:GridView>
    </div>
  </form>

  <script type="text/javascript">
    var eventSource;
    
    function connectSSE() {
      if (eventSource) {
        eventSource.close();
      }
      
      eventSource = new EventSource('/chat.sse');
      
      eventSource.addEventListener('OnConnect', function(e) {
        document.getElementById('connectionStatus').className = 'connection-status connected';
        document.getElementById('connectionStatus').textContent = '接続中';
        console.log('SSE接続完了:', e.data);
      });
      
      eventSource.addEventListener('OnOrder', function(e) {
        console.log('新規注文:', e.data);
        showNotification();
        // ページをリロードして最新データを取得
        setTimeout(function() {
          document.getElementById('<%= btnRefresh.ClientID %>').click();
        }, 500);
      });
      
      eventSource.onerror = function(e) {
        document.getElementById('connectionStatus').className = 'connection-status disconnected';
        document.getElementById('connectionStatus').textContent = '切断中';
        console.log('SSE接続エラー');
        // 再接続を試みる
        setTimeout(connectSSE, 5000);
      };
    }
    
    function showNotification() {
      var notif = document.getElementById('notification');
      notif.style.display = 'block';
      setTimeout(function() {
        notif.style.display = 'none';
      }, 3000);
    }
    
    // ページ読み込み時にSSE接続
    window.onload = connectSSE;
  </script>
</body>
</html>
