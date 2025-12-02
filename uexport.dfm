object frmexport: Tfrmexport
  Left = 0
  Top = 0
  Caption = 'Exportation'
  ClientHeight = 482
  ClientWidth = 749
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  Position = poMainFormCenter
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object Label1: TLabel
    Left = 24
    Top = 21
    Width = 22
    Height = 13
    Caption = 'Year'
  end
  object DBGrid1: TDBGrid
    Left = 24
    Top = 48
    Width = 649
    Height = 201
    DataSource = ds1
    TabOrder = 0
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'Tahoma'
    TitleFont.Style = []
  end
  object DBGrid2: TDBGrid
    Left = 24
    Top = 255
    Width = 649
    Height = 201
    DataSource = ds2
    TabOrder = 1
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'Tahoma'
    TitleFont.Style = []
  end
  object btnimport: TButton
    Left = 157
    Top = 17
    Width = 75
    Height = 25
    Caption = 'Import'
    TabOrder = 2
    OnClick = btnimportClick
  end
  object cmbyear: TComboBox
    Left = 54
    Top = 18
    Width = 97
    Height = 21
    Style = csDropDownList
    TabOrder = 3
  end
  object tblsql: TFDTable
    Connection = dm.cnnsql
    UpdateOptions.UpdateTableName = 'region'
    CatalogName = 'dbsusbcript'
    SchemaName = 'dbo'
    TableName = 'region'
    Left = 488
    Top = 160
  end
  object tblfb: TFDTable
    Connection = dm.cnnFB
    UpdateOptions.UpdateTableName = 'DEPOSIT'
    TableName = 'DEPOSIT'
    Left = 504
    Top = 344
  end
  object ds1: TDataSource
    DataSet = qryado
    Left = 392
    Top = 168
  end
  object ds2: TDataSource
    DataSet = tblfb
    Left = 408
    Top = 344
  end
  object ADOConnection1: TADOConnection
    Connected = True
    ConnectionString = 
      'Provider=SQLOLEDB.1;Password=ADMsubs25!;Persist Security Info=Tr' +
      'ue;User ID=markeo_SQLLogin_1;Initial Catalog=dbsusbcript;Data So' +
      'urce=dbsusbcript.mssql.somee.com;Use Procedure for Prepare=1;Aut' +
      'o Translate=True;Packet Size=4096;Workstation ID=LAP-JOSE;Use En' +
      'cryption for Data=False;Tag with column collation when possible=' +
      'False'
    LoginPrompt = False
    Provider = 'SQLOLEDB.1'
    Left = 440
    Top = 32
  end
  object ADOTable1: TADOTable
    Connection = ADOConnection1
    TableName = 'usuarios'
    Left = 568
    Top = 136
  end
  object qryado: TADOQuery
    Connection = ADOConnection1
    Parameters = <>
    SQL.Strings = (
      'select d.*, d.MONTH MONTHD,d.YEAR YEARD, d.page PAGED'
      ' from deposit d  where YEAR(depdate)=2003')
    Left = 168
    Top = 136
  end
  object tblmem: TFDMemTable
    FetchOptions.AssignedValues = [evMode]
    FetchOptions.Mode = fmAll
    ResourceOptions.AssignedValues = [rvSilentMode]
    ResourceOptions.SilentMode = True
    UpdateOptions.AssignedValues = [uvCheckRequired, uvAutoCommitUpdates]
    UpdateOptions.CheckRequired = False
    UpdateOptions.AutoCommitUpdates = True
    Left = 272
    Top = 128
  end
  object FDBatchMove1: TFDBatchMove
    Reader = FDBatchMoveDataSetReader1
    Writer = FDBatchMoveDataSetWriter1
    Mappings = <>
    LogFileName = 'Data.log'
    Left = 352
    Top = 104
  end
  object FDBatchMoveDataSetReader1: TFDBatchMoveDataSetReader
    Left = 616
    Top = 56
  end
  object FDBatchMoveDataSetWriter1: TFDBatchMoveDataSetWriter
    Left = 616
    Top = 104
  end
  object qryfb: TFDQuery
    Connection = dm.cnnFB
    Left = 488
    Top = 304
  end
end
