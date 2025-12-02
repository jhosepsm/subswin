object FrmPermisosRol: TFrmPermisosRol
  Left = 0
  Top = 0
  Anchors = [akLeft, akTop, akRight, akBottom]
  BorderIcons = [biSystemMenu]
  Caption = 'Rol Permits'
  ClientHeight = 405
  ClientWidth = 648
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  FormStyle = fsMDIChild
  OldCreateOrder = False
  Position = poDesktopCenter
  Visible = True
  OnClose = FormClose
  OnShow = FormShow
  DesignSize = (
    648
    405)
  PixelsPerInch = 96
  TextHeight = 13
  object sLabel3: TsLabel
    Left = 8
    Top = 8
    Width = 20
    Height = 16
    Caption = 'Rol'
    ParentFont = False
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Tahoma'
    Font.Style = [fsBold]
  end
  object cmbrol: TsComboBox
    Left = 8
    Top = 27
    Width = 81
    Height = 21
    Alignment = taLeftJustify
    VerticalAlignment = taAlignTop
    ItemIndex = -1
    TabOrder = 0
    OnChange = cmbrolChange
    Items.Strings = (
      'ADM'
      'Supervisor'
      'User')
  end
  object btnguardar: TsBitBtn
    Left = 8
    Top = 54
    Width = 75
    Height = 30
    Caption = 'Save'
    Glyph.Data = {
      36040000424D3604000000000000360000002800000010000000100000000100
      2000000000000004000000000000000000000000000000000000000000000908
      090F1F1916311914102C15100C2B25221F2B25221F2B17130F2B15100B2B1611
      0D2B17110D2B18120E2C1413122800000000000000000000000030292449855F
      46C997663EE9A1836AE6C7BFBCE7907568E7866962E7A9A09AE7ABA39DE7A39B
      94E79C948EE799928CE88B684FE4453023790000000000000000B6947BFFB77E
      53FFAD6C3FFFC3A186FFE2DFDFFF5B2413FF4F1806FFB7ACA8FFD3D6D6FFC1C1
      C0FFB7B8B7FFB1B4B5FFA87C5CFF8D5935FF4431267B00000000B39178FFB87F
      52FFAE6E42FFC3A185FFE7E2E2FF69321EFF5F250FFFC0B2AFFFD8D8D8FFC7C4
      C4FFBEBBBBFFB7B9B7FFA67F60FF966038FF8D5F3BFF5641369FB6947BFFBA81
      56FFB17142FFC19E83FFFFFFFFFFE5DFDFFFD9D3D2FFE5E7E9FFDBDEE1FFD2D3
      D5FFC9C9CDFFC2C6CAFFAA8361FF99613BFF96613DFF936D58FAB6957BFFBD82
      59FFB57A4AFFB5845DFFCEB9A7FFD6C1AFFFD2BCAAFFC8AF9CFFC2AA95FFBFA6
      92FFBCA18DFFBB9E89FFA77650FF9C663DFF98623FFF8F6956EEB6957AFFBE86
      59FFBA7D52FFB87A4CFFAD703EFFAB6D3CFFAA6B3DFFAA6D3DFFA76D3CFFA66A
      3CFFA6683CFFA2663AFFA16941FFA06A42FF98643FFF83644FE5B8977BFFC088
      59FFBD8053FFBC7F51FFB87D50FFB77B4EFFB5784EFFB2774BFFAF7549FFAD74
      4AFFAC7248FFA86F46FFA46B44FFA36C44FF9A6640FF896A54EAB8967AFFC58A
      5CFFBC7F52FFB68156FFB48058FFB37F56FFB27E57FFAF7B55FFAE7B53FFAD7A
      54FFAB7853FFAA7651FFA9744FFFA87047FF9D6842FF856550E4B9977CFFC788
      55FFC09676FFDFD4CAFFDAC7B9FFD5C2B4FFD0BEADFFCCB8A8FFC8B2A3FFC5AE
      9EFFC1A996FFBCA392FFB3A097FFAE815FFFA0683FFF94725CF3B8977CFFC888
      53FFCBA389FFEFD6CAFFE7BFA1FFE4BDA1FFE1BA9CFFDDB697FFDAB292FFD8AD
      8CFFD9A987FFD5A47FFFC6A894FFB0866AFFA46A40FF805E48DBBB9A7CFFCB8B
      57FFCEA687FFEBE0D3FFE7C9B3FFE2C5B0FFDEC1ABFFDBBDA5FFD9B99FFFD5B5
      99FFD2B093FFCCAC8CFFC1AD99FFB48868FFA76D43FF8F6C56EDB99A7AFFCD8C
      57FFD3AB8AFFF1E2D8FFE7CCB4FFE3C9B3FFDFC4ADFFDEBFA9FFDEB9A4FFD9B6
      9EFFD4B297FFCFAC8FFFC9AFA0FFB68A6DFFA96E44FF765440CFBD997AFFD08C
      57FFD4AF8FFFEFDDD1FFE7C4AAFFE4C3AAFFE3BFA4FFDFBC9EFFDDB897FFDAB3
      93FFDAAF8FFFD6AA86FFC8B19DFFB78D6FFFA86F44FF936E5AF57B6959ACC990
      63F9D5B08FFFF5EEEAFFEDE0D6FFE8DCD1FFE6D5C9FFE1D0C3FFDBC9BCFFD6C2
      B6FFD3BDB1FFCCB6AAFFC4B8AEFFB88C6FFFA26D47F64332287B000000005D4C
      4288917965D17F7971B97E7A72BA8B827BC97D736DBB867C73C87A7266BE7B72
      69C2726961BB756D63C36B645BBB7D6046CA4B392D7A00000000}
    TabOrder = 1
    OnClick = btnguardarClick
  end
  object btncerrar: TsBitBtn
    Left = 8
    Top = 90
    Width = 75
    Height = 30
    Caption = 'Close'
    Glyph.Data = {
      36040000424D3604000000000000360000002800000010000000100000000100
      2000000000000004000000000000000000000000000000000000000000000000
      0000000000000000000000000000141453571B1BC3CE0F0EF0FF1110F0FF2121
      C3CD1111474A0000000000000000000000000000000000000000000000000000
      000000000000080823250909A5AF0606F0FF0605F0FF0302E3F10504E5F30605
      F0FF0706F0FF0E0DA3AC08081C1E000000000000000000000000000000000000
      00000C0C41450706EFFE0505F0FF0F0F838B0A0A2D2F03030A0B05050D0E0A0A
      30330A0A878F0403F0FF0908E7F50A0A33360000000000000000000000000808
      1E200807EDFC0B0BD8E51010373A000000000000000000000000000000000000
      0000000000000E0E32340403DAE80908E4F2060615160000000000000000100F
      AAB40201ECFB1010292B0909CDDA0D0C8C940000000000000000000000000000
      00000F0F767D0808BCC811113E410302F0FF0F0E98A100000000101041450605
      F0FF0C0B80870D0D16170604F0FF0403F0FF0E0E4D5100000000000000000A0A
      1F200908EAF80000F0FF06062B2D0D0D90980504EBFA0A0A27291111B0BA0505
      F0FF0B0B2E30000000000C0CC6D20000F0FF0707E7F507072123000000000F0F
      C3CE0000F0FF0C0CE4F205050B0B090936390504F0FF11118F971A19F1FF0707
      E9F808080F1000000000090924260707E4F20000F0FF0909CCD911109FA80000
      F0FF0303F0FF0D0D5256000000000404181A0303F0FF201FDCE81817EBFA0707
      EBFA0808111200000000000000000B0B373A0706DBE90000F0FF0000F0FF0302
      EDFC0E0E7F86000000000000000005051A1C0403F0FF2423DDE90F0FA4AD0605
      F0FF0E0E373A0000000000000000050505050E0DB9C40000F0FF0000F0FF0707
      E1EF0707121300000000000000000B0B464A0605F0FF15158C930C0C33360504
      EEFD0E0D97A0000000000C0C63690908D8E60000F0FF0403F0FF0605F0FF0000
      F0FF0A0AD9E70C0C363900000000100FA2AB0605F0FF0A0A1F21000000000C0B
      99A20201F0FF16164A4E0B0AD8E60101F0FF0909E5F30C0C565B0C0C373A0807
      E0EE0000F0FF0808F0FF0908656B080822240D0D555A00000000000000000606
      14150909E3F10606DFED13134D51111140430505090900000000000000000404
      11120D0CC2CE0000F0FF0201F0FF0A0AAFB90506111200000000000000000000
      000008082C2E0808E2F00403F0FF09098D9509093C3F07071E2006061E200B0B
      3D400B0B1B1C0D0D838B0707E9F80B0AEFFD0C0C434700000000000000000000
      000000000000070715160E0E929B0606E8F70605F0FF0504F0FF0404F0FF0606
      F0FF1212C2CD000000000707141507070E0E0000000000000000000000000000
      00000000000000000000000000000D0D2B2D1B1B969F2726E1ED2221D7E41D1D
      929A0C0C32340000000000000000000000000000000000000000}
    TabOrder = 2
    Visible = False
    OnClick = btncerrarClick
  end
  object gridop: TcxGrid
    Left = 96
    Top = 1
    Width = 547
    Height = 402
    Anchors = [akLeft, akTop, akRight, akBottom]
    TabOrder = 3
    object tblview1: TcxGridDBTableView
      Navigator.Buttons.CustomButtons = <>
      DataController.DataSource = ds
      DataController.Summary.DefaultGroupSummaryItems = <>
      DataController.Summary.FooterSummaryItems = <>
      DataController.Summary.SummaryGroups = <>
      FilterRow.Visible = True
      OptionsView.Footer = True
      OptionsView.GroupByBox = False
      OptionsView.Indicator = True
      object tblview1Column1: TcxGridDBColumn
        DataBinding.FieldName = 'id'
        Visible = False
        HeaderAlignmentHorz = taCenter
      end
      object tblview1Column4: TcxGridDBColumn
        Caption = 'Group'
        DataBinding.FieldName = 'GRUPO'
        GroupIndex = 0
        HeaderAlignmentHorz = taCenter
        Options.Editing = False
        Width = 85
      end
      object tblview1Column2: TcxGridDBColumn
        Caption = 'Nombre'
        DataBinding.FieldName = 'nombre'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 85
      end
      object tblview1Column3: TcxGridDBColumn
        Caption = 'Description'
        DataBinding.FieldName = 'DESCRIPCION'
        HeaderAlignmentHorz = taCenter
        Options.Editing = False
        Width = 122
      end
      object tblview1Column5: TcxGridDBColumn
        Caption = 'Active'
        DataBinding.FieldName = 'ACTIVO'
        PropertiesClassName = 'TcxCheckBoxProperties'
        Properties.ValueChecked = '1'
        Properties.ValueUnchecked = '0'
        HeaderAlignmentHorz = taCenter
        Width = 49
      end
      object tblview1Column6: TcxGridDBColumn
        Caption = 'New'
        DataBinding.FieldName = 'NUEVO'
        RepositoryItem = repocheck1
        HeaderAlignmentHorz = taCenter
        Width = 37
      end
      object tblview1Column7: TcxGridDBColumn
        Caption = 'Edit'
        DataBinding.FieldName = 'EDITAR'
        RepositoryItem = repocheck1
        HeaderAlignmentHorz = taCenter
      end
      object tblview1Column8: TcxGridDBColumn
        Caption = 'Del/Anul'
        DataBinding.FieldName = 'ELIM'
        RepositoryItem = repocheck1
        HeaderAlignmentHorz = taCenter
        Width = 58
      end
      object tblview1Column9: TcxGridDBColumn
        Caption = 'Print'
        DataBinding.FieldName = 'IMPRI'
        RepositoryItem = repocheck1
        HeaderAlignmentHorz = taCenter
        Width = 49
      end
    end
    object gridopLevel1: TcxGridLevel
      GridView = tblview1
    end
  end
  object ds: TDataSource
    DataSet = qry
    Left = 288
    Top = 128
  end
  object qry: TFDQuery
    Connection = dm.cnnFB
    SQL.Strings = (
      
        'Select s.*, '#39'1'#39' Activo,'#39'1'#39' Nuevo , '#39'1'#39' Editar, '#39'1'#39' Elim,'#39'1'#39' Impr' +
        'i '
      'from sys_opciones s'
      'order by grupo, descripcion')
    Left = 344
    Top = 168
    object qryID: TIntegerField
      FieldName = 'ID'
      Origin = 'ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object qryNOMBRE: TWideStringField
      FieldName = 'NOMBRE'
      Origin = 'NOMBRE'
      Size = 50
    end
    object qryDESCRIPCION: TWideStringField
      FieldName = 'DESCRIPCION'
      Origin = 'DESCRIPCION'
      Size = 80
    end
    object qryGRUPO: TWideStringField
      FieldName = 'GRUPO'
      Origin = 'GRUPO'
      Size = 50
    end
    object qryACTIVO: TWideStringField
      AutoGenerateValue = arDefault
      FieldKind = fkInternalCalc
      FieldName = 'ACTIVO'
      Origin = 'ACTIVO'
      ProviderFlags = []
      FixedChar = True
      Size = 1
    end
    object qryNUEVO: TWideStringField
      AutoGenerateValue = arDefault
      FieldKind = fkInternalCalc
      FieldName = 'NUEVO'
      Origin = 'NUEVO'
      ProviderFlags = []
      FixedChar = True
      Size = 1
    end
    object qryEDITAR: TWideStringField
      AutoGenerateValue = arDefault
      FieldKind = fkInternalCalc
      FieldName = 'EDITAR'
      Origin = 'EDITAR'
      ProviderFlags = []
      FixedChar = True
      Size = 1
    end
    object qryELIM: TWideStringField
      AutoGenerateValue = arDefault
      FieldKind = fkInternalCalc
      FieldName = 'ELIM'
      Origin = 'ELIM'
      ProviderFlags = []
      FixedChar = True
      Size = 1
    end
    object qryIMPRI: TWideStringField
      AutoGenerateValue = arDefault
      FieldKind = fkInternalCalc
      FieldName = 'IMPRI'
      Origin = 'IMPRI'
      ProviderFlags = []
      FixedChar = True
      Size = 1
    end
  end
  object cxEditRepository1: TcxEditRepository
    Left = 32
    Top = 136
    PixelsPerInch = 96
    object repocheck1: TcxEditRepositoryCheckBoxItem
      Properties.ValueChecked = '1'
      Properties.ValueUnchecked = '0'
    end
  end
end
