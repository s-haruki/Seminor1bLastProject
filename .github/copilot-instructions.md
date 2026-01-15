# Copilot Instructions - お店メニュー注文システム

## プロジェクト概要

ASP.NET Web Forms (.NET Framework 4.8.1) + VB.NET で構築された、店舗向けメニュー注文システム。ASP.NET Identity による認証・認可、Entity Framework 6 によるデータアクセスを採用。

## アーキテクチャ

### ディレクトリ構成
```
/                    - 顧客向けページ (Menu.aspx, Ringer.aspx, Default.aspx)
/Admin/              - 管理者専用ページ (Dashboard, ShopConfig, CreateStuffAccount)
/Stuff/              - スタッフ専用ページ (Dashboard)
/App_Start/          - 起動設定 (IdentityConfig.vb, Startup.Auth.vb, RouteConfig.vb)
/Models/             - データモデル (IdentityModels.vb)
/Migrations/         - EF マイグレーション
```

### ロールベース認可
- **Admin**: `/Admin/` 配下へのアクセス権限
- **Staff**: `/Staff/` 配下へのアクセス権限 (Admin も可)
- 各フォルダの `Web.config` で `<authorization>` を設定

### 認証設定
- OWIN Cookie 認証 (`Startup.Auth.vb`)
- ログインページ: `/Login`
- パスワード要件: 6文字以上、小文字必須

## 重要なパターン

### ページ作成
```vb
' Code-behind は System.Web.UI.Page を継承
Public Class MyPage
  Inherits System.Web.UI.Page
  
  Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs) Handles Me.Load
    ' 初回ロード判定
    If Not IsPostBack Then
      ' 初期化処理
    End If
  End Sub
End Class
```

### データベース接続
- 接続文字列名: `SqlServer` (Web.config)
- DbContext: `ApplicationDbContext` (IdentityModels.vb)
- ユーザーモデル: `ApplicationUser` (ShopID プロパティを持つ)

### リアルタイム通信 (SSE)
`ServerSendEventHandler.vb` で Server-Sent Events を実装。SqlDependency でDBの変更を監視。
- ハンドラーURL: `/chat.sse`

## 開発ワークフロー

### マイグレーション
```powershell
# パッケージマネージャーコンソールで実行
Add-Migration <MigrationName>
Update-Database
```

### 新しい保護ページの追加
1. 該当フォルダに `.aspx` / `.aspx.vb` / `.aspx.designer.vb` を作成
2. フォルダの `Web.config` で認可ルールを確認

## コーディング規約

- 言語: VB.NET
- ASP.NET Identity の Manager クラスは `HttpContext.GetOwinContext()` から取得
- Cookie 操作時は `HttpOnly = True` を設定
- ロール名は `"Admin"`, `"Staff"`