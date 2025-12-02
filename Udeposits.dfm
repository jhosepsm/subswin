object FrmDeposits: TFrmDeposits
  Left = 0
  Top = 0
  Caption = 'Deposits'
  ClientHeight = 506
  ClientWidth = 785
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
  PixelsPerInch = 96
  TextHeight = 13
  object Label1: TLabel
    Left = 20
    Top = 21
    Width = 22
    Height = 13
    Caption = 'Year'
  end
  object Label2: TLabel
    Left = 148
    Top = 21
    Width = 30
    Height = 13
    Caption = 'Month'
  end
  object cmbyear: TcxComboBox
    Left = 48
    Top = 18
    Properties.DropDownListStyle = lsFixedList
    Properties.OnChange = cmbyearPropertiesChange
    TabOrder = 0
    Width = 81
  end
  object cmbmonth: TcxComboBox
    Left = 200
    Top = 18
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
    Properties.OnChange = cmbmonthPropertiesChange
    TabOrder = 1
    Width = 121
  end
  object cxGrid1: TcxGrid
    Left = 0
    Top = 58
    Width = 785
    Height = 448
    Align = alBottom
    Anchors = [akLeft, akTop, akRight, akBottom]
    TabOrder = 2
    OnExit = cxGrid1Exit
    ExplicitWidth = 718
    object tbldeposits: TcxGridDBTableView
      Navigator.Buttons.CustomButtons = <>
      OnCellClick = tbldepositsCellClick
      DataController.DataSource = ds
      DataController.Summary.DefaultGroupSummaryItems = <>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = '#0.00'
          Kind = skSum
          Column = tbldepositsColumn8
        end
        item
          Format = '#0.00'
          Kind = skSum
          Column = tbldepositsColumn9
        end
        item
          Format = '#0.00'
          Kind = skSum
          Column = tbldepositsColumn10
        end
        item
          Format = '#0.00'
          Kind = skSum
          Column = tbldepositsColumn11
        end
        item
          Format = 'N'#186' Deposits:  #0'
          Kind = skCount
          Column = tbldepositsColumn2
        end>
      DataController.Summary.SummaryGroups = <>
      Filtering.MRUItemsList = False
      Filtering.ColumnMRUItemsList = False
      FilterRow.Visible = True
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsData.Deleting = False
      OptionsView.ShowEditButtons = gsebAlways
      OptionsView.Footer = True
      OptionsView.GroupByBox = False
      OptionsView.Indicator = True
      OptionsView.IndicatorWidth = 20
      object tbldepositsColumn1: TcxGridDBColumn
        Caption = 'Code'
        DataBinding.FieldName = 'ID'
        Options.Editing = False
      end
      object tbldepositsColumn2: TcxGridDBColumn
        Caption = 'COMPANY'
        DataBinding.FieldName = 'COMPANY_DESC'
        Options.Editing = False
        Width = 86
      end
      object tbldepositsColumn3: TcxGridDBColumn
        DataBinding.FieldName = 'MONTH'
        Options.Editing = False
      end
      object tbldepositsColumn4: TcxGridDBColumn
        DataBinding.FieldName = 'YEAR'
        Options.Editing = False
      end
      object tbldepositsColumn5: TcxGridDBColumn
        Caption = 'Date'
        DataBinding.FieldName = 'DEPDATE'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.DisplayFormat = 'dd-MMM-yyyy'
        Options.Editing = False
      end
      object tbldepositsColumn8: TcxGridDBColumn
        DataBinding.FieldName = 'AMOUNT'
        Options.Editing = False
      end
      object tbldepositsColumn12: TcxGridDBColumn
        DataBinding.FieldName = 'MEMBERS'
        Options.Editing = False
      end
      object tbldepositsColumn9: TcxGridDBColumn
        DataBinding.FieldName = 'RANDFUND'
        Options.Editing = False
      end
      object tbldepositsColumn10: TcxGridDBColumn
        DataBinding.FieldName = 'CO_BURS'
        Options.Editing = False
      end
      object tbldepositsColumn11: TcxGridDBColumn
        DataBinding.FieldName = 'AGENCY'
        Options.Editing = False
      end
      object tbldepositsColumn7: TcxGridDBColumn
        Caption = 'Edit'
        RepositoryItem = cxEditRepository1ButtonItem1
        HeaderAlignmentHorz = taCenter
        Width = 39
      end
      object tbldepositsColumn6: TcxGridDBColumn
        Caption = 'Del'
        PropertiesClassName = 'TcxButtonEditProperties'
        Properties.Buttons = <
          item
            Default = True
            Glyph.SourceDPI = 96
            Glyph.Data = {
              89504E470D0A1A0A0000000D49484452000000100000001008060000001FF3FF
              6100000019744558745469746C650044656C6574653B52656D6F76653B4D696E
              7573EBA98F410000031A49444154785E7D925F4854591CC7BFE7DE3BA3B9EEBA
              0D3BDBE85A3AA5C16A85586DB4B49459490FBD444B62C63EB450ADECD243D4DA
              4345F4982804D58B0F1541FBB02C0B1995AD44160A8B59499A8330E3486AEA4E
              EBCC9D3F77EE3DE7F43BF78A8F9D3F1CB8E77EBE7C7E3F0E8B9816D4585F5CC0
              00B0B6AE87352B8ABF3CAA33A311BA5ECD20B9E43CEAF07CDFC274ECFACD8B2D
              9300C4B86949179C48E7A1C0FAC6E68253D7063ADB6FBD726E3D8BCB0763F372
              E8BD295FCC99F2E1DB0579FBF9946CBFF93279B2A3F73800BF6214CB145CD770
              D8BFE3D0A9BFD7AD0934EDF97E0D3863B0B8844D5B69F90C06BFC6C0F30EFA06
              A6109D9ABFD773E34CF3E4E86046DDEB273A9F76568583BF36ED0C637AD18690
              804680DAF04421A404E52054E247EFD3284646631DDD679BCEB11FCFDEA90D55
              54BDFAE9E0063D9AC843D73417D469330DCB43081522C0395019F0E3CE9F23F6
              D8F0B32DACF5F2A3EB0DDBD69D280EAD84E500BA0E18068530461BCB830BCF82
              73E19AD98945F4F40E771942E8DB4B02C598331D3CF96708EF6712F8D4089506
              B07BDF667C55F21998BE62AF418D2A2716A9ACEDC2577F6BF04AD0DD52BC2E33
              AF177E9F8E63571E2395E130A093955666D836F77FC8E46173CF7755B0044585
              3EA2D4F202A49AEA945E98CD0512A6806353503E67C54CD3DA288C02947D1344
              CBA57B64A0B93F1A7E03B66543231B5DD7C1C86875C52A388E4436974736938D
              1BB9B4D9BF30BBB87165791075DB6A51E8F31A48CBB3905063D9C07238523907
              FFCF27915EFCAF976D3A70A1BEAC7AEBE0D65DB53EEED54B06DEA9A65A588285
              106E9070045E3F7FEB4406FFDAA2AE0BBF6BEDEE585D15FEE5DBCD6B91E79260
              E95A80B632904B0E028A9698781D476CF4CDD5A1BB6DBFAB00AD2850F945CDFE
              8B7F9486CBF7D5D4872135A6743DCC2D4312CE20487F62248E7791E8FDA1BB3F
              1F0190D4E66C29328958EA4DCFF9E6C9B1C88DFEFBC3F6E4F80C72664EE1AE7B
              266D211E99C1C0A39799C8BF03A7096E01909A2596CD399EE3D73EA6A9722AB6
              B76D2A0A56B7FA0A3EFF019A5EEA4A7367D6B692FDC977C3DDD32F6E8F03C811
              EC3A7E0415947A6BBEDAC8770000000049454E44AE426082}
            Kind = bkGlyph
          end>
        Properties.OnButtonClick = tbldepositsColumn6PropertiesButtonClick
        HeaderAlignmentHorz = taCenter
        Width = 35
      end
    end
    object cxGrid1Level1: TcxGridLevel
      GridView = tbldeposits
    end
  end
  object btnNew: TsBitBtn
    Left = 327
    Top = 15
    Width = 75
    Height = 25
    Caption = 'New'
    Glyph.Data = {
      36040000424D3604000000000000360000002800000010000000100000000100
      2000000000000004000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000100000003000000080000000C0000
      000E0000000D0000000800000003000000010000000000000000000000020000
      000A00000010000000110000001300000018050E0A3F16412DAC216043EC256A
      48FF216141ED163F2BAC050E09390000000900000001000000000000000A7B50
      43C2AB705CFFAB6F5AFFC29A8CFFA2A191FF307554FF2D9D71FF24BA82FF23CB
      8EFF23BA82FF25986BFF2C7050FD0A1E145C00000006000000000000000EAD73
      5FFFFDFBF9FFFAF4F2FFDCE4DEFF388260FF40C397FF28CD92FF40956DFF487E
      5DFF3F946CFF26CD91FF27BA84FF297150F5050F0A2F000000030000000EB077
      62FFFDFBFAFFF6EFEBFF80AD96FF54B593FF36D29CFF2ECE95FF4A8362FFFFFF
      FFFF4A8161FF2CD096FF2CCF95FF31A87AFF1B4833A1000000060000000CB079
      66FFFDFBFBFFF7F2EFFF499371FF6CDBBBFF469D76FF4D8865FF4D8765FFF6F1
      EBFF4D8665FF4D8664FF459B73FF33C892FF2B7453E7000000080000000BB37C
      69FFFEFCFBFFF8F4F1FF3C926DFF81E9CCFF508C6AFFEADBD3FFF8F3EFFFF9F3
      EFFFF8F3EFFFFFFFFFFF4E8968FF3FD5A3FF348662FA000000080000000AB67F
      6CFFFEFDFCFFF8F3F1FF4FA07DFFB1E9D8FF6CA98CFF528F6EFF528F6DFFFAF5
      F3FF528F6CFF518E6BFF5EA583FF76DCBBFF338260E70000000700000009B983
      71FFFEFDFCFFFAF5F2FF8CC2AAFF94CBB5FFE2FAF5FFC5F5E9FF539371FFECDE
      D8FF539270FFABF0DDFFB0F1DEFF84C6ADFF2358419A0000000400000007BC88
      77FFFEFEFDFFFBF4F0FFE4ECE6FF4EAA84FFC8E7DBFFEEFDFAFF7AB095FF5696
      74FF74AF94FFD9F9F2FFBEE5D8FF3E9873F208130E250000000100000006BF8C
      7AFFFEFEFDFFFBF6F1FFFBF6F4FFC9E2D5FF4FAD85FF93CEB7FFD2ECE3FFF3FC
      FBFFD2ECE3FF92CDB6FF4DA881FF122D2251000000020000000000000005C18F
      7FFFFEFEFEFFFAF6F3FFFAF5F3FFFAF7F4FFE5EEE7FF90CAB1FF5BB48FFF46AB
      82FF5BB48EFF8EC9B1FFC9BDB1FF00000008000000000000000000000004C493
      82FFFFFEFEFFFBF7F4FFFBF6F4FFFBF6F4FFFBF6F3FFFCF8F6FFFCF7F6FFFCF9
      F7FFFBF8F5FFFCFBFAFFC49587FF00000005000000000000000000000003C799
      85FFFFFEFEFFFCF8F7FFFCF8F6FFFCF7F5FFFCF7F5FFFBF6F4FFFBF6F4FFFCF6
      F3FFFCF6F2FFFDFCFAFFC28F7FFF00000004000000000000000000000002C99A
      89FFFFFFFEFFFFFFFEFFFFFEFEFFFFFEFEFFFEFEFEFFFEFEFEFFFEFEFDFFFEFE
      FDFFFEFDFDFFFEFDFDFFC49382FF000000030000000000000000000000019774
      67BECA9C8BFFCA9C8BFFC99C8AFFC99B89FFC99B8AFFCA9A88FFC89A88FFC999
      87FFC79887FFC89886FF927063BF000000020000000000000000}
    TabOrder = 3
    OnClick = btnNewClick
  end
  object qry: TFDQuery
    Connection = dm.cnnFB
    SQL.Strings = (
      'Select d.*,(d.COMPANY || '#39' - '#39' || c.CODESC) COMPANY_DESC  '
      'from deposit d '
      'inner join company c on c.cocode=d.COMPANY'
      
        'WHERE extract(MONTH from DEPDATE)=:MTH AND extract(YEAR from DEP' +
        'DATE)=:YEAR  '
      'Order by d.COMPANY,d.DEPDATE'
      '')
    Left = 328
    Top = 184
    ParamData = <
      item
        Name = 'MTH'
        ParamType = ptInput
      end
      item
        Name = 'YEAR'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object ds: TDataSource
    DataSet = qry
    Left = 480
    Top = 192
  end
  object cxEditRepository1: TcxEditRepository
    Left = 120
    Top = 296
    PixelsPerInch = 96
    object cxEditRepository1ButtonItem1: TcxEditRepositoryButtonItem
      Properties.Buttons = <
        item
          Default = True
          Glyph.SourceDPI = 96
          Glyph.Data = {
            89504E470D0A1A0A0000000D49484452000000100000001008060000001FF3FF
            6100000020744558745469746C6500456469743B426172733B526962626F6E3B
            5374616E646172643B3013C3DB0000028449444154785E5D515D48145114FEEE
            CE9AA662FE942B1499246108D94B106588D24B461914843DD443500FF590D81F
            F550D443692F86A1A084AB581AD90F124260A4596AB14A96B556AC6192FDA045
            AEB3BBCE9DB9B77BE732BBEA99F9CEB9C39CEF3BDF9C219C731042B496CEB167
            9AA6157170C89045BE53C758A286D177F4C0A69D826700801B2A5C42A4E85069
            2E9CE08B12711EE07DFC6907004DD16202C4B254834119B823C2559297BA092C
            66D9FD4B05603135832D602BBEE348C134B923B0D40175BE3B4A8AED80280191
            2D93D9FDAF6E6C4744A70B05542B63311224513A23CA8D26EAE6BC3400482C3C
            DB6F00A02E47C0A41694650E0680896AC933E1F699886ACCCF636EB419DD97B6
            FC6A3ABEB10A4092E300865A22989CCA17FF46108648288C89170DC84D1B41CE
            E17BF0B7579CBAFE3DE88E3A60A6691319531305D462B920EB3AC69FD7211583
            C8D9530DFAB5067F3E04A045CC93D11D50CA94804CB610E0727184F520023DF5
            58A5F9B07E5F0DC21FABF1A6B907C8F4E0CBCFC9A69880A5044489EE7D6EF61F
            C67BEA904986B0E1602D667D573174A70FD64A0FDA6E0FB77AC782179C25C2B2
            991CC9091A92E25D6086B47D0B19F435F2CA6B31DD7BD19E1C4E4E87D7FBB65D
            90CF0198761C987A48EFBD7CB3BF880358E34900D7032808FA905F598FA9AE4A
            8C3E194638291D775BDFDFEF98089F01F0BBDCB3CC74362D9D2C1748115821B0
            2E6FEB91879D0DD7B83E39C8BB8E65F3F613F9BC6C75FC0300D902EE40DB2EEC
            CF888314588497D5DB00606D4149C58F77034F794BD5797EA538979766C53F02
            902310E76F2C81BFB1187B5335B8B12422212A0BF9F67924ABB0AC6F8646FE0E
            249A531D33A1F96E697B778A464F57F6AA8100FE037C7D7091F11B3976000000
            0049454E44AE426082}
          Kind = bkGlyph
        end>
      Properties.OnButtonClick = cxEditRepository1ButtonItem1PropertiesButtonClick
    end
  end
end
