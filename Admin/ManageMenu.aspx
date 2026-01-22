<%@ Page Language="vb" AutoEventWireup="false" CodeBehind="ManageMenu.aspx.vb" Inherits="Seminor1bLastProject.ManageMenu" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
  <meta charset="utf-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0" />
  <title>メニュー管理 - クリング</title>
  <style>
    body { font-family: Arial, sans-serif; margin: 20px; background-color: #f5f5f5; }
    h2 { color: #333; }
    .back-link { margin-bottom: 20px; display: block; color: #4CAF50; text-decoration: none; }
    .back-link:hover { text-decoration: underline; }
    
    /* セクション */
    .section { background: white; padding: 20px; margin-bottom: 20px; border-radius: 8px; box-shadow: 0 2px 4px rgba(0,0,0,0.1); }
    .section h3 { margin-top: 0; color: #333; border-bottom: 2px solid #4CAF50; padding-bottom: 10px; }
    
    /* フォーム */
    .form-group { margin-bottom: 15px; }
    .form-group label { display: block; margin-bottom: 5px; font-weight: bold; color: #555; }
    .form-group input, .form-group select, .form-group textarea { 
      width: 100%; max-width: 400px; padding: 10px; border: 1px solid #ddd; border-radius: 4px; box-sizing: border-box; 
    }
    .form-group textarea { height: 80px; resize: vertical; }
    .form-group input[type="checkbox"] { width: auto; }
    
    /* ボタン */
    .btn { padding: 10px 20px; cursor: pointer; border: none; border-radius: 4px; font-size: 14px; }
    .btn-primary { background-color: #4CAF50; color: white; }
    .btn-primary:hover { background-color: #45a049; }
    .btn-edit { background-color: #2196F3; color: white; padding: 5px 10px; }
    .btn-delete { background-color: #f44336; color: white; padding: 5px 10px; }
    .btn-cancel { background-color: #808080; color: white; padding: 5px 10px; }
    .btn-update { background-color: #4CAF50; color: white; padding: 5px 10px; }
    
    /* グリッド */
    .menu-grid { width: 100%; border-collapse: collapse; margin-top: 15px; }
    .menu-grid th, .menu-grid td { border: 1px solid #ddd; padding: 10px; text-align: left; }
    .menu-grid th { background-color: #4CAF50; color: white; }
    .menu-grid tr:nth-child(even) { background-color: #f9f9f9; }
    .menu-grid tr:hover { background-color: #f1f1f1; }
    .menu-grid input[type="text"], .menu-grid input[type="number"] { width: 100%; padding: 5px; box-sizing: border-box; }
    .menu-grid select { padding: 5px; }
    
    /* メッセージ */
    .message { margin: 10px 0; padding: 10px; border-radius: 4px; }
    .success { background-color: #dff0d8; color: #3c763d; }
    .error { background-color: #f2dede; color: #a94442; }
    
    /* カテゴリタブ */
    .category-filter { margin-bottom: 15px; }
    .category-filter label { margin-right: 10px; }
  </style>
</head>
<body>
  <form id="form1" runat="server">
    <div>
      <a href="Dashboard" class="back-link">← ダッシュボードに戻る</a>
      <h2>メニュー（商品）管理</h2>
      
      <asp:Label ID="MessageLabel" runat="server" CssClass="message" Visible="false"></asp:Label>
      
      <!-- 新規商品追加セクション -->
      <div class="section">
        <h3>新規商品を追加</h3>
        
        <div class="form-group">
          <label for="txtProductName">商品名 *</label>
          <asp:TextBox ID="txtProductName" runat="server" MaxLength="100"></asp:TextBox>
          <asp:RequiredFieldValidator ID="rfvProductName" runat="server" ControlToValidate="txtProductName" 
            ErrorMessage="商品名を入力してください" ForeColor="Red" Display="Dynamic" ValidationGroup="AddProduct">
          </asp:RequiredFieldValidator>
        </div>
        
        <div class="form-group">
          <label for="ddlCategory">カテゴリ *</label>
          <asp:DropDownList ID="ddlCategory" runat="server" DataSourceID="SdsCategories" 
            DataTextField="Name" DataValueField="CategoryId" AppendDataBoundItems="true">
            <asp:ListItem Value="" Text="-- 選択してください --"></asp:ListItem>
          </asp:DropDownList>
          <asp:RequiredFieldValidator ID="rfvCategory" runat="server" ControlToValidate="ddlCategory" 
            ErrorMessage="カテゴリを選択してください" ForeColor="Red" Display="Dynamic" ValidationGroup="AddProduct">
          </asp:RequiredFieldValidator>
        </div>
        
        <div class="form-group">
          <label for="txtPrice">価格（円） *</label>
          <asp:TextBox ID="txtPrice" runat="server" TextMode="Number"></asp:TextBox>
          <asp:RequiredFieldValidator ID="rfvPrice" runat="server" ControlToValidate="txtPrice" 
            ErrorMessage="価格を入力してください" ForeColor="Red" Display="Dynamic" ValidationGroup="AddProduct">
          </asp:RequiredFieldValidator>
          <asp:RangeValidator ID="rvPrice" runat="server" ControlToValidate="txtPrice" 
            MinimumValue="0" MaximumValue="999999" Type="Integer"
            ErrorMessage="価格は0〜999999の範囲で入力してください" ForeColor="Red" Display="Dynamic" ValidationGroup="AddProduct">
          </asp:RangeValidator>
        </div>
        
        <div class="form-group">
          <label for="txtImageUrl">画像URL</label>
          <asp:TextBox ID="txtImageUrl" runat="server" MaxLength="500"></asp:TextBox>
        </div>
        
        <div class="form-group">
          <label for="txtDescription">説明</label>
          <asp:TextBox ID="txtDescription" runat="server" TextMode="MultiLine" MaxLength="500"></asp:TextBox>
        </div>
        
        <div class="form-group">
          <asp:CheckBox ID="chkIsAvailable" runat="server" Text=" 販売中" Checked="true" />
        </div>
        
        <asp:Button ID="btnAddProduct" runat="server" Text="商品を追加" CssClass="btn btn-primary" 
          OnClick="btnAddProduct_Click" ValidationGroup="AddProduct" />
      </div>
      
      <!-- 商品一覧セクション -->
      <div class="section">
        <h3>商品一覧</h3>
        
        <div class="category-filter">
          <label>カテゴリで絞り込み:</label>
          <asp:DropDownList ID="ddlFilterCategory" runat="server" AutoPostBack="true" 
            OnSelectedIndexChanged="ddlFilterCategory_SelectedIndexChanged">
            <asp:ListItem Value="0" Text="すべて"></asp:ListItem>
          </asp:DropDownList>
        </div>
        
        <asp:GridView ID="ProductGridView" runat="server" 
          AutoGenerateColumns="False" 
          CssClass="menu-grid"
          DataKeyNames="ProductId"
          OnRowEditing="ProductGridView_RowEditing"
          OnRowCancelingEdit="ProductGridView_RowCancelingEdit"
          OnRowUpdating="ProductGridView_RowUpdating"
          OnRowDeleting="ProductGridView_RowDeleting"
          EmptyDataText="商品が登録されていません。">
          <Columns>
            <asp:BoundField DataField="ProductId" HeaderText="ID" ReadOnly="True" />
            <asp:TemplateField HeaderText="商品名">
              <ItemTemplate>
                <asp:Label ID="lblName" runat="server" Text='<%# Eval("Name") %>'></asp:Label>
              </ItemTemplate>
              <EditItemTemplate>
                <asp:TextBox ID="txtEditName" runat="server" Text='<%# Bind("Name") %>'></asp:TextBox>
              </EditItemTemplate>
            </asp:TemplateField>
            <asp:TemplateField HeaderText="カテゴリ">
              <ItemTemplate>
                <asp:Label ID="lblCategory" runat="server" Text='<%# Eval("CategoryName") %>'></asp:Label>
              </ItemTemplate>
              <EditItemTemplate>
                <asp:DropDownList ID="ddlEditCategory" runat="server" DataSourceID="SdsCategories" 
                  DataTextField="Name" DataValueField="CategoryId" SelectedValue='<%# Bind("CategoryId") %>'>
                </asp:DropDownList>
              </EditItemTemplate>
            </asp:TemplateField>
            <asp:TemplateField HeaderText="価格">
              <ItemTemplate>
                <asp:Label ID="lblPrice" runat="server" Text='<%# String.Format("{0:N0}円", Eval("Price")) %>'></asp:Label>
              </ItemTemplate>
              <EditItemTemplate>
                <asp:TextBox ID="txtEditPrice" runat="server" Text='<%# Bind("Price") %>' TextMode="Number"></asp:TextBox>
              </EditItemTemplate>
            </asp:TemplateField>
            <asp:TemplateField HeaderText="画像">
              <ItemTemplate>
                <asp:Label ID="lblImageUrl" runat="server" Text='<%# Eval("ImageUrl") %>'></asp:Label>
              </ItemTemplate>
              <EditItemTemplate>
                <asp:TextBox ID="txtEditImageUrl" runat="server" Text='<%# Bind("ImageUrl") %>'></asp:TextBox>
              </EditItemTemplate>
            </asp:TemplateField>
            <asp:TemplateField HeaderText="販売中">
              <ItemTemplate>
                <asp:Label ID="lblIsAvailable" runat="server" Text='<%# If(Convert.ToBoolean(Eval("IsAvailable")), "○", "×") %>'></asp:Label>
              </ItemTemplate>
              <EditItemTemplate>
                <asp:CheckBox ID="chkEditIsAvailable" runat="server" Checked='<%# Bind("IsAvailable") %>' />
              </EditItemTemplate>
            </asp:TemplateField>
            <asp:TemplateField HeaderText="操作">
              <ItemTemplate>
                <asp:Button ID="btnEdit" runat="server" Text="編集" CommandName="Edit" CssClass="btn btn-edit" CausesValidation="false" />
                <asp:Button ID="btnDelete" runat="server" Text="削除" CommandName="Delete" CssClass="btn btn-delete" 
                  OnClientClick="return confirm('この商品を削除しますか？');" CausesValidation="false" />
              </ItemTemplate>
              <EditItemTemplate>
                <asp:Button ID="btnUpdate" runat="server" Text="更新" CommandName="Update" CssClass="btn btn-update" CausesValidation="false" />
                <asp:Button ID="btnCancel" runat="server" Text="キャンセル" CommandName="Cancel" CssClass="btn btn-cancel" CausesValidation="false" />
              </EditItemTemplate>
            </asp:TemplateField>
          </Columns>
        </asp:GridView>
      </div>
      
      <!-- カテゴリ管理セクション -->
      <div class="section">
        <h3>カテゴリ管理</h3>
        
        <div class="form-group">
          <label for="txtCategoryName">新規カテゴリ名</label>
          <asp:TextBox ID="txtCategoryName" runat="server" MaxLength="50"></asp:TextBox>
          <asp:Button ID="btnAddCategory" runat="server" Text="カテゴリを追加" CssClass="btn btn-primary" 
            OnClick="btnAddCategory_Click" CausesValidation="false" />
        </div>
        
        <asp:GridView ID="CategoryGridView" runat="server" 
          AutoGenerateColumns="False" 
          CssClass="menu-grid"
          DataKeyNames="CategoryId"
          OnRowEditing="CategoryGridView_RowEditing"
          OnRowCancelingEdit="CategoryGridView_RowCancelingEdit"
          OnRowUpdating="CategoryGridView_RowUpdating"
          OnRowDeleting="CategoryGridView_RowDeleting"
          EmptyDataText="カテゴリが登録されていません。">
          <Columns>
            <asp:BoundField DataField="CategoryId" HeaderText="ID" ReadOnly="True" />
            <asp:TemplateField HeaderText="カテゴリ名">
              <ItemTemplate>
                <asp:Label ID="lblCategoryName" runat="server" Text='<%# Eval("Name") %>'></asp:Label>
              </ItemTemplate>
              <EditItemTemplate>
                <asp:TextBox ID="txtEditCategoryName" runat="server" Text='<%# Bind("Name") %>'></asp:TextBox>
              </EditItemTemplate>
            </asp:TemplateField>
            <asp:TemplateField HeaderText="表示順">
              <ItemTemplate>
                <asp:Label ID="lblDisplayOrder" runat="server" Text='<%# Eval("DisplayOrder") %>'></asp:Label>
              </ItemTemplate>
              <EditItemTemplate>
                <asp:TextBox ID="txtEditDisplayOrder" runat="server" Text='<%# Bind("DisplayOrder") %>' TextMode="Number"></asp:TextBox>
              </EditItemTemplate>
            </asp:TemplateField>
            <asp:TemplateField HeaderText="操作">
              <ItemTemplate>
                <asp:Button ID="btnCatEdit" runat="server" Text="編集" CommandName="Edit" CssClass="btn btn-edit" CausesValidation="false" />
                <asp:Button ID="btnCatDelete" runat="server" Text="削除" CommandName="Delete" CssClass="btn btn-delete" 
                  OnClientClick="return confirm('このカテゴリを削除しますか？（関連する商品がある場合は削除できません）');" CausesValidation="false" />
              </ItemTemplate>
              <EditItemTemplate>
                <asp:Button ID="btnCatUpdate" runat="server" Text="更新" CommandName="Update" CssClass="btn btn-update" CausesValidation="false" />
                <asp:Button ID="btnCatCancel" runat="server" Text="キャンセル" CommandName="Cancel" CssClass="btn btn-cancel" CausesValidation="false" />
              </EditItemTemplate>
            </asp:TemplateField>
          </Columns>
        </asp:GridView>
      </div>
      
      <!-- データソース -->
      <asp:SqlDataSource ID="SdsCategories" runat="server" 
        ConnectionString="<%$ ConnectionStrings:SqlServer %>" 
        SelectCommand="SELECT [CategoryId], [Name] FROM [Categories] ORDER BY [DisplayOrder], [CategoryId]">
      </asp:SqlDataSource>
      
    </div>
  </form>
</body>
</html>
