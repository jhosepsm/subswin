object Frmdashboard: TFrmdashboard
  Left = 0
  Top = 0
  Caption = 'Dashboard'
  ClientHeight = 468
  ClientWidth = 887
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
  object GridPanel1: TGridPanel
    Left = 0
    Top = 0
    Width = 887
    Height = 468
    Align = alClient
    Caption = 'GridPanel1'
    ColumnCollection = <
      item
        Value = 5.251778323089411000
      end
      item
        Value = 11.269027505970150000
      end
      item
        Value = 26.125587751829610000
      end
      item
        Value = 57.353606419110840000
      end>
    ControlCollection = <
      item
        Column = 0
        ColumnSpan = 3
        Control = DBChart1
        Row = 1
      end
      item
        Column = 3
        Control = DBChart2
        Row = 1
      end
      item
        Column = 0
        Control = Label1
        Row = 0
      end
      item
        Column = 1
        Control = cmbyear
        Row = 0
      end
      item
        Column = 2
        Control = Label2
        Row = 2
      end
      item
        Column = 2
        Control = Label3
        Row = 3
      end
      item
        Column = 3
        Control = lblnb
        Row = 2
      end
      item
        Column = 3
        Control = lbltotal
        Row = 3
      end>
    RowCollection = <
      item
        Value = 4.798009778904056000
      end
      item
        Value = 84.657430230041480000
      end
      item
        Value = 5.400872190540088000
      end
      item
        Value = 5.143687800514367000
      end>
    TabOrder = 0
    object DBChart1: TDBChart
      Left = 1
      Top = 23
      Width = 376
      Height = 394
      Title.Font.Height = -16
      Title.Font.Style = [fsBold]
      Title.Text.Strings = (
        'Deposits(%)')
      Legend.Alignment = laBottom
      View3DOptions.Elevation = 315
      View3DOptions.Orthogonal = False
      View3DOptions.Perspective = 0
      View3DOptions.Rotation = 360
      Align = alClient
      TabOrder = 0
      DefaultCanvas = 'TGDIPlusCanvas'
      PrintMargins = (
        29
        15
        29
        15)
      ColorPaletteIndex = 13
      object Series1: TPieSeries
        Marks.Brush.Gradient.Colors = <
          item
            Color = clRed
          end
          item
            Color = 819443
            Offset = 0.067915690866510540
          end
          item
            Color = clYellow
            Offset = 1.000000000000000000
          end>
        Marks.Brush.Gradient.Direction = gdTopBottom
        Marks.Brush.Gradient.EndColor = clYellow
        Marks.Brush.Gradient.MidColor = 819443
        Marks.Brush.Gradient.StartColor = clRed
        Marks.Brush.Gradient.Visible = True
        Marks.Font.Color = 159
        Marks.Font.Name = 'Tahoma'
        Marks.Font.Style = [fsBold, fsItalic]
        Marks.Frame.Color = 33023
        Marks.RoundSize = 14
        Marks.Callout.Length = 20
        DataSource = qry1
        Title = 'Deposits'
        XLabelsSource = 'MTH'
        XValues.Order = loAscending
        YValues.Name = 'Pie'
        YValues.Order = loDescending
        YValues.ValueSource = 'AMOUNT'
        Frame.InnerBrush.BackColor = clRed
        Frame.InnerBrush.Gradient.EndColor = clGray
        Frame.InnerBrush.Gradient.MidColor = clWhite
        Frame.InnerBrush.Gradient.StartColor = 4210752
        Frame.InnerBrush.Gradient.Visible = True
        Frame.MiddleBrush.BackColor = clYellow
        Frame.MiddleBrush.Gradient.EndColor = 8553090
        Frame.MiddleBrush.Gradient.MidColor = clWhite
        Frame.MiddleBrush.Gradient.StartColor = clGray
        Frame.MiddleBrush.Gradient.Visible = True
        Frame.OuterBrush.BackColor = clGreen
        Frame.OuterBrush.Gradient.EndColor = 4210752
        Frame.OuterBrush.Gradient.MidColor = clWhite
        Frame.OuterBrush.Gradient.StartColor = clSilver
        Frame.OuterBrush.Gradient.Visible = True
        Frame.Width = 4
        OtherSlice.Legend.Visible = False
        OtherSlice.Style = poBelowPercent
      end
    end
    object DBChart2: TDBChart
      Left = 377
      Top = 23
      Width = 509
      Height = 394
      Title.Font.Height = -16
      Title.Font.Style = [fsBold]
      Title.Text.Strings = (
        'Amounts')
      BottomAxis.LabelsAngle = 92
      Align = alClient
      TabOrder = 1
      DefaultCanvas = 'TGDIPlusCanvas'
      PrintMargins = (
        15
        12
        15
        12)
      ColorPaletteIndex = 13
      object Series2: TBarSeries
        ColorEachPoint = True
        DataSource = qry1
        XLabelsSource = 'MTH'
        XValues.Name = 'X'
        XValues.Order = loNone
        XValues.ValueSource = 'AMOUNT'
        YValues.Name = 'Bar'
        YValues.Order = loNone
        YValues.ValueSource = 'AMOUNT'
      end
    end
    object Label1: TLabel
      Left = 7
      Top = 1
      Width = 40
      Height = 22
      Align = alRight
      Alignment = taCenter
      Caption = 'Year :'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
      Layout = tlCenter
      ExplicitHeight = 16
    end
    object cmbyear: TcxComboBox
      Left = 47
      Top = 1
      Margins.Top = 1
      Align = alLeft
      ParentFont = False
      Properties.DropDownListStyle = lsFixedList
      Properties.ReadOnly = False
      Properties.OnChange = cmbyearPropertiesChange
      Style.Color = clInactiveCaption
      Style.Font.Charset = ANSI_CHARSET
      Style.Font.Color = clWindowText
      Style.Font.Height = -16
      Style.Font.Name = 'Times New Roman'
      Style.Font.Style = [fsBold]
      Style.IsFontAssigned = True
      TabOrder = 2
      Width = 99
    end
    object Label2: TLabel
      Left = 146
      Top = 417
      Width = 231
      Height = 25
      Align = alClient
      Alignment = taRightJustify
      Caption = 'Number Deposits : '
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
      Layout = tlCenter
      ExplicitLeft = 261
      ExplicitWidth = 116
      ExplicitHeight = 14
    end
    object Label3: TLabel
      Left = 146
      Top = 442
      Width = 231
      Height = 25
      Align = alClient
      Alignment = taRightJustify
      Caption = 'Total Deposits : '
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
      Layout = tlCenter
      ExplicitLeft = 277
      ExplicitWidth = 100
      ExplicitHeight = 14
    end
    object lblnb: TcxLabel
      AlignWithMargins = True
      Left = 380
      Top = 420
      Align = alLeft
      Caption = '1000'
      ParentColor = False
      ParentFont = False
      Style.BorderStyle = ebs3D
      Style.Color = clGradientActiveCaption
      Style.Font.Charset = DEFAULT_CHARSET
      Style.Font.Color = clNavy
      Style.Font.Height = -15
      Style.Font.Name = 'Tahoma'
      Style.Font.Style = [fsBold]
      Style.IsFontAssigned = True
      Properties.Alignment.Vert = taVCenter
      AnchorY = 430
    end
    object lbltotal: TcxLabel
      AlignWithMargins = True
      Left = 380
      Top = 445
      Align = alLeft
      Caption = '1000'
      ParentColor = False
      ParentFont = False
      Style.BorderColor = clInfoText
      Style.BorderStyle = ebs3D
      Style.Color = clYellow
      Style.Font.Charset = DEFAULT_CHARSET
      Style.Font.Color = clNavy
      Style.Font.Height = -15
      Style.Font.Name = 'Tahoma'
      Style.Font.Style = [fsBold]
      Style.IsFontAssigned = True
      Properties.Alignment.Vert = taVCenter
      AnchorY = 455
    end
  end
  object qry1: TFDQuery
    Connection = dm.cnnFB
    SQL.Strings = (
      
        'SELECT '#39#39' mth,EXTRACT(MONTH from D.DEPDATE) nromth, SUM(AMOUNT) ' +
        'amount  '
      'from deposit d '
      'where extract(YEAR from d.DEPDATE)=:year'
      'GROUP BY extract (MONTH from D.DEPDATE)'
      'ORDER BY extract(MONTH from D.DEPDATE)'
      '')
    Left = 240
    Top = 216
    ParamData = <
      item
        Name = 'YEAR'
        DataType = ftInteger
        ParamType = ptInput
        Value = 2022
      end>
    object qry1MTH: TWideStringField
      AutoGenerateValue = arDefault
      FieldKind = fkInternalCalc
      FieldName = 'MTH'
      Origin = 'MTH'
      ProviderFlags = []
      FixedChar = True
    end
    object qry1NROMTH: TSmallintField
      AutoGenerateValue = arDefault
      FieldName = 'NROMTH'
      Origin = 'NROMTH'
      ProviderFlags = []
      ReadOnly = True
    end
    object qry1AMOUNT: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'AMOUNT'
      Origin = 'AMOUNT'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
  end
  object qry2: TFDQuery
    Connection = dm.cnnFB
    SQL.Strings = (
      'SELECT COUNT(*) nb , SUM(AMOUNT) amount  from deposit '
      'where extract(YEAR from DEPDATE)=:year')
    Left = 520
    Top = 216
    ParamData = <
      item
        Name = 'YEAR'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
end
