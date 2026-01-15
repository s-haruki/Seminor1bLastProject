Imports System.ComponentModel.DataAnnotations
Imports System.ComponentModel.DataAnnotations.Schema

''' <summary>
''' スタッフ呼び出しリクエストを表すモデル
''' </summary>
<Table("Rings")>
Public Class Ring
  ''' <summary>
  ''' 主キー (自動採番)
  ''' </summary>
  <Key>
  <DatabaseGenerated(DatabaseGeneratedOption.Identity)>
  Public Property RingId As Integer

  ''' <summary>
  ''' 整理番号UUID (Cookieに保存される一意識別子)
  ''' </summary>
  <Required>
  <StringLength(100)>
  Public Property SeiriUUID As String

  ''' <summary>
  ''' 呼び出し日時
  ''' </summary>
  <Required>
  Public Property RingTime As DateTime

  ''' <summary>
  ''' ステータス (0: 待機中, 1: 対応中, 2: 完了)
  ''' </summary>
  <Required>
  Public Property Status As Integer

  ''' <summary>
  ''' 店舗ID
  ''' </summary>
  Public Property ShopId As Integer
End Class
