'------------------------------------------------------------------------------
' <自動生成>
'     このコードはツールによって生成されました。
'
'     このファイルへの変更は、正しくない動作の原因になる可能性があり、
'     コードが再生成されるときに損失したりします。 
' </自動生成>
'------------------------------------------------------------------------------

Option Strict On
Option Explicit On


Partial Public Class ManageMenu

  '''<summary>
  '''form1 コントロール。
  '''</summary>
  '''<remarks>
  '''自動生成されたフィールド。
  '''変更するには、フィールドの宣言をデザイナー ファイルから分離コード ファイルに移動します。
  '''</remarks>
  Protected WithEvents form1 As Global.System.Web.UI.HtmlControls.HtmlForm

  '''<summary>
  '''MessageLabel コントロール。
  '''</summary>
  '''<remarks>
  '''自動生成されたフィールド。
  '''変更するには、フィールドの宣言をデザイナー ファイルから分離コード ファイルに移動します。
  '''</remarks>
  Protected WithEvents MessageLabel As Global.System.Web.UI.WebControls.Label

  '''<summary>
  '''txtProductName コントロール。
  '''</summary>
  '''<remarks>
  '''自動生成されたフィールド。
  '''変更するには、フィールドの宣言をデザイナー ファイルから分離コード ファイルに移動します。
  '''</remarks>
  Protected WithEvents txtProductName As Global.System.Web.UI.WebControls.TextBox

  '''<summary>
  '''rfvProductName コントロール。
  '''</summary>
  '''<remarks>
  '''自動生成されたフィールド。
  '''変更するには、フィールドの宣言をデザイナー ファイルから分離コード ファイルに移動します。
  '''</remarks>
  Protected WithEvents rfvProductName As Global.System.Web.UI.WebControls.RequiredFieldValidator

  '''<summary>
  '''ddlCategory コントロール。
  '''</summary>
  '''<remarks>
  '''自動生成されたフィールド。
  '''変更するには、フィールドの宣言をデザイナー ファイルから分離コード ファイルに移動します。
  '''</remarks>
  Protected WithEvents ddlCategory As Global.System.Web.UI.WebControls.DropDownList

  '''<summary>
  '''rfvCategory コントロール。
  '''</summary>
  '''<remarks>
  '''自動生成されたフィールド。
  '''変更するには、フィールドの宣言をデザイナー ファイルから分離コード ファイルに移動します。
  '''</remarks>
  Protected WithEvents rfvCategory As Global.System.Web.UI.WebControls.RequiredFieldValidator

  '''<summary>
  '''txtPrice コントロール。
  '''</summary>
  '''<remarks>
  '''自動生成されたフィールド。
  '''変更するには、フィールドの宣言をデザイナー ファイルから分離コード ファイルに移動します。
  '''</remarks>
  Protected WithEvents txtPrice As Global.System.Web.UI.WebControls.TextBox

  '''<summary>
  '''rfvPrice コントロール。
  '''</summary>
  '''<remarks>
  '''自動生成されたフィールド。
  '''変更するには、フィールドの宣言をデザイナー ファイルから分離コード ファイルに移動します。
  '''</remarks>
  Protected WithEvents rfvPrice As Global.System.Web.UI.WebControls.RequiredFieldValidator

  '''<summary>
  '''rvPrice コントロール。
  '''</summary>
  '''<remarks>
  '''自動生成されたフィールド。
  '''変更するには、フィールドの宣言をデザイナー ファイルから分離コード ファイルに移動します。
  '''</remarks>
  Protected WithEvents rvPrice As Global.System.Web.UI.WebControls.RangeValidator

  '''<summary>
  '''txtImageUrl コントロール。
  '''</summary>
  '''<remarks>
  '''自動生成されたフィールド。
  '''変更するには、フィールドの宣言をデザイナー ファイルから分離コード ファイルに移動します。
  '''</remarks>
  Protected WithEvents txtImageUrl As Global.System.Web.UI.WebControls.TextBox

  '''<summary>
  '''txtDescription コントロール。
  '''</summary>
  '''<remarks>
  '''自動生成されたフィールド。
  '''変更するには、フィールドの宣言をデザイナー ファイルから分離コード ファイルに移動します。
  '''</remarks>
  Protected WithEvents txtDescription As Global.System.Web.UI.WebControls.TextBox

  '''<summary>
  '''chkIsAvailable コントロール。
  '''</summary>
  '''<remarks>
  '''自動生成されたフィールド。
  '''変更するには、フィールドの宣言をデザイナー ファイルから分離コード ファイルに移動します。
  '''</remarks>
  Protected WithEvents chkIsAvailable As Global.System.Web.UI.WebControls.CheckBox

  '''<summary>
  '''btnAddProduct コントロール。
  '''</summary>
  '''<remarks>
  '''自動生成されたフィールド。
  '''変更するには、フィールドの宣言をデザイナー ファイルから分離コード ファイルに移動します。
  '''</remarks>
  Protected WithEvents btnAddProduct As Global.System.Web.UI.WebControls.Button

  '''<summary>
  '''ddlFilterCategory コントロール。
  '''</summary>
  '''<remarks>
  '''自動生成されたフィールド。
  '''変更するには、フィールドの宣言をデザイナー ファイルから分離コード ファイルに移動します。
  '''</remarks>
  Protected WithEvents ddlFilterCategory As Global.System.Web.UI.WebControls.DropDownList

  '''<summary>
  '''ProductGridView コントロール。
  '''</summary>
  '''<remarks>
  '''自動生成されたフィールド。
  '''変更するには、フィールドの宣言をデザイナー ファイルから分離コード ファイルに移動します。
  '''</remarks>
  Protected WithEvents ProductGridView As Global.System.Web.UI.WebControls.GridView

  '''<summary>
  '''txtCategoryName コントロール。
  '''</summary>
  '''<remarks>
  '''自動生成されたフィールド。
  '''変更するには、フィールドの宣言をデザイナー ファイルから分離コード ファイルに移動します。
  '''</remarks>
  Protected WithEvents txtCategoryName As Global.System.Web.UI.WebControls.TextBox

  '''<summary>
  '''btnAddCategory コントロール。
  '''</summary>
  '''<remarks>
  '''自動生成されたフィールド。
  '''変更するには、フィールドの宣言をデザイナー ファイルから分離コード ファイルに移動します。
  '''</remarks>
  Protected WithEvents btnAddCategory As Global.System.Web.UI.WebControls.Button

  '''<summary>
  '''CategoryGridView コントロール。
  '''</summary>
  '''<remarks>
  '''自動生成されたフィールド。
  '''変更するには、フィールドの宣言をデザイナー ファイルから分離コード ファイルに移動します。
  '''</remarks>
  Protected WithEvents CategoryGridView As Global.System.Web.UI.WebControls.GridView

  '''<summary>
  '''SdsCategories コントロール。
  '''</summary>
  '''<remarks>
  '''自動生成されたフィールド。
  '''変更するには、フィールドの宣言をデザイナー ファイルから分離コード ファイルに移動します。
  '''</remarks>
  Protected WithEvents SdsCategories As Global.System.Web.UI.WebControls.SqlDataSource
End Class
