Imports System
Imports System.Data.Entity.Migrations
Imports Microsoft.VisualBasic

Namespace Migrations
    Public Partial Class ring
        Inherits DbMigration
    
        Public Overrides Sub Up()
            CreateTable(
                "dbo.Rings",
                Function(c) New With
                    {
                        .RingId = c.Int(nullable := False, identity := True),
                        .SeiriUUID = c.String(nullable := False, maxLength := 100),
                        .RingTime = c.DateTime(nullable := False),
                        .Status = c.Int(nullable := False),
                        .ShopId = c.Int(nullable := False)
                    }) _
                .PrimaryKey(Function(t) t.RingId)
            
        End Sub
        
        Public Overrides Sub Down()
            DropTable("dbo.Rings")
        End Sub
    End Class
End Namespace
