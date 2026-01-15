<%@ Page Language="vb" AutoEventWireup="false" CodeBehind="OnBoarding.aspx.vb" Inherits="Seminor1bLastProject.OnBoarding" %>
<%--オンボーディング処理用のページ--%>
<%@ Import Namespace="System.Data.SqlClient" %>
<script runat="server">
  ' オンボーディング処理
  Protected Sub Page_Load(ByVal sender As Object, ByVal e As System.EventArgs) Handles Me.Load
    Dim sheetID = Request.QueryString("s")
    If sheetID Is Nothing Then
      Response.Write("不正なアクセスです。この画面を閉じてください。")
      Return
    End If
    Dim connStr = ConfigurationManager.ConnectionStrings("SqlServer")
    Dim sql = "SELECT Id, UniqueId FROM Sheet WHERE UniqueId = @UniqueId"

    Using cn As New SqlConnection(connStr.ConnectionString)
      Using cmd As New SqlCommand(sql, cn)
        cmd.Parameters.AddWithValue("@UniqueId", sheetID)

        cn.Open()
        Dim r = cmd.ExecuteReader()
        If r.Read() Then
          Session("sheetId") = r("Id")
          Response.Redirect("Menu.aspx")
        Else
          Response.Write("不正なアクセスです。この画面を閉じてください。")
        End If
      End Using
    End Using

  End Sub
</script>
