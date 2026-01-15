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
