Public Class Ringer
  Inherits System.Web.UI.Page

  Protected Sub Page_Load(ByVal sender As Object, ByVal e As System.EventArgs) Handles Me.Load
    If Not IsPostBack Then
      If Request.Cookies("seiriID") IsNot Nothing Then
        RingRadioButton.Checked = True
        RingRadioButton.Text = "1<span class=""small"">番</span>"
        CalloutLabel.Text = "要件をお伝えください"
      End If
    End If
  End Sub

  Protected Sub RingRadioButton_CheckedChanged(sender As Object, e As EventArgs) Handles RingRadioButton.CheckedChanged
    Dim seiriUUID = Now.ToOADate().ToString() & "-" & New Random().Next(1000, 9999).ToString()
    Dim seiriCookie = New HttpCookie("seiriID", seiriUUID)
    seiriCookie.HttpOnly = True
    seiriCookie.Expires = Now.AddHours(1)
    Response.Cookies.Add(seiriCookie)
    RingRadioButton.Text = "1<span class=""small"">番</span>"
    CalloutLabel.Text = "要件をお伝えください"
  End Sub
End Class