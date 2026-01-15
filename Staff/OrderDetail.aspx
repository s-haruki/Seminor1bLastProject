<%@ Page Language="vb" AutoEventWireup="false" CodeBehind="OrderDetail.aspx.vb" Inherits="Seminor1bLastProject.OrderDetail" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
  <meta charset="utf-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0" />
  <title>注文詳細 - クリング</title>
  <style>
    * {
      box-sizing: border-box;
    }
    body {
      font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
      background-color: #f5f5f5;
      margin: 0;
      padding: 20px;
    }
    h1 {
      color: #333;
      margin-bottom: 10px;
    }
    .back-link {
      display: inline-block;
      margin-bottom: 20px;
      color: #3f51b5;
      text-decoration: none;
      font-size: 14px;
    }
    .back-link:hover {
      text-decoration: underline;
    }
    .order-info {
      background: white;
      border-radius: 10px;
      box-shadow: 0 2px 10px rgba(0,0,0,0.1);
      padding: 20px;
      margin-bottom: 20px;
    }
    .order-info h2 {
      margin-top: 0;
      color: #3f51b5;
      font-size: 18px;
      border-bottom: 2px solid #3f51b5;
      padding-bottom: 10px;
    }
    .info-row {
      display: flex;
      padding: 10px 0;
      border-bottom: 1px solid #eee;
    }
    .info-row:last-child {
      border-bottom: none;
    }
    .info-label {
      font-weight: bold;
      color: #666;
      width: 150px;
    }
    .info-value {
      color: #333;
    }
    .grid-container {
      background: white;
      border-radius: 10px;
      box-shadow: 0 2px 10px rgba(0,0,0,0.1);
      overflow: hidden;
    }
    .grid-container h2 {
      margin: 0;
      padding: 20px;
      color: #3f51b5;
      font-size: 18px;
      border-bottom: 2px solid #3f51b5;
    }
    .items-grid {
      width: 100%;
      border-collapse: collapse;
    }
    .items-grid th {
      background-color: #3f51b5;
      color: white;
      padding: 15px;
      text-align: left;
      font-weight: 500;
    }
    .items-grid td {
      padding: 12px 15px;
      border-bottom: 1px solid #eee;
    }
    .items-grid tr:hover {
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
    .total-row {
      background-color: #f5f5f5;
      font-weight: bold;
    }
    .error-message {
      background-color: #ffebee;
      color: #c62828;
      padding: 20px;
      border-radius: 10px;
      text-align: center;
    }
    .flex {
      display: flex;
    }
    .row {
      flex-direction: row;
    }
    .order-info {
      flex: 1;
      margin: 1em;
    }
    .order-items {
      flex: 2;
      margin: 1em;
    }
    .full {
      width: 100%;
    }
  </style>
</head>
<body>
  <form id="form1" runat="server">
    <a href="Dashboard.aspx" class="back-link">← オーダー管理に戻る</a>
    <h1>注文詳細</h1>
    <div class="flex row full">
    <!-- 注文情報用SqlDataSource -->
    <asp:SqlDataSource ID="sdsOrder" runat="server" 
        ConnectionString="<%$ ConnectionStrings:SqlServer %>"
        SelectCommand="SELECT OrderId, TableNumber, OrderTime, TotalAmount, Status FROM dbo.Orders WHERE OrderId = @OrderId">
      <SelectParameters>
        <asp:QueryStringParameter Name="OrderId" QueryStringField="id" Type="Int32" DefaultValue="0" />
      </SelectParameters>
    </asp:SqlDataSource>
    
    <!-- 注文明細用SqlDataSource -->
    <asp:SqlDataSource  ID="sdsOrderItems" runat="server" 
        ConnectionString="<%$ ConnectionStrings:SqlServer %>"
        SelectCommand="SELECT p.Name AS ProductName, oi.UnitPrice, oi.Quantity, (oi.UnitPrice * oi.Quantity) AS Subtotal 
                       FROM dbo.OrderItems oi 
                       INNER JOIN dbo.Products p ON oi.ProductId = p.ProductId 
                       WHERE oi.OrderId = @OrderId 
                       ORDER BY oi.OrderItemId">
      <SelectParameters>
        <asp:QueryStringParameter Name="OrderId" QueryStringField="id" Type="Int32" DefaultValue="0" />
      </SelectParameters>
    </asp:SqlDataSource>
    
    <!-- 注文情報FormView -->
    <asp:FormView ID="fvOrder" CssClass="order-info" runat="server" DataSourceID="sdsOrder">
      <ItemTemplate>
        <div class="order-info">
          <h2>注文情報</h2>
          <div class="info-row">
            <span class="info-label">注文番号</span>
            <span class="info-value"><%# Eval("OrderId") %></span>
          </div>
          <div class="info-row">
            <span class="info-label">テーブル番号</span>
            <span class="info-value"><%# Eval("TableNumber") %></span>
          </div>
          <div class="info-row">
            <span class="info-label">注文日時</span>
            <span class="info-value"><%# Eval("OrderTime", "{0:yyyy/MM/dd HH:mm:ss}") %></span>
          </div>
          <div class="info-row">
            <span class="info-label">状態</span>
            <span class="info-value">
              <span class='<%# "status-badge status-" & Eval("Status").ToString() %>'><%# GetStatusText(Eval("Status")) %></span>
            </span>
          </div>
          <div class="info-row">
            <span class="info-label">合計金額</span>
            <span class="info-value" style="font-size: 1.2em; color: #e91e63;"><%# Eval("TotalAmount", "{0:C0}") %></span>
          </div>
        </div>
      </ItemTemplate>
      <EmptyDataTemplate>
        <div class="error-message">指定された注文が見つかりません。</div>
      </EmptyDataTemplate>
    </asp:FormView>
    
    <!-- 注文内容GridView -->
    <div class="grid-container order-items">
      <h2>注文内容</h2>
      <asp:GridView ID="gvOrderItems" runat="server" DataSourceID="sdsOrderItems" AutoGenerateColumns="False" CssClass="items-grid" 
          EmptyDataText="注文内容がありません" ShowHeaderWhenEmpty="True">
        <Columns>
          <asp:BoundField DataField="ProductName" HeaderText="商品名" />
          <asp:BoundField DataField="UnitPrice" HeaderText="単価" DataFormatString="{0:C0}" />
          <asp:BoundField DataField="Quantity" HeaderText="数量" />
          <asp:BoundField DataField="Subtotal" HeaderText="小計" DataFormatString="{0:C0}" />
        </Columns>
      </asp:GridView>
    </div>
    </div>
  </form>
</body>
</html>
