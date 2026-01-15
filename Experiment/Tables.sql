/*
 * 飲食店向け注文管理システム データベース初期化スクリプト (T-SQL)
 * 対象: SQL Server / Azure SQL Database
 */

-- 1. カテゴリテーブル
-- 商品を分類するためのマスターテーブル
CREATE TABLE [dbo].[Categories] (
    [CategoryId]   INT IDENTITY(1, 1) NOT NULL,
    [Name]         NVARCHAR(50)       NOT NULL, -- カテゴリ名 (お食事, 飲み物等)
    [DisplayOrder] INT DEFAULT 0      NOT NULL, -- 表示順序
    CONSTRAINT [PK_Categories] PRIMARY KEY CLUSTERED ([CategoryId] ASC)
);

-- 2. 商品テーブル
-- メニューの基本情報を保持する
CREATE TABLE [dbo].[Products] (
    [ProductId]   INT IDENTITY(1, 1) NOT NULL,
    [CategoryId]  INT                NOT NULL,
    [Name]        NVARCHAR(100)      NOT NULL, -- 商品名
    [Price]       DECIMAL(18, 0)     NOT NULL, -- 単価
    [ImageUrl]    NVARCHAR(MAX)      NULL,     -- 画像パスまたはEmoji
    [Description] NVARCHAR(500)      NULL,     -- 商品説明
    [IsAvailable] BIT DEFAULT 1      NOT NULL, -- 販売可能フラグ (品切れ管理)
    CONSTRAINT [PK_Products] PRIMARY KEY CLUSTERED ([ProductId] ASC),
    CONSTRAINT [FK_Products_Categories] FOREIGN KEY ([CategoryId]) REFERENCES [dbo].[Categories] ([CategoryId])
);

-- 3. 注文（親）テーブル
-- 1回の注文（会計単位ではなく送信単位）を管理
CREATE TABLE [dbo].[Orders] (
    [OrderId]      INT IDENTITY(1, 1) NOT NULL,
    [TableNumber]  INT                NOT NULL, -- テーブル番号
    [OrderTime]    DATETIMEOFFSET     DEFAULT SYSDATETIMEOFFSET() NOT NULL, -- 注文日時
    [TotalAmount]  DECIMAL(18, 0)     NOT NULL, -- 合計金額（計算済みを保持して保守性を高める）
    [Status]       INT DEFAULT 0      NOT NULL, -- 状態 (0:受注, 1:調理中, 2:提供済, 3:完了/会計済)
    CONSTRAINT [PK_Orders] PRIMARY KEY CLUSTERED ([OrderId] ASC)
);

-- 4. 注文明細（子）テーブル
-- 注文に含まれる個々の商品を管理
CREATE TABLE [dbo].[OrderItems] (
    [OrderItemId] INT IDENTITY(1, 1) NOT NULL,
    [OrderId]     INT                NOT NULL,
    [ProductId]   INT                NOT NULL,
    [Quantity]    INT                NOT NULL, -- 数量
    [UnitPrice]   DECIMAL(18, 0)     NOT NULL, -- 注文時の単価（価格変更に備えたスナップショット）
    CONSTRAINT [PK_OrderItems] PRIMARY KEY CLUSTERED ([OrderItemId] ASC),
    CONSTRAINT [FK_OrderItems_Orders] FOREIGN KEY ([OrderId]) REFERENCES [dbo].[Orders] ([OrderId]) ON DELETE CASCADE,
    CONSTRAINT [FK_OrderItems_Products] FOREIGN KEY ([ProductId]) REFERENCES [dbo].[Products] ([ProductId])
);

-- 初期データのインサート (デバッグ用)
SET IDENTITY_INSERT [dbo].[Categories] ON;
INSERT INTO [dbo].[Categories] (CategoryId, Name, DisplayOrder) VALUES (1, N'お食事', 1), (2, N'お飲み物', 2), (3, N'デザート', 3);
SET IDENTITY_INSERT [dbo].[Categories] OFF;

SET IDENTITY_INSERT [dbo].[Products] ON;
INSERT INTO [dbo].[Products] (ProductId, CategoryId, Name, Price, ImageUrl) VALUES 
(1, 1, N'熟成肉のハンバーグ', 1200, N'🍔'),
(2, 1, N'彩り野菜のサラダ', 850, N'🥗'),
(3, 2, N'ブレンドコーヒー', 450, N'☕'),
(4, 3, N'ガトーショコラ', 650, N'🍰');
SET IDENTITY_INSERT [dbo].[Products] OFF;

-- インデックスの作成 (検索パフォーマンス向上)
CREATE INDEX [IX_Products_CategoryId] ON [dbo].[Products] ([CategoryId]);
CREATE INDEX [IX_OrderItems_OrderId] ON [dbo].[OrderItems] ([OrderId]);