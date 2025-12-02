object FrmReports: TFrmReports
  Left = 0
  Top = 0
  Caption = 'Reports'
  ClientHeight = 546
  ClientWidth = 729
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  FormStyle = fsMDIChild
  OldCreateOrder = False
  Visible = True
  OnClose = FormClose
  OnShow = FormShow
  DesignSize = (
    729
    546)
  PixelsPerInch = 96
  TextHeight = 13
  object Label1: TLabel
    Left = 19
    Top = 283
    Width = 23
    Height = 13
    Caption = 'Date'
  end
  object Label2: TLabel
    Left = 19
    Top = 214
    Width = 33
    Height = 13
    Caption = 'Report'
  end
  object Label3: TLabel
    Left = 16
    Top = 334
    Width = 22
    Height = 13
    Caption = 'Year'
  end
  object Label4: TLabel
    Left = 16
    Top = 380
    Width = 30
    Height = 13
    Caption = 'Month'
  end
  object frxPreview1: TfrxPreview
    Left = 136
    Top = 24
    Width = 593
    Height = 523
    OutlineVisible = False
    OutlineWidth = 120
    ThumbnailVisible = False
    FindFmVisible = False
    Anchors = [akLeft, akTop, akRight, akBottom]
    UseReportHints = True
    OutlineTreeSortType = dtsUnsorted
    HideScrolls = False
  end
  object fromdate: TcxDateEdit
    Left = 16
    Top = 307
    Properties.DisplayFormat = 'dd-MMM-YYYY'
    Properties.EditFormat = 'dd-MMM-YYYY'
    TabOrder = 1
    Width = 105
  end
  object cmbreport: TComboBox
    Left = 19
    Top = 233
    Width = 102
    Height = 21
    TabOrder = 2
    OnChange = cmbreportChange
    Items.Strings = (
      'Debtors Aging'
      'Monthly Company'
      'Slip For the Day'
      'List of Factories'
      'Yearly Company Deposit'
      'Monthly Deposit by Region'
      'Daily Deposit by Region')
  end
  object cxButton1: TcxButton
    Left = 16
    Top = 483
    Width = 97
    Height = 30
    Caption = 'Generate'
    OptionsImage.Glyph.SourceDPI = 96
    OptionsImage.Glyph.Data = {
      89504E470D0A1A0A0000000D49484452000000100000001008060000001FF3FF
      610000001974455874536F6674776172650041646F626520496D616765526561
      647971C9653C0000000D744558745469746C65005265706F72743B0C72A51900
      00022949444154785E75913D68544110C77FEF5DA277F138256263C4AB22E815
      4944102CECD38B8A8558A70962528885A60A8885A021DA8ADA9846B0D2C2C2C2
      C646FC404E4DCC69841883F1F271F776776665DFE3C17189B3FC776097F9CD7F
      76F1DED31551D087C6CA95778BBFFC9BFA8FD6C367AF6E02BD1D2A0051A8ED21
      0B26665E5C8E88C63DBE1A13D1F8B98A47498C2DD25B9C9CB8FB7C523DA8C852
      7BF3EFECBD6BE703D4E680C8AB1F3F3974B88ADB0C452C2DAFA4D95887318E7D
      45C7C2428323274E0F34BECA1870BB1380A856476A55EEDC7F84B382710E1724
      8288A2AA880895FD7BE04B74301B0572402C4E693B65EFA1A39C3D5EA15EAFA7
      8072B94CA55249F5E0E57CEACA390B500088F31142A72D2B38516AB51AA3A3A3
      0C0F0FD3DFDF4F5F5F1FA55209E7635CDC83733E077438B04ACB08CE0900C562
      91C1C1418C31ACADADA1AAA82F2012EF0CB0A26C1AC53A05607AEE238975182B
      882AD31747B0BE404200B8CC7D27C05961BD2D589B01AE9E3946775881C4FAD0
      64BB83607DC338AC1500AE3F7E4BDB389270E68499B153E95DE2341F33DE0668
      B61C26BB64EAC210DD61D2EF951C10E5943407EB1B6D4DBBFD2F82F5C42A4E74
      0707928DC0AE12E76E3CC57BD0B085AC9EB07ACB651251D42940D409506BECC6
      F2E7C572A53A809215AB82A8E29514E8BCCFC630490BB09D00D35CFD3E6BDF9B
      4B854FF307202B4833998BFCCC99AD3FCDDFDF9E00EB9D80F6EBB9A929E016B0
      1B8833117509C000CD1CF00FE6486C878568A5140000000049454E44AE426082}
    TabOrder = 3
    OnClick = cxButton1Click
  end
  object cxButton2: TcxButton
    Left = 16
    Top = 447
    Width = 97
    Height = 30
    Caption = 'Edit Layout'
    OptionsImage.Glyph.SourceDPI = 96
    OptionsImage.Glyph.Data = {
      89504E470D0A1A0A0000000D49484452000000100000001008060000001FF3FF
      610000001974455874536F6674776172650041646F626520496D616765526561
      647971C9653C0000001B744558745469746C6500537461636B65644C61796F75
      743B4C61796F75743B2B1CD8D50000022449444154785E7D52CF6B1351109EED
      BE6E62F0A0FF879E044D6CA362C5A227A92056C482BF0E82A078F0A0E041C183
      3FC016E945A4541AA9E9A19E228A6D4DD32C85FC17456C74CDAEB16677DF6EDF
      7366DF92476AF05B6667D86FDE9B6F66D600008666C2BF10A90DECE0E98C4CB9
      D8B8FFBA5E65CC2A825494444FD88EF8EAA3AB874FDD7B55AF98E66051EA93C9
      3B8E78EDF1F5E111F6DDF18BE3E7F603DF16C8EAACF242A38891D544FEC2F97D
      10C5A24B52DABBF9C630A967CDA6B73435BD721C7A410A96C90B21A0E97168FB
      518F42A18201F6FED9D93354098826532096AB0BE890AA0A5D6F24DF08ECEE74
      B5C2ACCC10311234221ED49FDC387ADA71DC95F9B9FAB1DE0990C2E04B32C489
      871FE5A58B79E0498F1AA5D23ABC7930BA171476F55118A0FD66D4CB37D7875F
      9D58293094C4B447EBF6E4D2A295C91624E81913C503DF7E716BE404134262B2
      5A2A48451A18D077C4E0A613162E4F1C505BD280D959BB403C6BFD74ABE539FB
      8822B4BE98FB556A550A015F5B3E78A85027A8ED200C56991A1FC320472BD971
      47072D725BDE6AB964D38FA65B2022DCAA91336E3EFF645BD95C3E3D878F410E
      C2606BFDE59DD193A482A4F629C0D102B6F983E7AF5D390861B2055D6266A676
      0823F3E9F2467B4F8EA916A42EF379B1011F26C7806193B0E174C0F3231AA0DE
      8250D74921C1FD1369FDA9CF58261058DB73D716DEDA437D7A5C239954299335
      15A77214A4EC0ADE8D66F5E93144F39319FC077F01AF892C2D1A3B651D000000
      0049454E44AE426082}
    TabOrder = 4
    OnClick = cxButton2Click
  end
  object cmbyear: TcxComboBox
    Left = 16
    Top = 353
    TabOrder = 5
    Width = 81
  end
  object cmbmonth: TcxComboBox
    Left = 16
    Top = 399
    Properties.Items.Strings = (
      'January'
      'February'
      'March'
      'April'
      'May'
      'June'
      'July'
      'August'
      'September'
      'October'
      'November'
      'December')
    TabOrder = 6
    Width = 106
  end
  object frxRep: TfrxReport
    Version = '6.9.3'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    Preview = frxPreview1
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick, pbCopy, pbSelection]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 45943.500659560200000000
    ReportOptions.LastChange = 45964.620269537040000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      ''
      'begin'
      ''
      'end.')
    Left = 488
    Top = 160
    Datasets = <
      item
        DataSet = frxDBDataset5
        DataSetName = 'dsScheme'
      end>
    Variables = <>
    Style = <>
    object Data: TfrxDataPage
      Height = 1000.000000000000000000
      Width = 1000.000000000000000000
    end
    object Page1: TfrxReportPage
      Orientation = poLandscape
      PaperWidth = 330.000000000000000000
      PaperHeight = 216.000000000000000000
      PaperSize = 256
      LeftMargin = 10.000000000000000000
      RightMargin = 10.000000000000000000
      TopMargin = 10.000000000000000000
      BottomMargin = 10.000000000000000000
      Frame.Typ = []
      MirrorMode = []
      object MasterData1: TfrxMasterData
        FillType = ftBrush
        Frame.Typ = []
        Height = 15.118120000000000000
        Top = 177.637910000000000000
        Width = 1171.654300000000000000
        DataSet = frxDBDataset5
        DataSetName = 'dsScheme'
        RowCount = 0
        object Memo6: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 222.992270000000000000
          Width = 52.913420000000000000
          Height = 15.118120000000000000
          DataField = 'COSCHEME'
          DataSet = frxDBDataset5
          DataSetName = 'dsScheme'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[dsScheme."COSCHEME"]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo7: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 354.685220000000000000
          Width = 37.795300000000000000
          Height = 15.118120000000000000
          DataField = 'MONTH'
          DataSet = frxDBDataset5
          DataSetName = 'dsScheme'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[dsScheme."MONTH"]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo8: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 396.598640000000000000
          Width = 41.574830000000000000
          Height = 15.118120000000000000
          DataField = 'YEAR'
          DataSet = frxDBDataset5
          DataSetName = 'dsScheme'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[dsScheme."YEAR"]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo9: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 449.512060000000000000
          Width = 49.133890000000000000
          Height = 15.118120000000000000
          DataField = 'MEMBERS'
          DataSet = frxDBDataset5
          DataSetName = 'dsScheme'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[dsScheme."MEMBERS"]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo10: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 502.425480000000000000
          Width = 60.472480000000000000
          Height = 15.118120000000000000
          DataField = 'AMOUNT'
          DataSet = frxDBDataset5
          DataSetName = 'dsScheme'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[dsScheme."AMOUNT"]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo11: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 562.897960000000000000
          Width = 60.472480000000000000
          Height = 15.118120000000000000
          DataField = 'DEPSUBS'
          DataSet = frxDBDataset5
          DataSetName = 'dsScheme'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[dsScheme."DEPSUBS"]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo12: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 627.149970000000000000
          Width = 60.472480000000000000
          Height = 15.118120000000000000
          DataField = 'RANDFUND'
          DataSet = frxDBDataset5
          DataSetName = 'dsScheme'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[dsScheme."RANDFUND"]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo13: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 691.401980000000000000
          Width = 60.472480000000000000
          Height = 15.118120000000000000
          DataField = 'DEPSUBS'
          DataSet = frxDBDataset5
          DataSetName = 'dsScheme'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[dsScheme."DEPSUBS"]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo14: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 759.433520000000000000
          Width = 60.472480000000000000
          Height = 15.118120000000000000
          DataField = 'KEILEVYS'
          DataSet = frxDBDataset5
          DataSetName = 'dsScheme'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[dsScheme."KEILEVYS"]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo15: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 823.685530000000000000
          Width = 60.472480000000000000
          Height = 15.118120000000000000
          DataField = 'CO_BURS'
          DataSet = frxDBDataset5
          DataSetName = 'dsScheme'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[dsScheme."CO_BURS"]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo16: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 884.158010000000000000
          Width = 60.472480000000000000
          Height = 15.118120000000000000
          DataField = 'EMP_BURS'
          DataSet = frxDBDataset5
          DataSetName = 'dsScheme'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[dsScheme."EMP_BURS"]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo17: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 944.630490000000000000
          Width = 60.472480000000000000
          Height = 15.118120000000000000
          DataField = 'AGENCY'
          DataSet = frxDBDataset5
          DataSetName = 'dsScheme'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[dsScheme."AGENCY"]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo18: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 1008.882500000000000000
          Width = 60.472480000000000000
          Height = 15.118120000000000000
          DataField = 'KEILEVYS'
          DataSet = frxDBDataset5
          DataSetName = 'dsScheme'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[dsScheme."KEILEVYS"]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo19: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 1072.134510000000000000
          Width = 60.472480000000000000
          Height = 15.118120000000000000
          DataField = 'DEPCRECHE'
          DataSet = frxDBDataset5
          DataSetName = 'dsScheme'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[dsScheme."DEPCRECHE"]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo23: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 281.464750000000000000
          Width = 71.811070000000000000
          Height = 15.118120000000000000
          DataField = 'DEPDATE'
          DataSet = frxDBDataset5
          DataSetName = 'dsScheme'
          DisplayFormat.FormatStr = 'dd-mmm-yyyy'
          DisplayFormat.Kind = fkDateTime
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[dsScheme."DEPDATE"]')
          ParentFont = False
          VAlign = vaCenter
        end
      end
      object PageHeader1: TfrxPageHeader
        FillType = ftBrush
        Frame.Typ = []
        Height = 56.692950000000000000
        Top = 18.897650000000000000
        Width = 1171.654300000000000000
        object Memo2: TfrxMemoView
          AllowVectorExport = True
          Left = 3.779530000000000000
          Width = 94.488250000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            'Pag [Page#]')
          ParentFont = False
        end
        object Memo3: TfrxMemoView
          AllowVectorExport = True
          Left = 328.819110000000000000
          Width = 389.291590000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -16
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Monthly deposits by scheme for all schemes ')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo4: TfrxMemoView
          AllowVectorExport = True
          Left = 971.339210000000000000
          Width = 200.315090000000000000
          Height = 18.897650000000000000
          DisplayFormat.FormatStr = 'dd mmm yyyy'
          DisplayFormat.Kind = fkDateTime
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'PRINTED ON [Date]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo20: TfrxMemoView
          AllowVectorExport = True
          Left = 3.779530000000000000
          Top = 37.795300000000000000
          Width = 45.354360000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Code')
          ParentFont = False
        end
        object Memo21: TfrxMemoView
          AllowVectorExport = True
          Left = 52.913420000000000000
          Top = 37.795300000000000000
          Width = 173.858380000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Scheme')
          ParentFont = False
        end
        object Memo22: TfrxMemoView
          AllowVectorExport = True
          Left = 226.771800000000000000
          Top = 37.795300000000000000
          Width = 52.913420000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Scheme')
          ParentFont = False
        end
        object Memo24: TfrxMemoView
          AllowVectorExport = True
          Left = 279.685220000000000000
          Top = 37.795300000000000000
          Width = 52.913420000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Date')
          ParentFont = False
        end
        object Memo25: TfrxMemoView
          AllowVectorExport = True
          Left = 346.378170000000000000
          Top = 37.795300000000000000
          Width = 45.354360000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Month')
          ParentFont = False
        end
        object Memo26: TfrxMemoView
          AllowVectorExport = True
          Left = 397.291590000000000000
          Top = 37.795300000000000000
          Width = 41.574830000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Year')
          ParentFont = False
        end
        object Memo27: TfrxMemoView
          AllowVectorExport = True
          Left = 442.205010000000000000
          Top = 37.795300000000000000
          Width = 52.913420000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Members')
          ParentFont = False
        end
        object Memo28: TfrxMemoView
          AllowVectorExport = True
          Left = 498.897960000000000000
          Top = 37.795300000000000000
          Width = 52.913420000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Amount')
          ParentFont = False
        end
        object Memo29: TfrxMemoView
          AllowVectorExport = True
          Left = 555.590910000000000000
          Top = 37.795300000000000000
          Width = 52.913420000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Subs.')
          ParentFont = False
        end
        object Memo30: TfrxMemoView
          AllowVectorExport = True
          Left = 612.283860000000000000
          Top = 37.795300000000000000
          Width = 64.252010000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Randfund')
          ParentFont = False
        end
        object Memo31: TfrxMemoView
          AllowVectorExport = True
          Left = 687.874460000000000000
          Top = 26.456710000000000000
          Width = 49.133890000000000000
          Height = 26.456710000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Funeral/Retire')
          ParentFont = False
        end
        object Memo32: TfrxMemoView
          AllowVectorExport = True
          Left = 759.685530000000000000
          Top = 26.456710000000000000
          Width = 49.133890000000000000
          Height = 26.456710000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Sick Fund')
          ParentFont = False
        end
        object Memo33: TfrxMemoView
          AllowVectorExport = True
          Left = 816.378480000000000000
          Top = 26.456710000000000000
          Width = 56.692950000000000000
          Height = 26.456710000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Company'
            'Bursary')
          ParentFont = False
        end
        object Memo34: TfrxMemoView
          AllowVectorExport = True
          Left = 873.071430000000000000
          Top = 26.456710000000000000
          Width = 56.692950000000000000
          Height = 26.456710000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Employee'
            'Bursary')
          ParentFont = False
        end
        object Memo35: TfrxMemoView
          AllowVectorExport = True
          Left = 933.543910000000000000
          Top = 37.795300000000000000
          Width = 64.252010000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Agency')
          ParentFont = False
        end
        object Memo36: TfrxMemoView
          AllowVectorExport = True
          Left = 997.795920000000000000
          Top = 37.795300000000000000
          Width = 64.252010000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'CmpSFund')
          ParentFont = False
        end
        object Memo38: TfrxMemoView
          AllowVectorExport = True
          Left = 1062.047930000000000000
          Top = 37.795300000000000000
          Width = 64.252010000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Cheque')
          ParentFont = False
        end
        object Line1: TfrxLineView
          AllowVectorExport = True
          Left = 3.779530000000000000
          Top = 54.913420000000000000
          Width = 1126.299940000000000000
          Color = clBlack
          Frame.Typ = []
          Diagonal = True
        end
      end
      object GroupHeader1: TfrxGroupHeader
        FillType = ftBrush
        Frame.Typ = []
        Height = 18.897650000000000000
        Top = 136.063080000000000000
        Width = 1171.654300000000000000
        Condition = '<dsScheme."SCDESC">'
        object dscompaniesCOMPANY: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 7.559060000000000000
          Width = 41.574830000000000000
          Height = 15.118120000000000000
          DataField = 'COSCHEME'
          DataSet = frxDBDataset5
          DataSetName = 'dsScheme'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold, fsItalic]
          Frame.Style = fsDot
          Frame.Typ = [ftBottom]
          Memo.UTF8W = (
            '[dsScheme."COSCHEME"]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo5: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 52.913420000000000000
          Width = 309.921460000000000000
          Height = 15.118120000000000000
          DataSet = frxDBDataset2
          DataSetName = 'dscompanies'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold, fsItalic]
          Frame.Style = fsDot
          Frame.Typ = [ftBottom]
          Memo.UTF8W = (
            '[dsScheme."SCDESC"]')
          ParentFont = False
          VAlign = vaCenter
        end
      end
      object GroupFooter1: TfrxGroupFooter
        FillType = ftBrush
        Frame.Typ = []
        Height = 22.677180000000000000
        Top = 215.433210000000000000
        Width = 1171.654300000000000000
        object Memo39: TfrxMemoView
          AllowVectorExport = True
          Left = 408.189240000000000000
          Top = 0.220470000000000000
          Width = 79.370130000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold, fsItalic]
          Frame.Style = fsDot
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Totals')
          ParentFont = False
          VAlign = vaCenter
        end
        object SysMemo1: TfrxSysMemoView
          AllowVectorExport = True
          Left = 502.677490000000000000
          Width = 60.472480000000000000
          Height = 11.338590000000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold, fsItalic]
          Frame.Style = fsDot
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[SUM(<dsScheme."AMOUNT">,MasterData1)]')
          ParentFont = False
          VAlign = vaCenter
        end
        object SysMemo2: TfrxSysMemoView
          AllowVectorExport = True
          Left = 563.149970000000000000
          Width = 60.472480000000000000
          Height = 11.338590000000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold, fsItalic]
          Frame.Style = fsDot
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[SUM(<dsScheme."DEPSUBS">,MasterData1)]')
          ParentFont = False
          VAlign = vaCenter
        end
        object SysMemo3: TfrxSysMemoView
          AllowVectorExport = True
          Left = 627.401980000000000000
          Width = 60.472480000000000000
          Height = 11.338590000000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold, fsItalic]
          Frame.Style = fsDot
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[SUM(<dsScheme."RANDFUND">,MasterData1)]')
          ParentFont = False
          VAlign = vaCenter
        end
        object SysMemo4: TfrxSysMemoView
          AllowVectorExport = True
          Left = 691.653990000000000000
          Width = 60.472480000000000000
          Height = 11.338590000000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold, fsItalic]
          Frame.Style = fsDot
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[SUM(<dsScheme."DEPSELF35">,MasterData1)]')
          ParentFont = False
          VAlign = vaCenter
        end
        object SysMemo5: TfrxSysMemoView
          AllowVectorExport = True
          Left = 758.685530000000000000
          Width = 60.472480000000000000
          Height = 11.338590000000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold, fsItalic]
          Frame.Style = fsDot
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[SUM(<dsScheme."DEPSUBS">,MasterData1)]')
          ParentFont = False
          VAlign = vaCenter
        end
        object SysMemo6: TfrxSysMemoView
          AllowVectorExport = True
          Left = 823.937540000000000000
          Width = 60.472480000000000000
          Height = 11.338590000000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold, fsItalic]
          Frame.Style = fsDot
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[SUM(<dsScheme."CO_BURS">,MasterData1)]')
          ParentFont = False
          VAlign = vaCenter
        end
        object SysMemo7: TfrxSysMemoView
          AllowVectorExport = True
          Left = 884.410020000000000000
          Width = 60.472480000000000000
          Height = 11.338590000000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold, fsItalic]
          Frame.Style = fsDot
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[SUM(<dsScheme."EMP_BURS">,MasterData1)]')
          ParentFont = False
          VAlign = vaCenter
        end
        object SysMemo8: TfrxSysMemoView
          AllowVectorExport = True
          Left = 948.662030000000000000
          Width = 60.472480000000000000
          Height = 11.338590000000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold, fsItalic]
          Frame.Style = fsDot
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[SUM(<dsScheme."AGENCY">,MasterData1)]')
          ParentFont = False
          VAlign = vaCenter
        end
        object SysMemo9: TfrxSysMemoView
          AllowVectorExport = True
          Left = 1009.134510000000000000
          Width = 60.472480000000000000
          Height = 11.338590000000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold, fsItalic]
          Frame.Style = fsDot
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[SUM(<dsScheme."KEILEVYS">,MasterData1)]')
          ParentFont = False
          VAlign = vaCenter
        end
        object SysMemo10: TfrxSysMemoView
          AllowVectorExport = True
          Left = 1073.386520000000000000
          Width = 60.472480000000000000
          Height = 11.338590000000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold, fsItalic]
          Frame.Style = fsDot
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[SUM(<dsScheme."DEPCRECHE">,MasterData1)]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Line2: TfrxLineView
          AllowVectorExport = True
          Left = 498.897960000000000000
          Width = 634.961040000000000000
          Color = clBlack
          Frame.Typ = []
          Diagonal = True
        end
      end
    end
  end
  object frxDesigner1: TfrxDesigner
    DefaultScriptLanguage = 'PascalScript'
    DefaultFont.Charset = DEFAULT_CHARSET
    DefaultFont.Color = clWindowText
    DefaultFont.Height = -13
    DefaultFont.Name = 'Arial'
    DefaultFont.Style = []
    DefaultLeftMargin = 10.000000000000000000
    DefaultRightMargin = 10.000000000000000000
    DefaultTopMargin = 10.000000000000000000
    DefaultBottomMargin = 10.000000000000000000
    DefaultPaperSize = 9
    DefaultOrientation = poPortrait
    GradientEnd = 11982554
    GradientStart = clWindow
    TemplatesExt = 'fr3'
    Restrictions = []
    RTLLanguage = False
    MemoParentFont = False
    Left = 488
    Top = 224
  end
  object qry1: TFDQuery
    Connection = dm.cnnmy
    SQL.Strings = (
      
        'SELECT d.REGION,r.RGDESC,d.BRANCH,br.BRDESC,SUM(d.AMOUNT) amount' +
        ' ,MONTH(d.DEPDATE) mth ,'
      '0.0 subt180,0.0 subt150,'
      '0.0 subt120,0.0 subt90,0.0 subt60,0.0 subt30,0.0 subt,0.0 total'
      ' from deposit d '
      'left JOIN region r on r.RGCODE=d.REGION'
      'LEFT JOIN branch br on br.BRCODE=d.BRANCH'
      
        ' WHERE d.DEPDATE BETWEEN  DATE_ADD(:dfrom,INTERVAL -150 DAY)  an' +
        'd :dfrom'
      ' GROUP BY d.REGION,r.RGDESC,d.BRANCH,br.BRDESC,MONTH(d.DEPDATE) '
      ' ORDER BY d.REGION')
    Left = 616
    Top = 224
    ParamData = <
      item
        Name = 'DFROM'
        DataType = ftDate
        ParamType = ptInput
        Value = Null
      end>
  end
  object frxDBDataset1: TfrxDBDataset
    UserName = 'frxDBDataset1'
    CloseDataSource = False
    FieldAliases.Strings = (
      'REGION=REGION'
      'RGDESC=RGDESC'
      'BRANCH=BRANCH'
      'BRDESC=BRDESC'
      'amount=AMOUNT'
      'mth=mth'
      'subt180=subt180'
      'subt150=subt150'
      'subt120=subt120'
      'subt90=subt90'
      'subt60=subt60'
      'subt30=subt30'
      'subt=subt'
      'total=total')
    DataSet = qry1
    BCDToCurrency = False
    Left = 568
    Top = 176
  end
  object tbldata: TFDMemTable
    FetchOptions.AssignedValues = [evMode]
    FetchOptions.Mode = fmAll
    ResourceOptions.AssignedValues = [rvSilentMode]
    ResourceOptions.SilentMode = True
    UpdateOptions.AssignedValues = [uvCheckRequired, uvAutoCommitUpdates]
    UpdateOptions.CheckRequired = False
    UpdateOptions.AutoCommitUpdates = True
    Left = 616
    Top = 280
  end
  object qrycomp: TFDQuery
    Connection = dm.cnnmy
    SQL.Strings = (
      'SELECT d.*, c.CODESC  from deposit d'
      'LEFT JOIN company c on c.COCODE=d.company '
      'where YEAR(d.DEPDATE)=:year and month(d.DEPDATE)=:mth'
      'order by c.CODESC,d.DEPDATE')
    Left = 616
    Top = 336
    ParamData = <
      item
        Name = 'YEAR'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'MTH'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object frxDBDataset2: TfrxDBDataset
    UserName = 'dscompanies'
    CloseDataSource = False
    DataSet = qrycomp
    BCDToCurrency = False
    Left = 536
    Top = 336
  end
  object frxXLSXExport1: TfrxXLSXExport
    UseFileCache = True
    ShowProgress = True
    OverwritePrompt = False
    DataOnly = False
    ChunkSize = 0
    OpenAfterExport = False
    PictureType = gpPNG
    Left = 408
    Top = 296
  end
  object frxPDFExport1: TfrxPDFExport
    UseFileCache = True
    ShowProgress = True
    OverwritePrompt = False
    DataOnly = False
    InteractiveFormsFontSubset = 'A-Z,a-z,0-9,#43-#47 '
    OpenAfterExport = False
    PrintOptimized = False
    Outline = False
    Background = False
    HTMLTags = True
    Quality = 95
    Transparency = False
    Author = 'FastReport'
    Subject = 'FastReport PDF export'
    ProtectionFlags = [ePrint, eModify, eCopy, eAnnot]
    HideToolbar = False
    HideMenubar = False
    HideWindowUI = False
    FitWindow = False
    CenterWindow = False
    PrintScaling = False
    PdfA = False
    PDFStandard = psNone
    PDFVersion = pv17
    Left = 392
    Top = 232
  end
  object dxBarManager1: TdxBarManager
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -12
    Font.Name = 'Segoe UI'
    Font.Style = []
    Categories.Strings = (
      'Default')
    Categories.ItemsVisibles = (
      2)
    Categories.Visibles = (
      True)
    PopupMenuLinks = <>
    UseSystemFont = True
    Left = 72
    Top = 88
    PixelsPerInch = 96
    DockControlHeights = (
      0
      0
      25
      0)
    object dxBarManager1Bar1: TdxBar
      Caption = 'Custom 1'
      CaptionButtons = <>
      DockedDockingStyle = dsTop
      DockedLeft = 0
      DockedTop = 0
      DockingStyle = dsTop
      FloatLeft = 763
      FloatTop = 8
      FloatClientWidth = 0
      FloatClientHeight = 0
      IsMainMenu = True
      ItemLinks = <
        item
          Visible = True
          ItemName = 'dxBarSubItem1'
        end
        item
          Visible = True
          ItemName = 'dxBarSubItem3'
        end
        item
          Visible = True
          ItemName = 'dxBarSubItem4'
        end
        item
          Visible = True
          ItemName = 'dxBarSubItem6'
        end
        item
          Visible = True
          ItemName = 'dxBarSubItem7'
        end
        item
          Visible = True
          ItemName = 'dxBarSubItem8'
        end
        item
          Visible = True
          ItemName = 'dxBarSubItem9'
        end
        item
          Visible = True
          ItemName = 'dxBarSubItem10'
        end>
      MultiLine = True
      OneOnRow = True
      Row = 0
      UseOwnFont = False
      Visible = True
      WholeRow = True
    end
    object dxBarSubItem1: TdxBarSubItem
      Caption = 'Daily'
      Category = 0
      Visible = ivAlways
      ItemLinks = <
        item
          Visible = True
          ItemName = 'dxBarButton3'
        end
        item
          Visible = True
          ItemName = 'dxBarButton4'
        end
        item
          Visible = True
          ItemName = 'dxBarButton5'
        end>
    end
    object dxBarSubItem2: TdxBarSubItem
      Caption = 'Region'
      Category = 0
      Visible = ivAlways
      ItemLinks = <>
    end
    object dxBarSubItem3: TdxBarSubItem
      Caption = 'Monthly'
      Category = 0
      Visible = ivAlways
      ItemLinks = <
        item
          Visible = True
          ItemName = 'dxBarButton1'
        end
        item
          Visible = True
          ItemName = 'dxBarButton2'
        end
        item
          Visible = True
          ItemName = 'dxBarButton6'
        end
        item
          Visible = True
          ItemName = 'dxBarButton10'
        end>
    end
    object dxBarSubItem4: TdxBarSubItem
      Caption = 'Yearly'
      Category = 0
      Visible = ivAlways
      ItemLinks = <
        item
          Visible = True
          ItemName = 'dxBarButton7'
        end
        item
          Visible = True
          ItemName = 'dxBarButton8'
        end
        item
          Visible = True
          ItemName = 'dxBarButton9'
        end>
    end
    object dxBarSubItem5: TdxBarSubItem
      Caption = 'New SubItem'
      Category = 0
      Visible = ivAlways
      ItemLinks = <>
    end
    object dxBarButton1: TdxBarButton
      Caption = 'Region'
      Category = 0
      Hint = 'Region'
      Visible = ivAlways
      OnClick = dxBarButton1Click
    end
    object dxBarButton2: TdxBarButton
      Caption = 'Branch'
      Category = 0
      Hint = 'Branch'
      Visible = ivAlways
      OnClick = dxBarButton2Click
    end
    object dxBarButton3: TdxBarButton
      Caption = 'Region'
      Category = 0
      Hint = 'Region'
      Visible = ivAlways
      OnClick = dxBarButton3Click
    end
    object dxBarButton4: TdxBarButton
      Caption = 'Branch'
      Category = 0
      Hint = 'Branch'
      Visible = ivAlways
      OnClick = dxBarButton4Click
    end
    object dxBarButton5: TdxBarButton
      Caption = 'Company'
      Category = 0
      Hint = 'Company'
      Visible = ivAlways
      OnClick = dxBarButton5Click
    end
    object dxBarButton6: TdxBarButton
      Caption = 'Company'
      Category = 0
      Hint = 'Company'
      Visible = ivAlways
      OnClick = dxBarButton6Click
    end
    object dxBarButton7: TdxBarButton
      Caption = 'Region'
      Category = 0
      Hint = 'Region'
      Visible = ivAlways
      OnClick = dxBarButton7Click
    end
    object dxBarButton8: TdxBarButton
      Caption = 'Branch'
      Category = 0
      Hint = 'Branch'
      Visible = ivAlways
      OnClick = dxBarButton8Click
    end
    object dxBarButton9: TdxBarButton
      Caption = 'Company'
      Category = 0
      Hint = 'Company'
      Visible = ivAlways
      OnClick = dxBarButton9Click
    end
    object dxBarButton10: TdxBarButton
      Caption = 'Scheme'
      Category = 0
      Hint = 'Scheme'
      Visible = ivAlways
      OnClick = dxBarButton10Click
    end
    object dxBarSubItem6: TdxBarSubItem
      Caption = 'Aging'
      Category = 0
      Visible = ivAlways
      ItemLinks = <
        item
          Visible = True
          ItemName = 'dxBarButton11'
        end
        item
          Visible = True
          ItemName = 'dxBarButton12'
        end
        item
          Visible = True
          ItemName = 'dxBarButton13'
        end
        item
          Visible = True
          ItemName = 'dxBarButton14'
        end
        item
          Visible = True
          ItemName = 'dxBarButton15'
        end>
    end
    object dxBarSubItem7: TdxBarSubItem
      Caption = 'Spread'
      Category = 0
      Visible = ivAlways
      ItemLinks = <
        item
          Visible = True
          ItemName = 'dxBarButton16'
        end
        item
          Visible = True
          ItemName = 'dxBarButton17'
        end
        item
          Visible = True
          ItemName = 'dxBarButton18'
        end
        item
          Visible = True
          ItemName = 'dxBarButton19'
        end
        item
          Visible = True
          ItemName = 'dxBarButton20'
        end
        item
          Visible = True
          ItemName = 'dxBarButton21'
        end>
    end
    object dxBarSubItem8: TdxBarSubItem
      Caption = 'Rates'
      Category = 0
      Visible = ivAlways
      ItemLinks = <>
    end
    object dxBarSubItem9: TdxBarSubItem
      Caption = 'Factory'
      Category = 0
      Visible = ivAlways
      ItemLinks = <>
    end
    object dxBarSubItem10: TdxBarSubItem
      Caption = 'Labels'
      Category = 0
      Visible = ivAlways
      ItemLinks = <>
    end
    object dxBarButton11: TdxBarButton
      Caption = 'Details'
      Category = 0
      Hint = 'Details'
      Visible = ivAlways
    end
    object dxBarButton12: TdxBarButton
      Caption = 'Summary'
      Category = 0
      Hint = 'Summary'
      Visible = ivAlways
    end
    object dxBarButton13: TdxBarButton
      Caption = 'Council'
      Category = 0
      Hint = 'Council'
      Visible = ivAlways
    end
    object dxBarSubItem11: TdxBarSubItem
      Caption = 'New SubItem'
      Category = 0
      Visible = ivAlways
      ItemLinks = <>
    end
    object dxBarButton14: TdxBarButton
      Caption = 'Top 100'
      Category = 0
      Hint = 'Top 100'
      Visible = ivAlways
    end
    object dxBarButton15: TdxBarButton
      Caption = 'RandFund'
      Category = 0
      Hint = 'RandFund'
      Visible = ivAlways
    end
    object dxBarButton16: TdxBarButton
      Caption = 'Audit'
      Category = 0
      Hint = 'Audit'
      Visible = ivAlways
    end
    object dxBarButton17: TdxBarButton
      Caption = 'Internal'
      Category = 0
      Hint = 'Internal'
      Visible = ivAlways
    end
    object dxBarButton18: TdxBarButton
      Caption = 'Members'
      Category = 0
      Hint = 'Members'
      Visible = ivAlways
    end
    object dxBarButton19: TdxBarButton
      Caption = 'Bursary'
      Category = 0
      Hint = 'Bursary'
      Visible = ivAlways
    end
    object dxBarButton20: TdxBarButton
      Caption = 'Co. SickFund'
      Category = 0
      Hint = 'Co. SickFund'
      Visible = ivAlways
    end
    object dxBarButton21: TdxBarButton
      Caption = 'Rand Fund'
      Category = 0
      Hint = 'Rand Fund'
      Visible = ivAlways
    end
  end
  object frxDBDataset3: TfrxDBDataset
    UserName = 'dsregions'
    CloseDataSource = False
    DataSet = qryregion
    BCDToCurrency = False
    Left = 536
    Top = 392
  end
  object qryregion: TFDQuery
    Connection = dm.cnnmy
    SQL.Strings = (
      'SELECT d.*, r.RGDESC  from deposit d'
      'LEFT JOIN region r on r.RGCODE=d.REGION '
      'where YEAR(d.DEPDATE)=:year and month(d.DEPDATE)=:mth'
      'Order by r.RGDESC, d.DEPDATE'
      '')
    Left = 616
    Top = 392
    ParamData = <
      item
        Name = 'YEAR'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'MTH'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object frxDBDataset4: TfrxDBDataset
    UserName = 'dsbranches'
    CloseDataSource = False
    DataSet = qrybranch
    BCDToCurrency = False
    Left = 536
    Top = 448
  end
  object qrybranch: TFDQuery
    Connection = dm.cnnmy
    SQL.Strings = (
      'SELECT d.*, br.BRDESC from deposit d'
      'LEFT JOIN branch br on br.BRCODE=d.BRANCH '
      'where YEAR(d.DEPDATE)=:year and month(d.DEPDATE)=:mth'
      'order by br.BRDESC,d.DEPDATE'
      '')
    Left = 616
    Top = 448
    ParamData = <
      item
        Name = 'YEAR'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'MTH'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object frxDBDataset5: TfrxDBDataset
    UserName = 'dsScheme'
    CloseDataSource = False
    FieldAliases.Strings = (
      'ID=ID'
      'COMPANY=COMPANY'
      'BRANCH=BRANCH'
      'REGION=REGION'
      'COUNCIL=COUNCIL'
      'MONTH=MONTH'
      'YEAR=YEAR'
      'DEPDATE=DEPDATE'
      'PAGE=PAGE'
      'AMOUNT=AMOUNT'
      'COLLECT=COLLECT'
      'DEPSUBS=DEPSUBS'
      'RANDFUND=RANDFUND'
      'DEPSELF35=DEPSELF35'
      'DEPSELF65=DEPSELF65'
      'DEPMHT30=DEPMHT30'
      'DEPMHT45=DEPMHT45'
      'DEPFUND62=DEPFUND62'
      'DEPWELFARE=DEPWELFARE'
      'DEPCHEST=DEPCHEST'
      'DEPCRECHE=DEPCRECHE'
      'DEPLOANS=DEPLOANS'
      'DEPSUNDRY=DEPSUNDRY'
      'FLAG=FLAG'
      'CO_BURS=CO_BURS'
      'EMP_BURS=EMP_BURS'
      'AGENCY=AGENCY'
      'KEILEVYS=KEILEVYS'
      'COSCHEME=COSCHEME'
      'TEXTILE=TEXTILE'
      'AIDS=AIDS'
      'KEILEVY=KEILEVY'
      'MEMBERS=MEMBERS'
      'SCDESC=SCDESC')
    DataSet = qryscheme
    BCDToCurrency = False
    Left = 536
    Top = 496
  end
  object qryscheme: TFDQuery
    Connection = dm.cnnmy
    SQL.Strings = (
      'SELECT d.*, sc.SCDESC from deposit d'
      'LEFT JOIN scheme sc on sc.SCHEME=d.COSCHEME '
      'where YEAR(d.DEPDATE)=:year and month(d.DEPDATE)=:mth'
      'order by sc.SCDESC,d.DEPDATE'
      ''
      '')
    Left = 616
    Top = 496
    ParamData = <
      item
        Name = 'YEAR'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'MTH'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
end
