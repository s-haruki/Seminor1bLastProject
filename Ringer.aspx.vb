Public Class Ringer
  Inherits System.Web.UI.Page

  Protected Sub Page_Load(ByVal sender As Object, ByVal e As System.EventArgs) Handles Me.Load
    If Not IsPostBack Then
      If Request.Cookies("seiriID") IsNot Nothing Then
        ' 既存の呼び出しがある場合、DBから待機番号を取得して表示
        Dim seiriUUID = Request.Cookies("seiriID").Value
        Using db = New ApplicationDbContext()
          Dim existingRing = db.Rings.Where(Function(r) r.SeiriUUID = seiriUUID AndAlso r.Status = 0).FirstOrDefault()
          If existingRing IsNot Nothing Then
            ' 待機中の呼び出しが存在する
            Dim waitingCount = db.Rings.Count(Function(r) r.Status = 0 AndAlso r.RingId <= existingRing.RingId)
            RingRadioButton.Checked = True
            RingRadioButton.Text = waitingCount.ToString() & "<span class=""small"">番</span>"
            CalloutLabel.Text = "お待ちください"
          Else
            ' Cookieはあるが、有効な呼び出しがない場合はCookieを削除
            Dim expiredCookie = New HttpCookie("seiriID")
            expiredCookie.Expires = DateTime.Now.AddDays(-1)
            Response.Cookies.Add(expiredCookie)
          End If
        End Using
      End If
    End If
  End Sub

  Protected Sub RingRadioButton_CheckedChanged(sender As Object, e As EventArgs) Handles RingRadioButton.CheckedChanged
    ' UUIDを生成
    Dim seiriUUID = Now.ToOADate().ToString() & "-" & New Random().Next(1000, 9999).ToString()

    ' データベースに呼び出しレコードを挿入
    Using db = New ApplicationDbContext()
      Dim newRing = New Ring() With {
        .SeiriUUID = seiriUUID,
        .RingTime = DateTime.Now,
        .Status = 0,
        .ShopId = 1
      }
      db.Rings.Add(newRing)
      db.SaveChanges()

      ' 待機番号を計算 (待機中の呼び出しの中での順番)
      Dim waitingCount = db.Rings.Count(Function(r) r.Status = 0 AndAlso r.RingId <= newRing.RingId)

      ' Cookieを設定
      Dim seiriCookie = New HttpCookie("seiriID", seiriUUID)
      seiriCookie.HttpOnly = True
      seiriCookie.Expires = Now.AddHours(1)
      Response.Cookies.Add(seiriCookie)

      ' UI更新
      RingRadioButton.Text = waitingCount.ToString() & "<span class=""small"">番</span>"
      CalloutLabel.Text = "お待ちください"
    End Using
  End Sub
End Class