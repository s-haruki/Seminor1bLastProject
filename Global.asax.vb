Imports System.Web.Routing

Public Class Global_asax
  Inherits HttpApplication

  Sub Application_Start(sender As Object, e As EventArgs)
    ' アプリケーションの起動時に呼び出されます
    RouteConfig.RegisterRoutes(RouteTable.Routes)
    Dim jQueryScriptResourceDefinition As New ScriptResourceDefinition
    With jQueryScriptResourceDefinition
      .Path = "~/scripts/jquery-3.7.0.min.js"
      .DebugPath = "~/scripts/jquery-3.7.0.js"
      .CdnPath = "http://ajax.aspnetcdn.com/ajax/jQuery/jquery-3.7.0.min.js"
      .CdnDebugPath = "http://ajax.aspnetcdn.com/ajax/jQuery/jquery-3.7.0.js"
    End With
    ScriptManager.ScriptResourceMapping.AddDefinition("jquery", jQueryScriptResourceDefinition)
  End Sub

End Class