Imports Microsoft.AspNet.Identity
Imports Microsoft.AspNet.Identity.Owin
Imports Microsoft.AspNet.Identity.EntityFramework
Imports System.Linq

Public Class ManageStaffAccounts
  Inherits System.Web.UI.Page

  Protected Sub Page_Load(ByVal sender As Object, ByVal e As System.EventArgs) Handles Me.Load
    If Not IsPostBack Then
      BindStaffGrid()
    End If
  End Sub

  Private Sub BindStaffGrid()
    Dim dbContext = New ApplicationDbContext()
    Dim userManager = HttpContext.Current.GetOwinContext().GetUserManager(Of ApplicationUserManager)()
    Dim roleManager = HttpContext.Current.GetOwinContext().Get(Of ApplicationRoleManager)()

    ' Staffロールを持つユーザーを取得
    Dim staffRole = roleManager.FindByName("Staff")
    If staffRole Is Nothing Then
      ' "stuff" という名前でも確認（既存データ対応）
      staffRole = roleManager.FindByName("stuff")
    End If

    If staffRole IsNot Nothing Then
      Dim staffUserIds = staffRole.Users.Select(Function(u) u.UserId).ToList()
      Dim staffUsers = dbContext.Users.ToList().Where(Function(u) staffUserIds.Contains(u.Id)).ToList()
      StaffGridView.DataSource = staffUsers
      StaffGridView.DataBind()
    Else
      StaffGridView.DataSource = Nothing
      StaffGridView.DataBind()
    End If
  End Sub

  Protected Sub StaffGridView_RowEditing(sender As Object, e As GridViewEditEventArgs)
    StaffGridView.EditIndex = e.NewEditIndex
    BindStaffGrid()
  End Sub

  Protected Sub StaffGridView_RowCancelingEdit(sender As Object, e As GridViewCancelEditEventArgs)
    StaffGridView.EditIndex = -1
    BindStaffGrid()
  End Sub

  Protected Sub StaffGridView_RowUpdating(sender As Object, e As GridViewUpdateEventArgs)
    Try
      Dim userId As String = StaffGridView.DataKeys(e.RowIndex).Value.ToString()
      Dim row As GridViewRow = StaffGridView.Rows(e.RowIndex)
      Dim txtUserName As TextBox = DirectCast(row.FindControl("txtUserName"), TextBox)

      If txtUserName IsNot Nothing AndAlso Not String.IsNullOrWhiteSpace(txtUserName.Text) Then
        Dim userManager = HttpContext.Current.GetOwinContext().GetUserManager(Of ApplicationUserManager)()
        Dim user = userManager.FindById(userId)

        If user IsNot Nothing Then
          user.UserName = txtUserName.Text.Trim()
          Dim result = userManager.Update(user)

          If result.Succeeded Then
            MessageLabel.CssClass = "message success"
            MessageLabel.Text = "スタッフ情報を更新しました。"
          Else
            MessageLabel.CssClass = "message error"
            MessageLabel.Text = "更新に失敗しました: " & String.Join(", ", result.Errors)
          End If
        End If
      End If

      StaffGridView.EditIndex = -1
      BindStaffGrid()
    Catch ex As Exception
      MessageLabel.CssClass = "message error"
      MessageLabel.Text = "エラーが発生しました: " & ex.Message
    End Try
  End Sub

  Protected Sub StaffGridView_RowDeleting(sender As Object, e As GridViewDeleteEventArgs)
    Try
      Dim userId As String = StaffGridView.DataKeys(e.RowIndex).Value.ToString()
      Dim userManager = HttpContext.Current.GetOwinContext().GetUserManager(Of ApplicationUserManager)()
      Dim user = userManager.FindById(userId)

      If user IsNot Nothing Then
        Dim result = userManager.Delete(user)

        If result.Succeeded Then
          MessageLabel.CssClass = "message success"
          MessageLabel.Text = "スタッフアカウントを削除しました。"
        Else
          MessageLabel.CssClass = "message error"
          MessageLabel.Text = "削除に失敗しました: " & String.Join(", ", result.Errors)
        End If
      End If

      BindStaffGrid()
    Catch ex As Exception
      MessageLabel.CssClass = "message error"
      MessageLabel.Text = "エラーが発生しました: " & ex.Message
    End Try
  End Sub

End Class
