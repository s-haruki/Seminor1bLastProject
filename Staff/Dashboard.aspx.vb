Imports System.Data.SqlClient

Public Class StuffDashboard
  Inherits System.Web.UI.Page

  Protected Sub Page_Load(ByVal sender As Object, ByVal e As System.EventArgs) Handles Me.Load
    If Not IsPostBack Then
      BindOrdersGrid()
    End If
  End Sub

  ''' <summary>
  ''' 注文データをGridViewにバインドする
  ''' </summary>
  Private Sub BindOrdersGrid()
    Dim connectionString = ConfigurationManager.ConnectionStrings("SqlServer").ConnectionString

    Using connection = New SqlConnection(connectionString)
      connection.Open()

      Dim command = New SqlCommand("SELECT OrderId, TableNumber, OrderTime, TotalAmount, Status FROM dbo.Orders ORDER BY OrderId DESC", connection)

      Using reader = command.ExecuteReader()
        Dim dt = New DataTable()
        dt.Load(reader)
        gvOrders.DataSource = dt
        gvOrders.DataBind()
      End Using
    End Using
  End Sub

  ''' <summary>
  ''' 注文ステータス値を日本語テキストに変換
  ''' </summary>
  Protected Function GetStatusText(status As Object) As String
    Select Case Convert.ToInt32(status)
      Case 0 : Return "受注"
      Case 1 : Return "調理中"
      Case 2 : Return "提供済"
      Case 3 : Return "完了"
      Case Else : Return "不明"
    End Select
  End Function

  ''' <summary>
  ''' 呼び出しステータス値を日本語テキストに変換
  ''' </summary>
  Protected Function GetRingStatusText(status As Object) As String
    Select Case Convert.ToInt32(status)
      Case 0 : Return "待機中"
      Case 1 : Return "対応中"
      Case 2 : Return "完了"
      Case Else : Return "不明"
    End Select
  End Function

  ''' <summary>
  ''' 更新ボタンクリック時の処理
  ''' </summary>
  Protected Sub btnRefresh_Click(sender As Object, e As EventArgs)
    BindOrdersGrid()
    gvRings.DataBind()
  End Sub

  ''' <summary>
  ''' 呼び出しGridViewのコマンド処理
  ''' </summary>
  Protected Sub gvRings_RowCommand(sender As Object, e As GridViewCommandEventArgs)
    If e.CommandName = "CompleteRing" Then
      Dim ringId = Convert.ToInt32(e.CommandArgument)
      Dim connectionString = ConfigurationManager.ConnectionStrings("SqlServer").ConnectionString

      Using connection = New SqlConnection(connectionString)
        connection.Open()
        Dim command = New SqlCommand("UPDATE dbo.Rings SET Status = 2 WHERE RingId = @RingId", connection)
        command.Parameters.AddWithValue("@RingId", ringId)
        command.ExecuteNonQuery()
      End Using

      ' GridViewを再バインド
      gvRings.DataBind()
    End If
  End Sub

End Class