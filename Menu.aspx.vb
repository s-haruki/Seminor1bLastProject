Imports System.Data.SqlClient

Public Class Menu
  Inherits System.Web.UI.Page

  ''' <summary>
  ''' カートアイテムを表すクラス
  ''' </summary>
  <Serializable>
  Public Class CartItem
    Public Property ProductId As Integer
    Public Property Name As String
    Public Property UnitPrice As Decimal
    Public Property ImageUrl As String
    Public Property Quantity As Integer
  End Class

  ''' <summary>
  ''' カートをセッションから取得
  ''' </summary>
  Private ReadOnly Property Cart As List(Of CartItem)
    Get
      If Session("Cart") Is Nothing Then
        Session("Cart") = New List(Of CartItem)()
      End If
      Return CType(Session("Cart"), List(Of CartItem))
    End Get
  End Property

  ''' <summary>
  ''' テーブル番号をCookieから取得
  ''' </summary>
  Private ReadOnly Property TableNumber As Integer
    Get
      Dim sheetIdSession = Session("sheetId")
      If sheetIdSession IsNot Nothing Then
        Return sheetIdSession
      End If
      Return 0
    End Get
  End Property


  Protected Sub Page_Load(ByVal sender As Object, ByVal e As System.EventArgs) Handles Me.Load
    If Not IsPostBack Then
      ' 初回ロード時にカテゴリ「すべて」を選択
      CategoryRadioButtonList.SelectedValue = "0"

      ' テーブル番号を表示
      If TableNumber > 0 Then
        LblTableNumber.Text = TableNumber.ToString("D2")
      Else
        LblTableNumber.Text = "--"
      End If

      ' カートを表示
      BindCart()
    End If
  End Sub

  ''' <summary>
  ''' カテゴリ選択変更時
  ''' </summary>
  Protected Sub CategoryRadioButtonList_SelectedIndexChanged(sender As Object, e As EventArgs)
    ' SqlDataSource がパラメータから自動的にフィルタするので追加処理不要
  End Sub

  ''' <summary>
  ''' メニューの「追加」ボタンクリック時
  ''' </summary>
  Protected Sub BtnAddToCart_Click(sender As Object, e As EventArgs)
    Dim btn = CType(sender, Button)
    Dim productId = Integer.Parse(btn.CommandArgument)

    ' 商品情報を取得してカートに追加
    AddToCart(productId)
    BindCart()
  End Sub

  ''' <summary>
  ''' カートの数量変更ボタンクリック時 (GridView用)
  ''' </summary>
  Protected Sub GvCart_RowCommand(sender As Object, e As GridViewCommandEventArgs)
    Dim productId = Integer.Parse(e.CommandArgument.ToString())

    Select Case e.CommandName
      Case "Increase"
        UpdateCartQuantity(productId, 1)
      Case "Decrease"
        UpdateCartQuantity(productId, -1)
    End Select

    BindCart()
  End Sub

  ''' <summary>
  ''' 注文確定ボタンクリック時
  ''' </summary>
  Protected Sub BtnOrderConfirm_Click(sender As Object, e As EventArgs)
    If Cart.Count = 0 Then
      Return
    End If

    ' 注文をデータベースに保存
    SaveOrder()

    ' カートをクリア
    Cart.Clear()
    BindCart()

    ' トースト表示用のスクリプトを登録
    ShowToast("注文を送信しました")
  End Sub

  ''' <summary>
  ''' 商品をカートに追加
  ''' </summary>
  Private Sub AddToCart(productId As Integer)
    ' 既にカートにある場合は数量を増やす
    Dim existing = Cart.FirstOrDefault(Function(c) c.ProductId = productId)
    If existing IsNot Nothing Then
      existing.Quantity += 1
      Return
    End If

    ' 商品情報をDBから取得
    Dim connStr = ConfigurationManager.ConnectionStrings("SqlServer").ConnectionString
    Using conn As New SqlConnection(connStr)
      conn.Open()
      Using cmd As New SqlCommand("SELECT ProductId, Name, Price, ImageUrl FROM Products WHERE ProductId = @ProductId", conn)
        cmd.Parameters.AddWithValue("@ProductId", productId)
        Using reader = cmd.ExecuteReader()
          If reader.Read() Then
            Cart.Add(New CartItem() With {
              .ProductId = reader.GetInt32(0),
              .Name = reader.GetString(1),
              .UnitPrice = reader.GetDecimal(2),
              .ImageUrl = If(reader.IsDBNull(3), "", reader.GetString(3)),
              .Quantity = 1
            })
          End If
        End Using
      End Using
    End Using
  End Sub

  ''' <summary>
  ''' カートの数量を更新
  ''' </summary>
  Private Sub UpdateCartQuantity(productId As Integer, delta As Integer)
    Dim item = Cart.FirstOrDefault(Function(c) c.ProductId = productId)
    If item Is Nothing Then Return

    item.Quantity += delta
    If item.Quantity <= 0 Then
      Cart.Remove(item)
    End If
  End Sub

  ''' <summary>
  ''' カートをUIにバインド
  ''' </summary>
  Private Sub BindCart()
    GvCart.DataSource = Cart
    GvCart.DataBind()

    ' 合計金額を計算
    Dim total As Decimal = Cart.Sum(Function(c) c.UnitPrice * c.Quantity)
    LblTotalPrice.Text = total.ToString("N0")

    ' 空カートの表示制御
    PnlCartEmpty.Visible = (Cart.Count = 0)
    GvCart.Visible = (Cart.Count > 0)

    ' 注文ボタンの有効/無効
    BtnOrderConfirm.Enabled = (Cart.Count > 0)
  End Sub

  ''' <summary>
  ''' 注文をデータベースに保存
  ''' </summary>
  Private Sub SaveOrder()
    Dim connStr = ConfigurationManager.ConnectionStrings("SqlServer").ConnectionString
    Using conn As New SqlConnection(connStr)
      conn.Open()
      Using trans = conn.BeginTransaction()
        Try
          ' 合計金額を計算
          Dim totalAmount As Decimal = Cart.Sum(Function(c) c.UnitPrice * c.Quantity)

          ' Ordersテーブルに挿入
          Dim orderId As Integer
          Using cmdOrder As New SqlCommand(
            "INSERT INTO Orders (TableNumber, TotalAmount, Status) OUTPUT INSERTED.OrderId VALUES (@TableNumber, @TotalAmount, 0)", conn, trans)
            cmdOrder.Parameters.AddWithValue("@TableNumber", If(TableNumber > 0, TableNumber, 0))
            cmdOrder.Parameters.AddWithValue("@TotalAmount", totalAmount)
            orderId = CInt(cmdOrder.ExecuteScalar())
          End Using

          ' OrderItemsテーブルに挿入
          For Each item In Cart
            Using cmdItem As New SqlCommand(
              "INSERT INTO OrderItems (OrderId, ProductId, Quantity, UnitPrice) VALUES (@OrderId, @ProductId, @Quantity, @UnitPrice)", conn, trans)
              cmdItem.Parameters.AddWithValue("@OrderId", orderId)
              cmdItem.Parameters.AddWithValue("@ProductId", item.ProductId)
              cmdItem.Parameters.AddWithValue("@Quantity", item.Quantity)
              cmdItem.Parameters.AddWithValue("@UnitPrice", item.UnitPrice)
              cmdItem.ExecuteNonQuery()
            End Using
          Next

          trans.Commit()
        Catch ex As Exception
          trans.Rollback()
          Throw
        End Try
      End Using
    End Using
  End Sub

  ''' <summary>
  ''' トーストメッセージを表示
  ''' </summary>
  Private Sub ShowToast(message As String)
    LblToastMessage.Text = message
    PnlToast.CssClass = "toast"

    ' 3秒後に非表示にするスクリプト
    Dim script = "setTimeout(function() { document.getElementById('" & PnlToast.ClientID & "').classList.add('hidden'); }, 3000);"
    ScriptManager.RegisterStartupScript(Me, Me.GetType(), "ShowToast", script, True)
  End Sub

End Class