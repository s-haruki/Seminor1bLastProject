<%@ Page Language="vb" AutoEventWireup="false" CodeBehind="Menu.aspx.vb" Inherits="Seminor1bLastProject.Menu" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
  <meta charset="utf-8" />
  <title>メニュー - クリング</title>
  <meta name="viewport" content="width=device-width, initial-scale=1.0" />
  <link rel="stylesheet" href="/MenuStyle.css" />
</head>
<body>
  <form id="form1" runat="server">
    <asp:ScriptManager ID="ScriptManager1" runat="server" />
    
    <div class="menu-container">
      <!-- サイドバー: カテゴリ選択 -->
      <aside class="sidebar">
        <div class="sidebar-logo">Menu</div>
        <nav class="category-nav">
          <asp:UpdatePanel ID="UpdatePanelCategory" runat="server">
            <ContentTemplate>
              <asp:RadioButtonList ID="CategoryRadioButtonList" runat="server" 
                DataSourceID="SdsCategory" 
                DataTextField="Name" 
                DataValueField="CategoryId"
                AutoPostBack="True"
                OnSelectedIndexChanged="CategoryRadioButtonList_SelectedIndexChanged">
              </asp:RadioButtonList>
            </ContentTemplate>
          </asp:UpdatePanel>
        </nav>
        <nav class="caller-nav">
          <a href="Ringer"><span class="bell">🔔</span><br />スタッフ<br />呼び出し</a>
        </nav>
      </aside>

      <!-- メインコンテンツ: メニューリスト -->
      <main class="main-content">
        <!-- ヘッダー -->
        <header class="menu-header">
          <h1>メニューを選択してください</h1>
          <div class="table-number">テーブル番号: <asp:Label ID="LblTableNumber" runat="server" Text="--" /></div>
        </header>

        <!-- メニューグリッド -->
        <asp:UpdatePanel ID="UpdatePanelMenu" runat="server">
          <ContentTemplate>
            <section class="menu-grid">
              <asp:Repeater ID="RptProducts" runat="server" DataSourceID="SdsProducts">
                <ItemTemplate>
                  <div class='<%# If(Convert.ToBoolean(Eval("IsAvailable")), "menu-card", "menu-card unavailable") %>'>
                    <div>
                      <div class="menu-card-image"><%# Eval("ImageUrl") %></div>
                      <div class="menu-card-name"><%# Eval("Name") %></div>
                      <div class="menu-card-price">¥<%# String.Format("{0:N0}", Eval("Price")) %></div>
                    </div>
                    <div class="menu-card-footer">
                      <asp:Button ID="BtnAddToCart" runat="server" 
                        Text="+ 追加" 
                        CssClass="add-btn"
                        CommandName="AddToCart"
                        CommandArgument='<%# Eval("ProductId") %>'
                        OnClick="BtnAddToCart_Click"
                        Visible='<%# Convert.ToBoolean(Eval("IsAvailable")) %>' />
                    </div>
                  </div>
                </ItemTemplate>
              </asp:Repeater>
            </section>
          </ContentTemplate>
          <Triggers>
            <asp:AsyncPostBackTrigger ControlID="CategoryRadioButtonList" EventName="SelectedIndexChanged" />
          </Triggers>
        </asp:UpdatePanel>
      </main>

      <!-- 右サイドバー: カート -->
      <aside class="cart-sidebar">
        <div class="cart-header">
          <h2>
            <svg class="cart-header-icon" xmlns="http://www.w3.org/2000/svg" viewBox="0 0 20 20" fill="currentColor">
              <path d="M3 1a1 1 0 000 2h1.22l.305 1.222a.997.997 0 00.01.042l1.358 5.43-.893.892C3.74 11.846 4.632 14 6.414 14H15a1 1 0 100-2H6.414l1-1H14a1 1 0 00.894-.553l3-6A1 1 0 0017 3H4.615L4.17 1.223A1 1 0 003.22 1H3zM7 16a2 2 0 114 0 2 2 0 01-4 0zM13 16a2 2 0 114 0 2 2 0 01-4 0z" />
            </svg>
            ご注文リスト
          </h2>
        </div>

        <asp:UpdatePanel ID="UpdatePanelCart" runat="server">
          <ContentTemplate>
            <!-- カートアイテム -->
            <div class="cart-items">
              <asp:Panel ID="PnlCartEmpty" runat="server" CssClass="cart-empty">
                カートは空です
              </asp:Panel>
              
              <asp:GridView ID="GvCart" runat="server" 
                AutoGenerateColumns="False"
                DataKeyNames="ProductId"
                ShowHeader="False"
                GridLines="None"
                CssClass="cart-gridview"
                OnRowCommand="GvCart_RowCommand">
                <Columns>
                  <asp:TemplateField>
                    <ItemTemplate>
                      <div class="cart-item">
                        <div class="cart-item-image"><%# Eval("ImageUrl") %></div>
                        <div class="cart-item-info">
                          <div class="cart-item-name"><%# Eval("Name") %></div>
                          <div class="cart-item-price">¥<%# String.Format("{0:N0}", CDec(Eval("UnitPrice")) * CInt(Eval("Quantity"))) %></div>
                        </div>
                        <div class="cart-item-quantity">
                          <asp:Button ID="BtnDecrease" runat="server" 
                            Text="-" 
                            CssClass="quantity-btn"
                            CommandName="Decrease"
                            CommandArgument='<%# Eval("ProductId") %>' />
                          <span class="quantity-value"><%# Eval("Quantity") %></span>
                          <asp:Button ID="BtnIncrease" runat="server" 
                            Text="+" 
                            CssClass="quantity-btn"
                            CommandName="Increase"
                            CommandArgument='<%# Eval("ProductId") %>' />
                        </div>
                      </div>
                    </ItemTemplate>
                  </asp:TemplateField>
                </Columns>
              </asp:GridView>
            </div>

            <!-- 会計エリア -->
            <div class="cart-footer">
              <div class="cart-total">
                <span>合計 (税込)</span>
                <span class="cart-total-price">¥<asp:Label ID="LblTotalPrice" runat="server" Text="0" /></span>
              </div>
              <asp:Button ID="BtnOrderConfirm" runat="server" 
                Text="注文を確定する" 
                CssClass="order-btn"
                OnClick="BtnOrderConfirm_Click" />
            </div>
          </ContentTemplate>
          <Triggers>
            <asp:AsyncPostBackTrigger ControlID="RptProducts" />
          </Triggers>
        </asp:UpdatePanel>
      </aside>
    </div>

    <!-- 通知トースト -->
    <asp:Panel ID="PnlToast" runat="server" CssClass="toast hidden">
      <asp:Label ID="LblToastMessage" runat="server" Text="注文を送信しました" />
    </asp:Panel>

    <!-- データソース -->
    <asp:SqlDataSource ID="SdsCategory" runat="server" 
      ConnectionString="<%$ ConnectionStrings:SqlServer %>" 
      SelectCommand="SELECT 0 AS CategoryId, N'すべて' AS Name, 0 AS DisplayOrder UNION ALL SELECT [CategoryId], [Name], [DisplayOrder] FROM [Categories] ORDER BY [DisplayOrder]">
    </asp:SqlDataSource>
    
    <asp:SqlDataSource ID="SdsProducts" runat="server" 
      ConnectionString="<%$ ConnectionStrings:SqlServer %>" 
      SelectCommand="SELECT [ProductId], [CategoryId], [Name], [Price], [ImageUrl], [Description], [IsAvailable] FROM [Products] WHERE (@CategoryId = 0 OR [CategoryId] = @CategoryId) ORDER BY [CategoryId], [ProductId]">
      <SelectParameters>
        <asp:ControlParameter ControlID="CategoryRadioButtonList" Name="CategoryId" PropertyName="SelectedValue" DefaultValue="0" Type="Int32" />
      </SelectParameters>
    </asp:SqlDataSource>

  </form>
</body>
</html>
