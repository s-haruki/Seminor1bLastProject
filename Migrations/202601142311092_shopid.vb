Imports System.Data.Entity.Migrations

Namespace Migrations
  Partial Public Class shopid
    Inherits DbMigration

    Public Overrides Sub Up()
      AddColumn("dbo.AspNetUsers", "ShopID", Function(c) c.Int(nullable:=False))
    End Sub

    Public Overrides Sub Down()
      DropColumn("dbo.AspNetUsers", "ShopID")
    End Sub
  End Class
End Namespace
