Public Class OrderDetail
  Inherits System.Web.UI.Page

  Protected Sub Page_Load(ByVal sender As Object, ByVal e As System.EventArgs) Handles Me.Load

  End Sub

  ''' <summary>
  ''' ステータス値を日本語テキストに変換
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

End Class
