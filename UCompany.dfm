object Frmcompany: TFrmcompany
  Left = 0
  Top = 0
  BorderIcons = [biSystemMenu]
  Caption = 'Company'
  ClientHeight = 391
  ClientWidth = 541
  Color = clBtnFace
  Constraints.MaxHeight = 430
  Constraints.MaxWidth = 557
  Constraints.MinHeight = 430
  Constraints.MinWidth = 557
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
    Left = 159
    Top = 27
    Width = 27
    Height = 13
    Caption = 'Name'
  end
  object Label2: TLabel
    Left = 289
    Top = 55
    Width = 33
    Height = 13
    Caption = 'Branch'
  end
  object Label3: TLabel
    Left = 15
    Top = 55
    Width = 37
    Height = 13
    Caption = 'Scheme'
  end
  object Label14: TLabel
    Left = 15
    Top = 27
    Width = 25
    Height = 13
    Caption = 'Code'
  end
  object Label15: TLabel
    Left = 15
    Top = 81
    Width = 45
    Height = 13
    Caption = 'Category'
  end
  object Label9: TLabel
    Left = 15
    Top = 289
    Width = 31
    Height = 13
    Caption = 'Status'
  end
  object Label10: TLabel
    Left = 164
    Top = 290
    Width = 37
    Height = 13
    Caption = 'General'
  end
  object Label12: TLabel
    Left = 303
    Top = 290
    Width = 87
    Height = 13
    Caption = 'Bargaining Council'
  end
  object Label13: TLabel
    Left = 13
    Top = 316
    Width = 58
    Height = 30
    AutoSize = False
    Caption = 'Shop Steward'
    WordWrap = True
  end
  object Label16: TLabel
    Left = 218
    Top = 322
    Width = 42
    Height = 13
    Caption = 'Manager'
  end
  object Label18: TLabel
    Left = 289
    Top = 82
    Width = 33
    Height = 13
    Caption = 'Region'
  end
  object txtcompany: TcxTextEdit
    Left = 192
    Top = 22
    ParentFont = False
    Properties.CharCase = ecUpperCase
    Properties.MaxLength = 30
    Style.Font.Charset = ANSI_CHARSET
    Style.Font.Color = clWindowText
    Style.Font.Height = -13
    Style.Font.Name = 'Times New Roman'
    Style.Font.Style = [fsBold]
    Style.IsFontAssigned = True
    TabOrder = 1
    Width = 321
  end
  object btnhelpBranch: TsBitBtn
    Left = 513
    Top = 51
    Width = 26
    Height = 25
    Caption = '...'
    TabOrder = 3
    OnClick = btnhelpBranchClick
  end
  object btnsave: TsBitBtn
    Left = 357
    Top = 353
    Width = 75
    Height = 30
    Caption = 'Save'
    Glyph.Data = {
      36040000424D3604000000000000360000002800000010000000100000000100
      2000000000000004000000000000000000000000000000000000000000040000
      00130000001E0000002000000020000000200000002100000021000000210000
      002200000022000000220000002300000021000000160000000500000012281E
      16CB37291EFF463A31FFBD8150FFBC7E4DFFB97949FFB67646FFB37141FFB06D
      3DFFAD6839FFAB6535FF42362EFF3D3026FF241A13CE00000015000000193B2C
      21FF685C54FF483C34FFE8C28BFFE7C088FFE6BD85FFE5BB81FFE4B87CFFE3B5
      79FFE2B276FFE2B273FF443931FF51433AFF34261DFF0000001E000000183E2F
      24FF6C6057FF4A3F37FFD9B27DFFD8B07BFFD7AE77FFD7AB74FFD6A970FFD5A6
      6DFFD4A56AFFD4A268FF473B33FF5B4F47FF37291EFF0000001D000000164031
      26FF6F645CFF4C4038FFFFFFFFFFF7F1EBFFF7F0EBFFF7F0EBFFF7EFEBFFF6EF
      EAFFF6EFEAFFF6EFE9FF463B34FF5D5249FF3A2C21FF0000001B000000144434
      29FF73675FFF4F443CFFFFFFFFFFF8F2EDFFF8F1EDFFF7F1EDFFF7F0EDFFF8F1
      EBFFF7F0EBFFF7F0ECFF4A4037FF5F534BFF3D2E23FF00000019000000124637
      2CFF776B63FF50453DFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFF4E433BFF61544CFF403126FF0000001700000010493A
      2FFF796E66FF50453DFF61564EFF60564EFF60554DFF5F544CFF5E544CFF5E53
      4BFF5D524AFF5C5249FF5B5149FF61554DFF433429FF000000150000000E4C3D
      32FF7C706AFF674E44FF654B42FF634A41FF61473FFF5F473EFF5C443CFF5B43
      3AFF594139FF584038FF573F37FF63574FFF46362DFF000000130000000D4E3F
      35FF80746DFF6B5248FFF4ECE6FFE9DACEFFE9D8CDFFE9D8CCFFE9D8CBFFE8D7
      CAFFF3EAE2FFF3E9E2FF5A4139FF645850FF483A2FFF000000110000000B5142
      36FF827770FF70564DFFF9F5F2FFF4EAE4FFF1E6DEFFEBDCD2FFE9D9CCFF4E41
      3DFF60534CFFF3EAE3FF5D453CFF655951FF4C3D32FF0000000F000000095344
      39FF857A73FF755A50FFFAF6F3FFF5EDE7FFF4EDE6FFF4ECE6FFEFE2DAFF493D
      38FF5A4D46FFF4EBE4FF60483FFF655A52FF4F3F34FF0000000D000000075545
      3AFF887D76FF795E54FFFAF6F4FFF5EEE9FFF5EDE7FFF4EDE7FFF4ECE6FF473A
      36FF483D36FFE9D9CDFF644C43FF675A52FF514137FF0000000B000000065748
      3DFF898079FF7C6157FFFAF7F4FFFAF6F4FFFAF6F4FFFAF6F3FFFAF6F3FFFAF5
      F2FFF5EEE9FFF4ECE6FF695046FF82776FFF534439FF00000009000000034235
      2EC058493DFF7F645AFF998178FF967F75FF937A72FF8E786DFF8B7269FF866E
      64FF82695FFF7D645BFF6E544AFF56453BFF3F332BC200000005000000000000
      0002000000030000000400000004000000040000000400000005000000050000
      0005000000050000000500000006000000060000000400000001}
    TabOrder = 11
    OnClick = btnsaveClick
  end
  object sBitBtn2: TsBitBtn
    Left = 438
    Top = 351
    Width = 75
    Height = 30
    Caption = 'Close'
    Glyph.Data = {
      36040000424D3604000000000000360000002800000010000000100000000100
      2000000000000004000000000000000000000000000000000000000000030000
      0010000000190000001C0000001D0000001E0000001F00000021000000220000
      00230000002400000026000000270000002600000019000000060000000D1112
      78C61718A5FF1717A3FF1717A2FF1717A1FF17169FFF16179EFF16169DFF1516
      9CFF15169BFF151599FF141498FF151598FF0E0F6CD100000018000000101819
      A8FF5252CCFF3231C1FF2F2EBFFF2C2CBDFF2A2BBBFF2828B9FF2625B7FF2424
      B6FF2222B5FF2020B3FF1F1EB1FF1C1CAFFF141497FF000000220000000D1819
      A9FF5C5DD6FF3B3BCCFF3837CAFF2728BAFF2929BDFF3030C4FF2D2DC2FF2323
      B7FF1C1DB0FF2626BCFF2323BAFF1F1FB1FF141498FF000000210000000A1919
      ABFF6261D8FF3D3DCEFF2223B5FF5F5CB6FF4949B6FF2526B8FF2323B6FF4240
      AAFF6161BCFF1617A8FF2625BCFF2020B2FF151599FF0000001E00000007191A
      ACFF6666DBFF2F2FC2FF5E5AB2FFE2D8D0FFF7F5F7FF6464C1FF6362BEFFF2EE
      F1FFF9F7F7FF6563BDFF1C1DB0FF2221B4FF15159AFF0000001B000000061A1A
      ADFF6C6CDDFF3737C9FF4543AFFFD5C8BFFFE4DBD4FFF6F2F3FFEFE8E9FFEFE8
      E9FFF2EEF0FF4140A9FF2223B7FF2424B6FF15169CFF00000018000000051A1B
      AEFF6F6FDEFF4444D4FF3232C5FF5A55B2FFE0D6D0FFF4EEEDFFF1ECECFFEEE8
      E9FF6060BEFF2324B7FF2D2DC2FF2525B7FF16169DFF00000015000000031A1A
      B0FF7474E1FF4F4FD8FF4242CAFF5E5AB8FFF5EFEFFFF5F0EFFFF3EEEDFFF5F2
      F3FF6363C0FF3535BDFF3939C7FF2828B9FF16169EFF00000013000000022324
      B3FF9A9BEAFF6666D7FF4847B6FFE3DBD5FFF8F4F3FFF4EEEFFFE0D6D0FFE4DB
      D4FFF7F5F7FF4A4AB8FF5757C9FF6061CCFF1F20A4FF0000001100000001393B
      BDFFACACEEFF6161D3FF615EB8FFDACEC2FFE3DAD5FF5E5AB8FF5A56B2FFD5C8
      BFFFE1D8CFFF615EB7FF5454C6FF7878D5FF3737AEFF00000010000000004141
      BFFFB7B7F1FF9A9AEBFF4E4FCAFF5F5CB8FF4947B6FF6869D3FF6768D1FF4643
      B0FF5B57B1FF4545BFFF8D8EE1FF8989DBFF3C3DB1FF0000000E000000004647
      C2FFC2C1F3FFA7A7EEFFA6A6EDFF7273D7FF8182DDFFA2A3EAFFA2A1E9FF7E7E
      D9FF6C6DD1FF9E9EE6FF9C9CE5FF9898E0FF4343B5FF0000000C000000004B4D
      C4FFCCCCF6FFCACAF5FFC9C9F4FFC6C7F4FFC5C5F3FFC3C3F2FFC1C1F1FFBFBF
      F0FFBDBDEFFFBBBBEEFFB9B9EDFFB4B4E9FF494AB8FF0000000A000000003233
      90BD5253C6FF5252C6FF5252C5FF5252C5FF5252C4FF5252C2FF5152C2FF5252
      C1FF5152C0FF5051BFFF5151BEFF5050BDFF313187C200000006000000000000
      0000000000000000000000000000000000000000000100000001000000020000
      0003000000030000000400000005000000060000000400000001}
    TabOrder = 12
    OnClick = sBitBtn2Click
  end
  object txtcode: TcxTextEdit
    Left = 77
    Top = 22
    ParentFont = False
    Properties.MaxLength = 5
    Style.Font.Charset = ANSI_CHARSET
    Style.Font.Color = clWindowText
    Style.Font.Height = -12
    Style.Font.Name = 'Times New Roman'
    Style.Font.Style = [fsBold]
    Style.IsFontAssigned = True
    TabOrder = 0
    Width = 76
  end
  object cxGroupBox1: TcxGroupBox
    Left = 8
    Top = 105
    Caption = 'Address/Contact/Phone'
    TabOrder = 5
    Height = 175
    Width = 505
    object Label4: TLabel
      Left = 7
      Top = 20
      Width = 39
      Height = 13
      Caption = 'Address'
    end
    object Label5: TLabel
      Left = 279
      Top = 20
      Width = 46
      Height = 13
      Caption = 'PostCode'
    end
    object Label6: TLabel
      Left = 279
      Top = 43
      Width = 50
      Height = 13
      Caption = 'Telephone'
    end
    object Label7: TLabel
      Left = 279
      Top = 69
      Width = 18
      Height = 13
      Caption = 'Fax'
    end
    object Label8: TLabel
      Left = 279
      Top = 145
      Width = 38
      Height = 13
      Caption = 'Contact'
    end
    object Label11: TLabel
      Left = 279
      Top = 96
      Width = 33
      Height = 13
      Caption = 'Email 1'
    end
    object Label17: TLabel
      Left = 280
      Top = 121
      Width = 33
      Height = 13
      Caption = 'Email 2'
    end
    object memaddress: TcxMemo
      Left = 69
      Top = 16
      Properties.MaxLength = 30
      TabOrder = 0
      Height = 151
      Width = 204
    end
    object txtpostcode: TcxTextEdit
      Left = 348
      Top = 16
      Properties.MaxLength = 4
      TabOrder = 1
      Width = 61
    end
    object txtphone: TcxTextEdit
      Left = 349
      Top = 39
      Properties.MaxLength = 12
      TabOrder = 2
      Width = 102
    end
    object txtfax: TcxTextEdit
      Left = 348
      Top = 66
      Properties.MaxLength = 12
      TabOrder = 3
      Width = 102
    end
    object txtcontact: TcxTextEdit
      Left = 349
      Top = 145
      Properties.MaxLength = 25
      TabOrder = 4
      Width = 129
    end
    object txtemail1: TcxTextEdit
      Left = 348
      Top = 93
      Properties.MaxLength = 25
      TabOrder = 5
      Width = 152
    end
    object txtemail2: TcxTextEdit
      Left = 349
      Top = 118
      Properties.MaxLength = 25
      TabOrder = 6
      Width = 151
    end
  end
  object cmbstatus: TcxComboBox
    Left = 77
    Top = 286
    Properties.Items.Strings = (
      'OPEN'
      'CLOSE')
    TabOrder = 6
    Text = 'OPEN'
    Width = 76
  end
  object cmbgeneral: TcxComboBox
    Left = 218
    Top = 286
    Properties.Items.Strings = (
      'GEN'
      'BUR'
      'NMB'
      'LIQ')
    TabOrder = 7
    Width = 73
  end
  object cmbbargaCouncil: TcxComboBox
    Left = 400
    Top = 288
    Properties.Items.Strings = (
      'YES'
      'NO')
    TabOrder = 8
    Width = 73
  end
  object txtsteward: TcxTextEdit
    Left = 77
    Top = 319
    Properties.MaxLength = 30
    TabOrder = 9
    Width = 124
  end
  object txtmanager: TcxTextEdit
    Left = 266
    Top = 319
    Properties.MaxLength = 30
    TabOrder = 10
    Width = 129
  end
  object btnhelpSche: TsBitBtn
    Left = 243
    Top = 51
    Width = 26
    Height = 25
    Caption = '...'
    TabOrder = 2
    OnClick = btnhelpScheClick
  end
  object btnhelpCat: TsBitBtn
    Left = 243
    Top = 77
    Width = 26
    Height = 25
    Caption = '...'
    TabOrder = 4
    OnClick = btnhelpCatClick
  end
  object txtscheme: TcxTextEdit
    Left = 77
    Top = 51
    ParentFont = False
    Properties.MaxLength = 5
    Properties.UseNullString = True
    Style.Color = clAqua
    Style.Font.Charset = DEFAULT_CHARSET
    Style.Font.Color = clWindowText
    Style.Font.Height = -11
    Style.Font.Name = 'Tahoma'
    Style.Font.Style = [fsBold]
    Style.IsFontAssigned = True
    TabOrder = 13
    Width = 163
  end
  object txtbranch: TcxTextEdit
    Left = 328
    Top = 51
    ParentFont = False
    Properties.MaxLength = 5
    Properties.UseNullString = True
    Style.Color = clAqua
    Style.Font.Charset = DEFAULT_CHARSET
    Style.Font.Color = clWindowText
    Style.Font.Height = -11
    Style.Font.Name = 'Tahoma'
    Style.Font.Style = [fsBold]
    Style.IsFontAssigned = True
    TabOrder = 14
    Width = 185
  end
  object txtcateg: TcxTextEdit
    Left = 77
    Top = 77
    ParentFont = False
    Properties.MaxLength = 5
    Properties.UseNullString = True
    Style.Color = clAqua
    Style.Font.Charset = DEFAULT_CHARSET
    Style.Font.Color = clWindowText
    Style.Font.Height = -11
    Style.Font.Name = 'Tahoma'
    Style.Font.Style = [fsBold]
    Style.IsFontAssigned = True
    TabOrder = 15
    Width = 163
  end
  object txtregion: TcxTextEdit
    Left = 328
    Top = 78
    ParentFont = False
    Properties.MaxLength = 5
    Properties.UseNullString = True
    Style.Color = clAqua
    Style.Font.Charset = DEFAULT_CHARSET
    Style.Font.Color = clWindowText
    Style.Font.Height = -11
    Style.Font.Name = 'Tahoma'
    Style.Font.Style = [fsBold]
    Style.IsFontAssigned = True
    TabOrder = 16
    Width = 185
  end
  object qrySave: TFDQuery
    Connection = dm.cnnFB
    Left = 24
    Top = 151
  end
end
