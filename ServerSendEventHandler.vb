Imports System.Data.SqlClient
Imports System.Threading

''' <summary>
'''  サーバー送信イベント (SSE) ハンドラー クラス
'''  メモ: ハンドラーを使用するには、Web の Web.config ファイルでこの 
'''  ハンドラーを設定し、IIS に登録する必要があります。詳細については、
'''  次のリンクをご覧ください: https://go.microsoft.com/?linkid=8101007
''' </summary>

Public Class ServerSendEventHandler
  Implements IHttpHandler

#Region "IHttpHandler Members"

  ''' <summary>
  ''' 接続文字列
  ''' </summary>
  Private connectionString As String

  ''' <summary>
  ''' HTTP接続コンテキストの保持
  ''' </summary>
  Private currentContext As HttpContext

  ''' <summary>
  ''' ハンドラーの実行状態 (ループ制御用)
  ''' </summary>
  Private isRunning As Boolean = True

  Sub New()
    ' Web.config から接続文字列を取得
    Me.connectionString = System.Configuration.ConfigurationManager.ConnectionStrings("SqlServer").ConnectionString
    ' SQL Server の通知を有効にする
    Try
      SqlDependency.Start(ConfigurationManager.ConnectionStrings("SqlServer").ConnectionString)
    Catch ex As Exception
      ' 二重にStartするのを防止
    End Try
  End Sub

  Public ReadOnly Property IsReusable() As Boolean Implements IHttpHandler.IsReusable
    Get
      ' マネージド ハンドラーが別の要求に再利用できない場合は、false を返します。
      ' 要求ごとに保存された状態情報がある場合、通常、これは false になります。
      Return False
    End Get
  End Property

  Public Sub ProcessRequest(ByVal context As HttpContext) Implements IHttpHandler.ProcessRequest

    ' Web.config から接続文字列を取得
    Me.connectionString = System.Configuration.ConfigurationManager.ConnectionStrings("SqlServer").ConnectionString
    Me.currentContext = context

    context.Response.ContentType = "text/event-stream"
    context.Response.CacheControl = "no-cache"
    context.Response.AddHeader("Connection", "keep-alive")
    context.Response.BufferOutput = False

    ' 初回接続メッセージを送信
    context.Response.Write("event: OnConnect" & vbLf & "data: 接続しました" & vbLf & vbLf)
    context.Response.Flush()

    ' SqlDependencyを設定してデータベースの変更を監視
    RegisterForOrderNotifications()
    RegisterForNotifications()

    ' 接続を維持するループ
    While isRunning AndAlso context.Response.IsClientConnected
      Thread.Sleep(1000)
    End While

  End Sub

  Private Sub RegisterForNotifications()
    Using connection = New SqlConnection(connectionString)
      connection.Open()

      ' SqlDependency用のクエリ
      Dim command = New SqlCommand("SELECT Id, UserName, Message, Timestamp FROM dbo.Chat", connection)

      ' 新しいSqlDependencyを作成
      Dim dependency = New SqlDependency(command)

      ' 変更通知のイベントハンドラーを登録
      AddHandler dependency.OnChange, AddressOf OnChangeHandler

      ' クエリを実行して依存関係を確立
      command.ExecuteReader().Read()
      Debug.WriteLine("チャット監視開始")
    End Using
  End Sub

  Private Sub OnChangeHandler(sender As SqlDependency, e As SqlNotificationEventArgs)
    Dim changeHandler As OnChangeEventHandler = AddressOf OnChangeHandler
    ' 通知の種類を確認
    If e.Type = SqlNotificationType.Change Then
      Try
        If currentContext IsNot Nothing AndAlso currentContext.Response.IsClientConnected Then
          ' 最新のチャットメッセージを取得
          Using connection = New SqlConnection(connectionString)
            connection.Open()
            Dim command = New SqlCommand("SELECT TOP(1) Id, UserName, Message, Timestamp FROM dbo.Chat ORDER BY Id DESC", connection)
            Using reader = command.ExecuteReader()
              If reader.Read() Then
                ' クライアントにメッセージを送信
                currentContext.Response.Write("event: OnMessage" & vbLf)
                Dim timestamp = reader("Timestamp").ToString()
                Dim userName = reader("UserName").ToString()
                Dim message = reader("Message").ToString().Replace(vbLf, vbLf & "data: ")
                currentContext.Response.Write("data: [" & timestamp & "] " & userName & ": " & message & vbLf & vbLf)
                currentContext.Response.Flush()
              End If
            End Using
          End Using

          RemoveHandler sender.OnChange, changeHandler

          ' 再度通知を登録（SqlDependencyは一度だけ発火するため）
          RegisterForNotifications()
        End If
      Catch ex As Exception
        ' クライアントが切断された場合など
        isRunning = False
      End Try
    End If
  End Sub

  ''' <summary>
  ''' Ordersテーブルの変更を監視するSqlDependencyを登録
  ''' </summary>
  Private Sub RegisterForOrderNotifications()
    Using connection = New SqlConnection(connectionString)
      connection.Open()

      ' SqlDependency用のクエリ (Ordersテーブル監視)
      Dim command = New SqlCommand("SELECT OrderItemId FROM dbo.OrderItems", connection)

      ' 新しいSqlDependencyを作成
      Dim dependency = New SqlDependency(command)

      ' 変更通知のイベントハンドラーを登録
      AddHandler dependency.OnChange, AddressOf OnOrderChangeHandler

      ' クエリを実行して依存関係を確立
      command.ExecuteReader().Read()
    End Using
  End Sub

  ''' <summary>
  ''' Ordersテーブル変更時のイベントハンドラー
  ''' </summary>
  Private Sub OnOrderChangeHandler(sender As SqlDependency, e As SqlNotificationEventArgs)
    Dim changeHandler As OnChangeEventHandler = AddressOf Me.OnOrderChangeHandler
    ' 通知の種類を確認
    If e.Type = SqlNotificationType.Change Then
      Try
        If currentContext IsNot Nothing AndAlso currentContext.Response.IsClientConnected Then
          ' 最新の注文情報を取得
          Using connection = New SqlConnection(connectionString)
            connection.Open()
            Dim command = New SqlCommand("SELECT TOP(1) OrderId, TableNumber, OrderTime, TotalAmount, Status FROM dbo.Orders ORDER BY OrderId DESC", connection)
            Using reader = command.ExecuteReader()
              If reader.Read() Then
                ' クライアントに注文情報を送信
                currentContext.Response.Write("event: OnOrder" & vbLf)
                Dim orderId = reader("OrderId").ToString()
                Dim tableNumber = reader("TableNumber").ToString()
                Dim orderTime = CType(reader("OrderTime"), DateTimeOffset).ToString("yyyy/MM/dd HH:mm:ss")
                Dim totalAmount = reader("TotalAmount").ToString()
                Dim status = reader("Status").ToString()
                currentContext.Response.Write("data: {""orderId"":" & orderId & ",""tableNumber"":" & tableNumber & ",""orderTime"":""" & orderTime & """,""totalAmount"":" & totalAmount & ",""status"":" & status & "}" & vbLf & vbLf)
                currentContext.Response.Flush()
              End If
            End Using
          End Using

          RemoveHandler sender.OnChange, changeHandler

          ' 再度通知を登録（SqlDependencyは一度だけ発火するため）
          RegisterForOrderNotifications()
        End If
      Catch ex As Exception
        ' クライアントが切断された場合など
        isRunning = False
      End Try
    Else
      ' その他の通知タイプの場合も再登録
      currentContext.Response.Write("event: OnOrderError" & vbLf)
      currentContext.Response.Write("data: 注文情報の監視中にエラーが発生しました。" & vbLf & vbLf)
      currentContext.Response.Flush()

      RemoveHandler sender.OnChange, changeHandler
      RegisterForOrderNotifications()
    End If
  End Sub

  Sub Dispose()
    isRunning = False
  End Sub

#End Region

End Class
