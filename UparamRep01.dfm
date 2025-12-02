object FrmParam01: TFrmParam01
  Left = 0
  Top = 0
  Caption = 'Parameters'
  ClientHeight = 151
  ClientWidth = 435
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
  object Lbldesc: TLabel
    Left = 16
    Top = 15
    Width = 39
    Height = 15
    Caption = 'Region'
    Font.Charset = ANSI_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Times New Roman'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object GroupBox1: TGroupBox
    Left = 8
    Top = 48
    Width = 433
    Height = 57
    Caption = 'Time Range'
    TabOrder = 0
    object Label1: TLabel
      Left = 8
      Top = 19
      Width = 23
      Height = 13
      Caption = 'Date'
    end
    object Label3: TLabel
      Left = 148
      Top = 19
      Width = 22
      Height = 13
      Caption = 'Year'
    end
    object Label4: TLabel
      Left = 276
      Top = 19
      Width = 30
      Height = 13
      Caption = 'Month'
    end
    object fromdate: TcxDateEdit
      Left = 37
      Top = 16
      Properties.DisplayFormat = 'dd-MMM-YYYY'
      Properties.EditFormat = 'dd-MMM-YYYY'
      TabOrder = 0
      Width = 105
    end
    object cmbyear: TcxComboBox
      Left = 176
      Top = 16
      TabOrder = 1
      Width = 81
    end
    object cmbmonth: TcxComboBox
      Left = 312
      Top = 16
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
      TabOrder = 2
      Width = 106
    end
  end
  object btncancel: TcxButton
    Left = 351
    Top = 111
    Width = 75
    Height = 30
    Caption = 'Cancel'
    OptionsImage.Glyph.SourceDPI = 96
    OptionsImage.Glyph.Data = {
      89504E470D0A1A0A0000000D49484452000000100000001008060000001FF3FF
      6100000023744558745469746C650043616E63656C3B53746F703B457869743B
      426172733B526962626F6E3B4C9696B20000038849444154785E1D906B4C5367
      18C7FF3DBD40CB1A2E32B55C9D598B4CA675D8D13836652E9B0359B67D589665
      3259E644A52571644474CB4CB6ECC23770C4449DD38D2885005E4683AB69C616
      8DA12384264EC8AAAC0C9149A1175ACEE9E939CFDE9EE7E477F2CBFFB924E720
      E6E943CC3B8895D12B00A0FEE3D08167A75A5BBAEEB71D9D081E6B4DA549FBDD
      A3CEEFDD1F3658016818AA98A71FD1915E202DE980A19D741E3EF6E0F8A7FC7F
      673B6979E002C5BC43B4C2581EB8480BE7BA68E6441BEF3B72F03300990C8E1D
      5016554E7B55D6C1ED9543C6C2B5BB739FDF025988838424E4240F10A0D2EAA0
      D26540AD37203CFE17C2C187A3EDBFDE7CF3DAD4748403A06EA8A8E830AC5FB3
      3B7BAB1901B717AE23DFE1CEC5EBEC90A0E0EB71A3CFD981C0B017C6F252180B
      D6BD74BCFA856E003A0CBDFD966DF250532AD4FF038DB734D18557DF21CFB08F
      2E37B5D370ED5E72D7D52BEEF9654CE9F91C1FD392EB0C4D3A0E4BE7F6ECD909
      CFDEFAD381AF4ED0A3D35FD399E272BA3F3D478F971234FD2044BDCE930AF798
      CF2FAED0DF5373CACCFCA92F2970B29DDCAFD7F56B48945E918201C41738945A
      2D581C7461ADA3192AB50AD64F9A010272730CC8D4AA313BE44289D58CF85D3F
      2411504BB28D93845489145E041F9CC1863C09A11BD7E1EFEA86240339463DB2
      B3F59025C0DFD98DD0C83594E6886C360831F408523265D208BC0021B20A35A7
      82B8BC0429C2239A10D812417988007088B14C8A8421EA75A094044A8A48F200
      17E78587629220B370E69F2884EA3750F07E23245946868E43A64EA3B8695F23
      F8EA7A046763EC780AC9640AF155FEB1269AE0BD91AC8CFDF910108E26F15A5B
      33788D1E860CF6CDE7CF225D45FB3F02A0C7CE36076E5CBD84825C3562A20E4B
      097E0CAD051B5FFCA97C9BE4ABAEA05B2FDBE9E6BE0F880F8568FCDB0E1AA9AA
      646C579C654AEF564D15FDB96333FDBCC94A8E751B6A0140DF5168B9E42A7B86
      266AB6D2ED1A1BF559CAC853B58DFCB576F2D7D9D3AE64B777D96862D716EA2F
      2BA76F4CE62B008C1A00C2F9C57F9D8DA2C99212C5E72C85323699F320A77FD2
      72040021DF9885F56BF2204457706F9EC74C4CF2F744169A012430DBF21E00A8
      2B754F98BEC82EEEED7AF2291A306FA451EBD3346633938FF13BF341969D62BD
      CF738AAF6ED6EA4B006882CE77A14ABFD255D2799903606830E4EF28E274070C
      1C67D74255041044C25C9CE43B4149F8B16735F41B8038DB9300E07F6924ECFB
      01D589CC0000000049454E44AE426082}
    TabOrder = 1
    OnClick = btncancelClick
  end
  object btnok: TcxButton
    Left = 274
    Top = 111
    Width = 75
    Height = 30
    Caption = 'Print'
    OptionsImage.Glyph.SourceDPI = 96
    OptionsImage.Glyph.Data = {
      89504E470D0A1A0A0000000D49484452000000100000001008060000001FF3FF
      610000001974455874536F6674776172650041646F626520496D616765526561
      647971C9653C0000000E744558745469746C65005072696E7465723BE7BF61C5
      0000026749444154785E7D93CB6B135114C6BF99C434A60F05698B1B57167525
      82E84AAD2822B688B8101F50B45441210BEBC285150591A250A326462AA218F2
      0FB810178A482CAD165AD0958216051F68D1966426F3B82FCFDCCC0C71512F7C
      73EE3DDCEF77EEDC87A19442D40C6AB74A332F4CD3EC05745E7FA33982F1CAF0
      E0D65D34E69127897F9B49EA3D7374A376AA901041F2E5D9ED0012A4A5019C0B
      28092C5A5E58D9808244476B0B38135111C4005AB55E7D587D191712928C1475
      790523089082725C03D2E4610064A0C0648E8E5776DF2EBF7D33385CB0BF7C7E
      0F2915494288C028C0833E69EEE33B1C3E35FA67ECE1CCF4C5DCD33D0012C9E0
      B33CD3513EB4776DD744E54930D4D5852008240CD55807A3B1EB3AB0EC1A8EF4
      ADDF547A2C4B00D66880E0AAAB7B550675CB42329186904A5754A11900012501
      5C38561DAB3B33604C75462B303D5F5042229D4AE0E78FEF3878EC4274046150
      210C686F4BE8B99EC7D00460700832347000378B252C2C542145E0931AA1A4D2
      3BBC72453B4E0F1D87C3380138026F03E032D409D2B3A107C5FC95C6A1C8F008
      4D8A8D0C744602B6CB41459B003E47CDE1A8D7194E666FE07FED5EFE2C7C9102
      F385E60600C3F704AA1643D576B0BFBF0FD981CD284CCDEBCD6402641038BFA3
      1BC5F22C7E2FDAA03F81CF1A0013009BFFF5753277E719EE8E3F070FCFDD6324
      4E002E29070DE3D4B976BD8C91CB0FF0E9C3E46B10C708EF762BA985D43632F6
      722E7B628BDE794087F846161E4DE3EAB99DEB0054490EC94E2AA54490085FA3
      655BD6ABDCFDA96DF1B6A9F8ADC2756B1300BE91C75EEA31F9B94BFDFB00A448
      66EC44FCB23D92DB6CF80BF54A6944F3A08E160000000049454E44AE426082}
    TabOrder = 2
    OnClick = btnokClick
  end
  object btnhelp: TsBitBtn
    Left = 280
    Top = 10
    Width = 26
    Height = 25
    Caption = '...'
    Enabled = False
    TabOrder = 3
    OnClick = btnhelpClick
  end
  object txtdesc: TcxTextEdit
    Left = 77
    Top = 12
    TabOrder = 4
    Width = 201
  end
  object btnedit: TcxButton
    Left = 184
    Top = 111
    Width = 84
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
    TabOrder = 5
    OnClick = btneditClick
  end
  object chkall: TCheckBox
    Left = 312
    Top = 14
    Width = 49
    Height = 17
    Caption = 'All'
    Checked = True
    Font.Charset = ANSI_CHARSET
    Font.Color = clWindowText
    Font.Height = -15
    Font.Name = 'Times New Roman'
    Font.Style = [fsBold]
    ParentFont = False
    State = cbChecked
    TabOrder = 6
    OnClick = chkallClick
  end
  object FDQuery1: TFDQuery
    Connection = dm.cnnFB
    Left = 72
    Top = 96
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
    Left = 320
    Top = 72
  end
  object frxRep: TfrxReport
    Version = '6.9.3'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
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
    Left = 352
    Top = 32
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
  object frxXLSXExport1: TfrxXLSXExport
    UseFileCache = True
    ShowProgress = True
    OverwritePrompt = False
    DataOnly = False
    ChunkSize = 0
    OpenAfterExport = False
    PictureType = gpPNG
    Left = 376
    Top = 72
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
    Left = 400
    Top = 40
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
    Left = 96
    Top = 144
  end
  object qry1: TFDQuery
    Connection = dm.cnnFB
    SQL.Strings = (
      
        'SELECT d.REGION,r.RGDESC,d.BRANCH,br.BRDESC,SUM(d.AMOUNT) amount' +
        ' ,Extract(MONTH from d.DEPDATE) mth ,'
      '0.0 subt180,0.0 subt150,'
      '0.0 subt120,0.0 subt90,0.0 subt60,0.0 subt30,0.0 subt,0.0 total'
      ' from deposit d '
      'left JOIN region r on r.RGCODE=d.REGION'
      'LEFT JOIN branch br on br.BRCODE=d.BRANCH'
      
        ' WHERE d.DEPDATE BETWEEN  DATEADD(-150 day to :dfrom)  and :dfro' +
        'm'
      
        ' GROUP BY d.REGION,r.RGDESC,d.BRANCH,br.BRDESC,extract(MONTH fro' +
        'm d.DEPDATE) '
      ' ORDER BY d.REGION')
    Left = 152
    Top = 144
    ParamData = <
      item
        Name = 'DFROM'
        DataType = ftDateTime
        ParamType = ptInput
        Value = Null
      end>
  end
  object tbldata: TFDMemTable
    FetchOptions.AssignedValues = [evMode]
    FetchOptions.Mode = fmAll
    ResourceOptions.AssignedValues = [rvSilentMode]
    ResourceOptions.SilentMode = True
    UpdateOptions.AssignedValues = [uvCheckRequired, uvAutoCommitUpdates]
    UpdateOptions.CheckRequired = False
    UpdateOptions.AutoCommitUpdates = True
    Left = 40
    Top = 144
  end
  object frxDBDataset2: TfrxDBDataset
    UserName = 'dscompanies'
    CloseDataSource = False
    DataSet = qrycomp
    BCDToCurrency = False
    Left = 208
    Top = 144
  end
  object qrycomp: TFDQuery
    Connection = dm.cnnFB
    SQL.Strings = (
      'SELECT d.*, c.CODESC  from deposit d'
      'LEFT JOIN company c on c.COCODE=d.company '
      
        'where extract(YEAR from d.DEPDATE)=:year and extract(month from ' +
        'd.DEPDATE)=:mth'
      'order by c.CODESC,d.DEPDATE')
    Left = 272
    Top = 144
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
  object frxDBDataset3: TfrxDBDataset
    UserName = 'dsregions'
    CloseDataSource = False
    FieldAliases.Strings = (
      'ID=ID'
      'COMPANY=COMPANY'
      'BRANCH=BRANCH'
      'REGION=REGION'
      'COUNCIL=COUNCIL'
      'MONTHD=MONTHD'
      'YEARD=YEARD'
      'PAGED=PAGED'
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
      'DEPDATE=DEPDATE'
      'RGDESC=RGDESC')
    DataSet = qryregion
    BCDToCurrency = False
    Left = 328
    Top = 144
  end
  object qryregion: TFDQuery
    Connection = dm.cnnFB
    SQL.Strings = (
      'SELECT d.*, r.RGDESC  from deposit d'
      'LEFT JOIN region r on r.RGCODE=d.REGION '
      
        'where extract(YEAR from d.DEPDATE)=:year and extract(month from ' +
        'd.DEPDATE)=:mth'
      'Order by r.RGDESC, d.DEPDATE'
      '')
    Left = 384
    Top = 144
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
    FieldAliases.Strings = (
      'ID=ID'
      'COMPANY=COMPANY'
      'BRANCH=BRANCH'
      'REGION=REGION'
      'COUNCIL=COUNCIL'
      'MONTHD=MONTHD'
      'YEARD=YEARD'
      'PAGED=PAGED'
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
      'DEPDATE=DEPDATE'
      'BRDESC=BRDESC')
    DataSet = qrybranch
    BCDToCurrency = False
    Left = 432
    Top = 144
  end
  object qrybranch: TFDQuery
    Connection = dm.cnnFB
    SQL.Strings = (
      'SELECT d.*, br.BRDESC from deposit d'
      'LEFT JOIN branch br on br.BRCODE=d.BRANCH '
      
        'where Extract(year from d.DEPDATE)=:year and extract(month from ' +
        'd.DEPDATE)=:mth'
      'order by br.BRDESC,d.DEPDATE'
      '')
    Left = 488
    Top = 144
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
      'MONTHD=MONTHD'
      'YEARD=YEARD'
      'PAGED=PAGED'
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
      'DEPDATE=DEPDATE'
      'SCDESC=SCDESC')
    DataSet = qryscheme
    BCDToCurrency = False
    Left = 96
    Top = 32
  end
  object qryscheme: TFDQuery
    Connection = dm.cnnFB
    SQL.Strings = (
      'SELECT d.*, sc.SCDESC from deposit d'
      'LEFT JOIN scheme sc on sc.SCHEME=d.COSCHEME '
      
        'where extract(YEAR from d.DEPDATE)=:year and extract(month from ' +
        'd.DEPDATE)=:mth'
      'order by sc.SCDESC,d.DEPDATE'
      ''
      '')
    Left = 152
    Top = 32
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
