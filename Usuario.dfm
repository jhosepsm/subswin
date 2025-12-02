object FrmUsuario: TFrmUsuario
  Left = 0
  Top = 0
  ActiveControl = enombres
  BorderIcons = [biSystemMenu]
  Caption = 'User'
  ClientHeight = 391
  ClientWidth = 823
  Color = clBtnFace
  Constraints.MaxHeight = 430
  Constraints.MaxWidth = 839
  Constraints.MinHeight = 430
  Constraints.MinWidth = 839
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  Position = poDesktopCenter
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object sLabel3: TsLabel
    Left = 24
    Top = 110
    Width = 24
    Height = 13
    Caption = 'Email'
  end
  object sLabel4: TsLabel
    Left = 23
    Top = 83
    Width = 24
    Height = 13
    Caption = 'Mobil'
  end
  object sLabel6: TsLabel
    Left = 23
    Top = 29
    Width = 51
    Height = 13
    Caption = 'First Name'
  end
  object sLabel7: TsLabel
    Left = 23
    Top = 56
    Width = 50
    Height = 13
    Caption = 'Last Name'
  end
  object sLabel8: TsLabel
    Left = 318
    Top = 8
    Width = 49
    Height = 16
    Caption = 'Permits'
    ParentFont = False
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Tahoma'
    Font.Style = [fsBold]
  end
  object email: TsEdit
    Left = 100
    Top = 107
    Width = 212
    Height = 21
    Color = clWhite
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clBlack
    Font.Height = -11
    Font.Name = 'Tahoma'
    Font.Style = []
    MaxLength = 80
    ParentFont = False
    TabOrder = 3
  end
  object emobil: TsEdit
    Left = 100
    Top = 80
    Width = 121
    Height = 21
    Color = clWhite
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clBlack
    Font.Height = -11
    Font.Name = 'Tahoma'
    Font.Style = []
    MaxLength = 15
    ParentFont = False
    TabOrder = 2
  end
  object btnsave: TsBitBtn
    Left = 24
    Top = 355
    Width = 73
    Height = 28
    Caption = 'OK'
    Glyph.Data = {
      36090000424D3609000000000000360000002800000018000000180000000100
      2000000000000009000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000017171717BCAFAFFF6861669F000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000756E68A86C6841FF776C56FF59535A7F0000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000003835383B696348DE38A83DFF427C28FF7D695FFF5854
      5779000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000020202025248447C668246FF21EF83FF2BE57FFF4A6B1EFF8174
      69FF57555C720000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000242324269B9679FD349D3CFF32FFADFF25FFB0FF34D66DFF4366
      1AFF847E75FF59575E6900000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000009020215567833FF3FE181FF46FFB9FF3FFFAFFF35FFAFFF3CD3
      68FF406418FF918C85FF514D545F000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000005B5D41B33D9C3DFF5AFFB8FF5AFFBEFF52FFB4FF48FFB4FF3EFF
      B5FF3BCC61FF3E6315FF9C9791FF54535A5D0000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00001918191E4A752FF54FD679FF74FFD2FF6DFFC9FF64FFC5FF57FEB8FF4CFF
      B7FF3FFFB5FF3CBF54FF416317FFA6A3A0FF5352535300000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00005A6147AA469E42FF74F9BDFF89FFDBFF4FDC83FF55E48EFF6AFFCCFF5BFE
      BEFF4AFFB6FF43FFB1FF3CBB4DFF41641AFFADA7A8FB00000000000000000000
      0000000000000000000000000000000000000000000000000000000000003532
      3339527C37E24FC96EFF9FFFECFF5CE089FF32801BFF378523FF4AD476FF67FF
      C2FF5EFFBEFF47FFB9FF3EFFB1FF3AB441FF426723FA4342407A000000000000
      0000000000000000000000000000000000000000000000000000040404044348
      38764B9C3CFF89FDCAFF69E99BFF389228FF596548AD2A342067548D3DFF41B9
      4DFF5CF8ADFF59FFC4FF3FFFB8FF40FFA8FF36AF36FF537637FF494548750000
      00000000000000000000000000000000000000000000000000000D0D0D0D83A9
      6EFF41C563FF6BF4A7FF32972AFF657A54CD0404040400000000565A50793861
      21C239A337FF4AEB8EFF50FFC2FF32FFB4FF3EF9A2FF36A42AFF55763FFF4944
      4C6B00000000000000000000000000000000000000000000000075796CA4419E
      3DFF4CEB87FF37A434FF627851CB0C0C0C0C0000000000000000000000000000
      0000567047BA3D962BFF42D365FF46FFB4FF1FFFB1FF39F99CFF2EA125FF5F7D
      50FF433F46610000000000000000000000000000000000000000629656FF2CB4
      31FF3AB33FFF587E49D40E0D0E0F000000000000000000000000000000000000
      00000808080888937EC0468D2EF73ABC47FF3FF79DFF1DFFB6FF33F797FF2A9B
      1AFF678559FF4B424E5F00000000000000000000000000000000678C64CC51A8
      4DFF629356DE130F121300000000000000000000000000000000000000000000
      0000000000000000000020221E2F649753EE3CA937FF38E97FFF22FFB8FF31F0
      91FF22950FFF728B67FF4B3F4C53000000000000000000000000000000007072
      707F1B1A1B1B0000000000000000000000000000000000000000000000000000
      00000000000000000000000000003535353534542E87379C24FF31D35BFF37FF
      C2FF40F093FF199008FF82987CFF433A444B0000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000045514171529F3FFC28BC
      34FF49FDB6FF48EF92FF15910BFF8B9E88FB463C474700000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000000000000A0A090F326B
      24B22FAE30FF46EB8AFF47EB7EFF199013FF9CA69AFB42404449000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00006D9168BE43AD39FF33D55CFF37DC56FF289225FFBAB8BCFF000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000005050505373F3651459C3DE521BE2EFF3BB13CFF4246416B000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000002828272E70B567FF224B1F7200000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000}
    TabOrder = 5
    OnClick = btnsaveClick
  end
  object sBitBtn2: TsBitBtn
    Left = 103
    Top = 355
    Width = 75
    Height = 28
    Caption = 'Cancel'
    Glyph.Data = {
      36090000424D3609000000000000360000002800000018000000180000000100
      2000000000000009000000000000000000000000000000000000000000000000
      00000909070AB2B4B6E7939197CD030300030000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000001A19
      191B83859BBB919DE0FF7783DAFF565778A70000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000003E3D
      485A9BA1E1FF8B9AFFFF617AFFFF495BD6FF87858DB606060606000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000063646D785C5B728C000000000000000000000000000000002325
      3D527A86E5FF6475F5FF4058F8FF1533EDFF9FA2CEFF0C0C090C000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000B0B0A0B5458BADE8180CEFF000000000000000000000000000000001E1F
      42525B62E0FF3E4CE7FF1B2FEAFF0318E7FF8D94C5F90B0B070B000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00003C3C5D6D353CD5FF595C7F9600000000000000000000000000000000292B
      41534C4ED6FF1319D9FF0615DEFF000CDFFF7477B4F800000000000000000000
      0000000000000000000000000000000000000000000000000000000000000D0E
      0E14191FA5C7393AD0FF00000000000000000000000000000000000000004849
      474C676AD2FF0001D1FF0308D4FF000CDCFF222BC4FD737478A5000000000000
      0000000000000000000000000000000000000000000000000000161615166C74
      BBDD0815D8FF9496CCF00F0F0D0F000000000000000000000000000000000000
      00002C2B576D0808BCF20000CEFF0409D1FF0206D8FF3C40A3E213130F190000
      00000000000000000000000000000000000000000000000000008C90ABC51625
      E1FF4E58DBFF3D3C3B4A00000000000000000000000000000000000000000000
      000000000000595AB3DE0303C9FF0101CDFF0000D1FF0F10CDFF70709AD71A1A
      131A000000000000000000000000000000000000000024232F421E31C4E71228
      EAFF797BA2C71E1E1C1E00000000000000000000000000000000000000000000
      00000000000034343338514FCAF90202C9FF0000CBFF0000D4FF2024C2FFADAD
      B0E10505050500000000000000000000000032312F434B58CDF60322F8FF3B4A
      B3DB0A0A070E0000000000000000000000000000000000000000000000000000
      0000000000000000000024222D37403CBEEF0403CAFF0302CAFF0000CEFF4241
      BAFF31312D430000000000000000343530415A65CBFE001BF6FF2C43E2FF6164
      7292000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000001E1C2D373C3CC3F10000CAFF0302CBFF0000
      C9FF5D5FB6FD3436273625282836575DC7FD000DE5FF0719E3FF2C326F920000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000001919242C4643C4F40303CAFF0000
      CEFF0608C8FF5657A6EF383BB5EF0002D8FF0000DBFF6162CCFF1C1C161C0000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000252429304F4EBAE11010
      CCFF0000C9FF0101C9FF0000CBFF0000D0FF2626BBEF3A3A465F020202020000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000058584D58595D
      CAFF0000CAFF0001CDFF0000CDFF1819C4FF575B78A500000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000016161B254245ABD81517
      D1FF0206D1FF0004D1FF0000CFFF0809C7FF676AA8EA494A3E52000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000002524222D60629CC02331CFF4020EDCFF000C
      DAFF0002D9FF171BCFFF3C3ECCFF0000CDFF0000C7FF6262BAFD404138500000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000004E4D48545C5E7B976977DEFF122BEBFF0720EEFF081FE5FF000D
      E4FF1618D7FF8E91C1E77D7D7F926767D8FF0F0FCDFF0000CEFF5857BBFF2E2F
      324F000000000000000000000000000000000000000000000000000000000000
      0000403F5166999FDDFF6474EDFF3654FEFF2D4BFBFF1C37F3FF0821F0FF1725
      DFFF9699C8E926262326000000003F3F3B3F2F2E69843437D3FF181BD7FF4644
      C0FF717383B02A2A232A000000000000000000000000000000002D2D353F9EA0
      C9E6989FEEFF8897FCFF7589FEFF6277FCFF455FFDFF2040FBFF2F45E1FB191C
      405011111011000000000000000000000000000000005F5C74825151BADB4042
      DDFF5152CFFF8889B5F1222321320C0C0B0C0000000000000000C5C3E2FFBFC2
      F6FFBBC1FFFFA1AAFFFF8D9CFFFF7385FFFF5E71F4FF6E7DE2FF2A2D41500000
      000000000000000000000000000000000000000000000000000000000000686A
      9BB67E7FE0FF5A5DDAFF8180CBFF818198C753544F62000000004A4A4D556E6D
      808CC5C5F3FFB2B9FDFF9CA3FAFF959BEEFF42466E7D3333323E000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000045444A558D8DBDD39595E4FF7F7FD3FF979ACAFF767890B8000000000000
      0000818090A5B0AEE0FFB0AFE0FF73747B8C0000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000121212123F3F4147C9CAE8FF818ACFFF7977C6FF000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000}
    TabOrder = 6
    OnClick = sBitBtn2Click
  end
  object enombres: TsEdit
    Left = 100
    Top = 26
    Width = 165
    Height = 21
    CharCase = ecUpperCase
    Color = clWhite
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clBlack
    Font.Height = -11
    Font.Name = 'Tahoma'
    Font.Style = []
    MaxLength = 15
    ParentFont = False
    TabOrder = 0
  end
  object eapellido: TsEdit
    Left = 100
    Top = 53
    Width = 165
    Height = 21
    CharCase = ecUpperCase
    Color = clWhite
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clBlack
    Font.Height = -11
    Font.Name = 'Tahoma'
    Font.Style = []
    MaxLength = 15
    ParentFont = False
    TabOrder = 1
  end
  object sGroupBox1: TsGroupBox
    Left = 8
    Top = 129
    Width = 304
    Height = 104
    Caption = 'Access'
    TabOrder = 4
    object sLabel1: TsLabel
      Left = 16
      Top = 23
      Width = 25
      Height = 13
      Caption = 'Login'
    end
    object sLabel2: TsLabel
      Left = 15
      Top = 50
      Width = 46
      Height = 13
      Caption = 'Password'
    end
    object sLabel5: TsLabel
      Left = 15
      Top = 76
      Width = 15
      Height = 13
      Caption = 'Rol'
    end
    object eUserName: TsEdit
      Left = 92
      Top = 20
      Width = 121
      Height = 21
      CharCase = ecUpperCase
      Color = clWhite
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      MaxLength = 19
      ParentFont = False
      TabOrder = 0
    end
    object epass: TsEdit
      Left = 92
      Top = 47
      Width = 121
      Height = 21
      Color = clWhite
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      MaxLength = 15
      ParentFont = False
      PasswordChar = '*'
      ReadOnly = True
      TabOrder = 1
      Text = '12345'
    end
    object cmbrole: TsComboBox
      Left = 92
      Top = 74
      Width = 121
      Height = 21
      Alignment = taLeftJustify
      VerticalAlignment = taAlignTop
      Color = clWhite
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ItemIndex = -1
      ParentFont = False
      TabOrder = 2
      OnChange = cmbroleChange
      Items.Strings = (
        'ADM'
        'Supervisor'
        'User')
    end
    object chkactive: TsCheckBox
      Left = 231
      Top = 22
      Width = 58
      Height = 17
      Caption = 'Active'
      Checked = True
      State = cbChecked
      TabOrder = 3
      ImgChecked = 0
      ImgUnchecked = 0
    end
  end
  object gridop: TcxGrid
    Left = 318
    Top = 26
    Width = 502
    Height = 364
    TabOrder = 7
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
        Width = 25
      end
      object tblview1Column8: TcxGridDBColumn
        Caption = 'Del/Anull'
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
  object FDQry1: TFDQuery
    Connection = dm.cnnFB
    SQL.Strings = (
      'select * from usuarios where usr_id=:id')
    Left = 231
    Top = 40
    ParamData = <
      item
        Name = 'ID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object FDQry2: TFDQuery
    Connection = dm.cnnFB
    SQL.Strings = (
      'insert into usuarios(USR_LOGIN,USR_PASS,'
      '  USR_NOMBRE,USR_APELLIDO,USR_CELULAR,USR_ACTIVO,'
      '  USR_EMAIL,USR_ROL,USR_FREG)'
      'VALUES(:USR_LOGIN,:USR_PASS,'
      '  :USR_NOMBRE,:USR_APELLIDO,:USR_CELULAR,:USR_ACTIVO,'
      '  :USR_EMAIL,:USR_ROL,:USR_FREG);'
      ''
      '')
    Left = 271
    Top = 16
    ParamData = <
      item
        Name = 'USR_LOGIN'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'USR_PASS'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'USR_NOMBRE'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'USR_APELLIDO'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'USR_CELULAR'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'USR_ACTIVO'
        DataType = ftSmallint
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'USR_EMAIL'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'USR_ROL'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'USR_FREG'
        DataType = ftDate
        ParamType = ptInput
        Value = Null
      end>
  end
  object FDQry3: TFDQuery
    Connection = dm.cnnFB
    SQL.Strings = (
      'UPDATE usuarios SET'
      '  USR_NOMBRE=:USR_NOMBRE,USR_APELLIDO=:USR_APELLIDO'
      '  ,USR_CELULAR=:USR_CELULAR,USR_ACTIVO=:USR_ACTIVO'
      '  ,USR_EMAIL=:USR_EMAIL,USR_ROL=:USR_ROL'
      'WHERE USR_ID=:ID;')
    Left = 127
    ParamData = <
      item
        Name = 'USR_NOMBRE'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'USR_APELLIDO'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'USR_CELULAR'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'USR_ACTIVO'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'USR_EMAIL'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'USR_ROL'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'ID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object FDQry4: TFDQuery
    Connection = dm.cnnFB
    SQL.Strings = (
      'update accusersn set role=:role,active=:active,'
      'email=:email, mobil=:mobil'
      'where usr_name=:usr')
    Left = 175
    ParamData = <
      item
        Name = 'ROLE'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'ACTIVE'
        ParamType = ptInput
      end
      item
        Name = 'EMAIL'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'MOBIL'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'USR'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end>
  end
  object FDQry5: TFDQuery
    Connection = dm.cnnFB
    SQL.Strings = (
      'update accusersn set role=:role,active=:active,'
      'email=:email, mobil=:mobil'
      'where usr_name=:usr')
    Left = 223
    Top = 8
    ParamData = <
      item
        Name = 'ROLE'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'ACTIVE'
        ParamType = ptInput
      end
      item
        Name = 'EMAIL'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'MOBIL'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'USR'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end>
  end
  object ds: TDataSource
    DataSet = qryper
    Left = 528
    Top = 80
  end
  object qryper: TFDQuery
    Connection = dm.cnnFB
    SQL.Strings = (
      
        'Select s.*, '#39'1'#39' Activo,'#39'1'#39' Nuevo , '#39'1'#39' Editar, '#39'1'#39' Elim,'#39'1'#39' Impr' +
        'i '
      'from sys_opciones s'
      'order by grupo, descripcion')
    Left = 584
    Top = 120
    object qryperID: TIntegerField
      FieldName = 'ID'
      Origin = 'ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object qryperNOMBRE: TWideStringField
      FieldName = 'NOMBRE'
      Origin = 'NOMBRE'
      Size = 50
    end
    object qryperDESCRIPCION: TWideStringField
      FieldName = 'DESCRIPCION'
      Origin = 'DESCRIPCION'
      Size = 80
    end
    object qryperGRUPO: TWideStringField
      FieldName = 'GRUPO'
      Origin = 'GRUPO'
      Size = 50
    end
    object qryperACTIVO: TWideStringField
      AutoGenerateValue = arDefault
      FieldKind = fkInternalCalc
      FieldName = 'ACTIVO'
      Origin = 'ACTIVO'
      ProviderFlags = []
      FixedChar = True
      Size = 1
    end
    object qryperNUEVO: TWideStringField
      AutoGenerateValue = arDefault
      FieldKind = fkInternalCalc
      FieldName = 'NUEVO'
      Origin = 'NUEVO'
      ProviderFlags = []
      FixedChar = True
      Size = 1
    end
    object qryperEDITAR: TWideStringField
      AutoGenerateValue = arDefault
      FieldKind = fkInternalCalc
      FieldName = 'EDITAR'
      Origin = 'EDITAR'
      ProviderFlags = []
      FixedChar = True
      Size = 1
    end
    object qryperELIM: TWideStringField
      AutoGenerateValue = arDefault
      FieldKind = fkInternalCalc
      FieldName = 'ELIM'
      Origin = 'ELIM'
      ProviderFlags = []
      FixedChar = True
      Size = 1
    end
    object qryperIMPRI: TWideStringField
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
    Left = 232
    Top = 208
    PixelsPerInch = 96
    object repocheck1: TcxEditRepositoryCheckBoxItem
      Properties.ValueChecked = '1'
      Properties.ValueUnchecked = '0'
    end
  end
end
