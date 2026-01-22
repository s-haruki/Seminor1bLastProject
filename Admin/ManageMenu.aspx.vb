Imports System.Data.SqlClient

Public Class ManageMenu
    Inherits System.Web.UI.Page

    Protected Sub Page_Load(ByVal sender As Object, ByVal e As System.EventArgs) Handles Me.Load
        If Not IsPostBack Then
            BindCategories()
            BindProducts()
            BindCategoryFilter()
        End If
    End Sub

#Region "商品管理"

    ''' <summary>
    ''' 商品一覧をバインド
    ''' </summary>
    Private Sub BindProducts()
        Dim filterCategoryId As Integer = 0
        If ddlFilterCategory.SelectedValue IsNot Nothing AndAlso ddlFilterCategory.SelectedValue <> "" Then
            Integer.TryParse(ddlFilterCategory.SelectedValue, filterCategoryId)
        End If

        Dim connStr = ConfigurationManager.ConnectionStrings("SqlServer").ConnectionString
        Using conn As New SqlConnection(connStr)
            conn.Open()
            Dim query As String
            If filterCategoryId = 0 Then
                query = "SELECT p.ProductId, p.Name, p.CategoryId, c.Name AS CategoryName, p.Price, p.ImageUrl, p.Description, p.IsAvailable " &
                        "FROM Products p LEFT JOIN Categories c ON p.CategoryId = c.CategoryId " &
                        "ORDER BY c.DisplayOrder, p.ProductId"
            Else
                query = "SELECT p.ProductId, p.Name, p.CategoryId, c.Name AS CategoryName, p.Price, p.ImageUrl, p.Description, p.IsAvailable " &
                        "FROM Products p LEFT JOIN Categories c ON p.CategoryId = c.CategoryId " &
                        "WHERE p.CategoryId = @CategoryId " &
                        "ORDER BY c.DisplayOrder, p.ProductId"
            End If

            Using cmd As New SqlCommand(query, conn)
                If filterCategoryId > 0 Then
                    cmd.Parameters.AddWithValue("@CategoryId", filterCategoryId)
                End If
                Using adapter As New SqlDataAdapter(cmd)
                    Dim dt As New DataTable()
                    adapter.Fill(dt)
                    ProductGridView.DataSource = dt
                    ProductGridView.DataBind()
                End Using
            End Using
        End Using
    End Sub

    ''' <summary>
    ''' フィルター用カテゴリドロップダウンをバインド
    ''' </summary>
    Private Sub BindCategoryFilter()
        Dim connStr = ConfigurationManager.ConnectionStrings("SqlServer").ConnectionString
        Using conn As New SqlConnection(connStr)
            conn.Open()
            Using cmd As New SqlCommand("SELECT CategoryId, Name FROM Categories ORDER BY DisplayOrder, CategoryId", conn)
                Using reader = cmd.ExecuteReader()
                    ddlFilterCategory.Items.Clear()
                    ddlFilterCategory.Items.Add(New ListItem("すべて", "0"))
                    While reader.Read()
                        ddlFilterCategory.Items.Add(New ListItem(reader("Name").ToString(), reader("CategoryId").ToString()))
                    End While
                End Using
            End Using
        End Using
    End Sub

    ''' <summary>
    ''' 商品追加ボタンクリック
    ''' </summary>
    Protected Sub btnAddProduct_Click(sender As Object, e As EventArgs)
        If String.IsNullOrWhiteSpace(txtProductName.Text) OrElse String.IsNullOrWhiteSpace(ddlCategory.SelectedValue) Then
            ShowMessage("商品名とカテゴリは必須です。", False)
            Return
        End If

        Dim price As Decimal
        If Not Decimal.TryParse(txtPrice.Text, price) Then
            ShowMessage("価格を正しく入力してください。", False)
            Return
        End If

        Dim connStr = ConfigurationManager.ConnectionStrings("SqlServer").ConnectionString
        Using conn As New SqlConnection(connStr)
            conn.Open()
            Using cmd As New SqlCommand(
                "INSERT INTO Products (Name, CategoryId, Price, ImageUrl, Description, IsAvailable) " &
                "VALUES (@Name, @CategoryId, @Price, @ImageUrl, @Description, @IsAvailable)", conn)
                cmd.Parameters.AddWithValue("@Name", txtProductName.Text.Trim())
                cmd.Parameters.AddWithValue("@CategoryId", Integer.Parse(ddlCategory.SelectedValue))
                cmd.Parameters.AddWithValue("@Price", price)
                cmd.Parameters.AddWithValue("@ImageUrl", If(String.IsNullOrWhiteSpace(txtImageUrl.Text), DBNull.Value, txtImageUrl.Text.Trim()))
                cmd.Parameters.AddWithValue("@Description", If(String.IsNullOrWhiteSpace(txtDescription.Text), DBNull.Value, txtDescription.Text.Trim()))
                cmd.Parameters.AddWithValue("@IsAvailable", chkIsAvailable.Checked)
                cmd.ExecuteNonQuery()
            End Using
        End Using

        ' フォームをクリア
        txtProductName.Text = ""
        ddlCategory.SelectedIndex = 0
        txtPrice.Text = ""
        txtImageUrl.Text = ""
        txtDescription.Text = ""
        chkIsAvailable.Checked = True

        ShowMessage("商品を追加しました。", True)
        BindProducts()
    End Sub

    ''' <summary>
    ''' 商品編集モード開始
    ''' </summary>
    Protected Sub ProductGridView_RowEditing(sender As Object, e As GridViewEditEventArgs)
        ProductGridView.EditIndex = e.NewEditIndex
        BindProducts()
    End Sub

    ''' <summary>
    ''' 商品編集キャンセル
    ''' </summary>
    Protected Sub ProductGridView_RowCancelingEdit(sender As Object, e As GridViewCancelEditEventArgs)
        ProductGridView.EditIndex = -1
        BindProducts()
    End Sub

    ''' <summary>
    ''' 商品更新
    ''' </summary>
    Protected Sub ProductGridView_RowUpdating(sender As Object, e As GridViewUpdateEventArgs)
        Dim productId = CInt(ProductGridView.DataKeys(e.RowIndex).Value)
        Dim row = ProductGridView.Rows(e.RowIndex)

        Dim txtName = CType(row.FindControl("txtEditName"), TextBox)
        Dim ddlCat = CType(row.FindControl("ddlEditCategory"), DropDownList)
        Dim txtPrc = CType(row.FindControl("txtEditPrice"), TextBox)
        Dim txtImg = CType(row.FindControl("txtEditImageUrl"), TextBox)
        Dim chkAvail = CType(row.FindControl("chkEditIsAvailable"), CheckBox)

        Dim price As Decimal
        If Not Decimal.TryParse(txtPrc.Text, price) Then
            ShowMessage("価格を正しく入力してください。", False)
            Return
        End If

        Dim connStr = ConfigurationManager.ConnectionStrings("SqlServer").ConnectionString
        Using conn As New SqlConnection(connStr)
            conn.Open()
            Using cmd As New SqlCommand(
                "UPDATE Products SET Name = @Name, CategoryId = @CategoryId, Price = @Price, ImageUrl = @ImageUrl, IsAvailable = @IsAvailable " &
                "WHERE ProductId = @ProductId", conn)
                cmd.Parameters.AddWithValue("@ProductId", productId)
                cmd.Parameters.AddWithValue("@Name", txtName.Text.Trim())
                cmd.Parameters.AddWithValue("@CategoryId", Integer.Parse(ddlCat.SelectedValue))
                cmd.Parameters.AddWithValue("@Price", price)
                cmd.Parameters.AddWithValue("@ImageUrl", If(String.IsNullOrWhiteSpace(txtImg.Text), DBNull.Value, txtImg.Text.Trim()))
                cmd.Parameters.AddWithValue("@IsAvailable", chkAvail.Checked)
                cmd.ExecuteNonQuery()
            End Using
        End Using

        ProductGridView.EditIndex = -1
        ShowMessage("商品を更新しました。", True)
        BindProducts()
    End Sub

    ''' <summary>
    ''' 商品削除
    ''' </summary>
    Protected Sub ProductGridView_RowDeleting(sender As Object, e As GridViewDeleteEventArgs)
        Dim productId = CInt(ProductGridView.DataKeys(e.RowIndex).Value)

        Dim connStr = ConfigurationManager.ConnectionStrings("SqlServer").ConnectionString
        Using conn As New SqlConnection(connStr)
            conn.Open()
            Using cmd As New SqlCommand("DELETE FROM Products WHERE ProductId = @ProductId", conn)
                cmd.Parameters.AddWithValue("@ProductId", productId)
                cmd.ExecuteNonQuery()
            End Using
        End Using

        ShowMessage("商品を削除しました。", True)
        BindProducts()
    End Sub

    ''' <summary>
    ''' カテゴリフィルター変更
    ''' </summary>
    Protected Sub ddlFilterCategory_SelectedIndexChanged(sender As Object, e As EventArgs)
        ProductGridView.EditIndex = -1
        BindProducts()
    End Sub

#End Region

#Region "カテゴリ管理"

    ''' <summary>
    ''' カテゴリ一覧をバインド
    ''' </summary>
    Private Sub BindCategories()
        Dim connStr = ConfigurationManager.ConnectionStrings("SqlServer").ConnectionString
        Using conn As New SqlConnection(connStr)
            conn.Open()
            Using cmd As New SqlCommand("SELECT CategoryId, Name, DisplayOrder FROM Categories ORDER BY DisplayOrder, CategoryId", conn)
                Using adapter As New SqlDataAdapter(cmd)
                    Dim dt As New DataTable()
                    adapter.Fill(dt)
                    CategoryGridView.DataSource = dt
                    CategoryGridView.DataBind()
                End Using
            End Using
        End Using
    End Sub

    ''' <summary>
    ''' カテゴリ追加ボタンクリック
    ''' </summary>
    Protected Sub btnAddCategory_Click(sender As Object, e As EventArgs)
        If String.IsNullOrWhiteSpace(txtCategoryName.Text) Then
            ShowMessage("カテゴリ名を入力してください。", False)
            Return
        End If

        Dim connStr = ConfigurationManager.ConnectionStrings("SqlServer").ConnectionString
        Using conn As New SqlConnection(connStr)
            conn.Open()
            ' 最大のDisplayOrderを取得して+1
            Dim maxOrder As Integer = 0
            Using cmdMax As New SqlCommand("SELECT ISNULL(MAX(DisplayOrder), 0) FROM Categories", conn)
                maxOrder = CInt(cmdMax.ExecuteScalar())
            End Using

            Using cmd As New SqlCommand("INSERT INTO Categories (Name, DisplayOrder) VALUES (@Name, @DisplayOrder)", conn)
                cmd.Parameters.AddWithValue("@Name", txtCategoryName.Text.Trim())
                cmd.Parameters.AddWithValue("@DisplayOrder", maxOrder + 1)
                cmd.ExecuteNonQuery()
            End Using
        End Using

        txtCategoryName.Text = ""
        ShowMessage("カテゴリを追加しました。", True)
        BindCategories()
        BindCategoryFilter()
        ' カテゴリドロップダウンを再バインド
        ddlCategory.DataBind()
    End Sub

    ''' <summary>
    ''' カテゴリ編集モード開始
    ''' </summary>
    Protected Sub CategoryGridView_RowEditing(sender As Object, e As GridViewEditEventArgs)
        CategoryGridView.EditIndex = e.NewEditIndex
        BindCategories()
    End Sub

    ''' <summary>
    ''' カテゴリ編集キャンセル
    ''' </summary>
    Protected Sub CategoryGridView_RowCancelingEdit(sender As Object, e As GridViewCancelEditEventArgs)
        CategoryGridView.EditIndex = -1
        BindCategories()
    End Sub

    ''' <summary>
    ''' カテゴリ更新
    ''' </summary>
    Protected Sub CategoryGridView_RowUpdating(sender As Object, e As GridViewUpdateEventArgs)
        Dim categoryId = CInt(CategoryGridView.DataKeys(e.RowIndex).Value)
        Dim row = CategoryGridView.Rows(e.RowIndex)

        Dim txtName = CType(row.FindControl("txtEditCategoryName"), TextBox)
        Dim txtOrder = CType(row.FindControl("txtEditDisplayOrder"), TextBox)

        Dim displayOrder As Integer = 0
        Integer.TryParse(txtOrder.Text, displayOrder)

        Dim connStr = ConfigurationManager.ConnectionStrings("SqlServer").ConnectionString
        Using conn As New SqlConnection(connStr)
            conn.Open()
            Using cmd As New SqlCommand("UPDATE Categories SET Name = @Name, DisplayOrder = @DisplayOrder WHERE CategoryId = @CategoryId", conn)
                cmd.Parameters.AddWithValue("@CategoryId", categoryId)
                cmd.Parameters.AddWithValue("@Name", txtName.Text.Trim())
                cmd.Parameters.AddWithValue("@DisplayOrder", displayOrder)
                cmd.ExecuteNonQuery()
            End Using
        End Using

        CategoryGridView.EditIndex = -1
        ShowMessage("カテゴリを更新しました。", True)
        BindCategories()
        BindCategoryFilter()
        ddlCategory.DataBind()
    End Sub

    ''' <summary>
    ''' カテゴリ削除
    ''' </summary>
    Protected Sub CategoryGridView_RowDeleting(sender As Object, e As GridViewDeleteEventArgs)
        Dim categoryId = CInt(CategoryGridView.DataKeys(e.RowIndex).Value)

        ' 関連する商品があるかチェック
        Dim connStr = ConfigurationManager.ConnectionStrings("SqlServer").ConnectionString
        Using conn As New SqlConnection(connStr)
            conn.Open()
            Using cmdCheck As New SqlCommand("SELECT COUNT(*) FROM Products WHERE CategoryId = @CategoryId", conn)
                cmdCheck.Parameters.AddWithValue("@CategoryId", categoryId)
                Dim count = CInt(cmdCheck.ExecuteScalar())
                If count > 0 Then
                    ShowMessage("このカテゴリには商品が登録されているため削除できません。先に商品を削除するか、別のカテゴリに移動してください。", False)
                    Return
                End If
            End Using

            Using cmd As New SqlCommand("DELETE FROM Categories WHERE CategoryId = @CategoryId", conn)
                cmd.Parameters.AddWithValue("@CategoryId", categoryId)
                cmd.ExecuteNonQuery()
            End Using
        End Using

        ShowMessage("カテゴリを削除しました。", True)
        BindCategories()
        BindCategoryFilter()
        ddlCategory.DataBind()
    End Sub

#End Region

#Region "ヘルパー"

    ''' <summary>
    ''' メッセージを表示
    ''' </summary>
    Private Sub ShowMessage(message As String, isSuccess As Boolean)
        MessageLabel.Text = message
        MessageLabel.CssClass = "message " & If(isSuccess, "success", "error")
        MessageLabel.Visible = True
    End Sub

#End Region

End Class
