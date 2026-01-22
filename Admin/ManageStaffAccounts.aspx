<%@ Page Language="vb" AutoEventWireup="false" CodeBehind="ManageStaffAccounts.aspx.vb" Inherits="Seminor1bLastProject.ManageStaffAccounts" %>
<%@ Import Namespace="Microsoft.AspNet.Identity.Owin" %>
<%@ Import Namespace="Microsoft.Owin" %>
<%@ Import Namespace="Owin" %>
<%@ Import Namespace="Seminor1bLastProject" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
  <meta charset="utf-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0" />
  <title>スタッフアカウント管理 - クリング</title>
  <style>
    body { font-family: Arial, sans-serif; margin: 20px; }
    h2 { color: #333; }
    .grid-container { margin-top: 20px; }
    .staff-grid { width: 100%; border-collapse: collapse; }
    .staff-grid th, .staff-grid td { border: 1px solid #ddd; padding: 10px; text-align: left; }
    .staff-grid th { background-color: #4CAF50; color: white; }
    .staff-grid tr:nth-child(even) { background-color: #f2f2f2; }
    .staff-grid tr:hover { background-color: #ddd; }
    .btn { padding: 5px 10px; margin: 2px; cursor: pointer; }
    .btn-edit { background-color: #2196F3; color: white; border: none; }
    .btn-delete { background-color: #f44336; color: white; border: none; }
    .btn-cancel { background-color: #808080; color: white; border: none; }
    .btn-update { background-color: #4CAF50; color: white; border: none; }
    .message { margin: 10px 0; padding: 10px; }
    .success { color: green; }
    .error { color: red; }
    .back-link { margin-bottom: 20px; display: block; }
  </style>
</head>
<body>
  <form id="form1" runat="server">
    <div>
      <a href="Dashboard" class="back-link">← ダッシュボードに戻る</a>
      <h2>スタッフアカウント管理</h2>
      
      <asp:Label ID="MessageLabel" runat="server" CssClass="message"></asp:Label>
      
      <div class="grid-container">
        <asp:GridView ID="StaffGridView" runat="server" 
          AutoGenerateColumns="False" 
          CssClass="staff-grid"
          DataKeyNames="Id"
          OnRowEditing="StaffGridView_RowEditing"
          OnRowCancelingEdit="StaffGridView_RowCancelingEdit"
          OnRowUpdating="StaffGridView_RowUpdating"
          OnRowDeleting="StaffGridView_RowDeleting"
          EmptyDataText="スタッフアカウントが登録されていません。">
          <Columns>
            <asp:BoundField DataField="Id" HeaderText="ID" ReadOnly="True" />
            <asp:TemplateField HeaderText="ユーザー名">
              <ItemTemplate>
                <asp:Label ID="lblUserName" runat="server" Text='<%# Eval("UserName") %>'></asp:Label>
              </ItemTemplate>
              <EditItemTemplate>
                <asp:TextBox ID="txtUserName" runat="server" Text='<%# Eval("UserName") %>'></asp:TextBox>
              </EditItemTemplate>
            </asp:TemplateField>
            <asp:BoundField DataField="ShopID" HeaderText="店舗ID" ReadOnly="True" />
            <asp:TemplateField HeaderText="操作">
              <ItemTemplate>
                <asp:Button ID="btnEdit" runat="server" Text="編集" CommandName="Edit" CssClass="btn btn-edit" />
                <asp:Button ID="btnDelete" runat="server" Text="削除" CommandName="Delete" CssClass="btn btn-delete" 
                  OnClientClick="return confirm('このスタッフアカウントを削除しますか？');" />
              </ItemTemplate>
              <EditItemTemplate>
                <asp:Button ID="btnUpdate" runat="server" Text="更新" CommandName="Update" CssClass="btn btn-update" />
                <asp:Button ID="btnCancel" runat="server" Text="キャンセル" CommandName="Cancel" CssClass="btn btn-cancel" />
              </EditItemTemplate>
            </asp:TemplateField>
          </Columns>
        </asp:GridView>
      </div>
    </div>
  </form>
</body>
</html>
