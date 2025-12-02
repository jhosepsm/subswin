unit Uhelp;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxStyles, dxSkinsCore,
  dxSkinsDefaultPainters, cxCustomData, cxFilter, cxData, cxDataStorage, cxEdit,
  cxNavigator, dxDateRanges,
  cxDataControllerConditionalFormattingRulesManagerDialog, Data.DB, cxDBData,
  cxContainer, cxLabel, FireDAC.Comp.Client, Vcl.StdCtrls, Vcl.Buttons, sBitBtn,
  cxGridLevel, cxClasses, cxGridCustomView, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGrid, FireDAC.Comp.DataSet,cxCalc;

type
  TFrmhelp = class(TForm)
    ds1: TDataSource;
    tbldata: TFDMemTable;
    cxGrid1: TcxGrid;
    tblview1: TcxGridDBTableView;
    cxGrid1Level1: TcxGridLevel;
    btnsave: TsBitBtn;
    sBitBtn2: TsBitBtn;
    qry: TFDQuery;
    lbldescrip: TcxLabel;
    procedure showdata;
    procedure FormShow(Sender: TObject);
    procedure sBitBtn2Click(Sender: TObject);
    procedure btnsaveClick(Sender: TObject);
    procedure tblview1CellDblClick(Sender: TcxCustomGridTableView;
      ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
      AShift: TShiftState; var AHandled: Boolean);
  private
    { Private declarations }
  public
    { Public declarations }
    op:integer;
    d1,d2,d3,d4,d5,d6:string;
    Code:string;
    idrecord:integer;
  end;

var
  Frmhelp: TFrmhelp;

implementation

{$R *.dfm}
procedure TFrmhelp.btnsaveClick(Sender: TObject);
begin
 idrecord:=tblview1.DataController.GetFocusedRecordIndex;
 close;
end;

procedure TFrmhelp.FormShow(Sender: TObject);
begin
 idrecord:=-1;
d1:='';
  d2:='';
  d3:='';
  d4:='';
  d5:='';
  d6:='';
  case op of
   1,2,3: constraints.MinWidth:=380;
   4: constraints.MinWidth:=800;
 //  6,8,9,10: width:=380;
  end;
 showdata;
end;

procedure TFrmhelp.sBitBtn2Click(Sender: TObject);
begin
close;
end;

procedure TFrmhelp.showdata;
var i:integer;
  field1:tfield;
 // ARule: TdxSpreadSheetConditionalFormattingRuleExpression;
 begin
   case op of
    1://Scheme items
       Begin

           caption:='Scheme Items';
           lbldescrip.Caption:= 'Scheme Items';
           tblview1.ClearItems;
            with tblview1.CreateColumn do
             begin
                width:=70;
                Caption:='Code';
                HeaderAlignmentHorz:= taCenter;
                DataBinding.FieldName:='SCHEME';
              end;
           with tblview1.CreateColumn do
             begin
                width:=170;
                Caption:='Description';
                HeaderAlignmentHorz:= taCenter;
                DataBinding.FieldName:='SCDESC';
                SUMMARY.FooterFormat:='#,#0';
                SUMMARY.FooterKind:=skCount;
                FooterAlignmentHorz:=taCenter;
//              visible:=false;
             end;



           (*  with tblview1.CreateColumn do
             begin
                width:=70;
                Caption:='Quantity';
                HeaderAlignmentHorz:= taCenter;
                DataBinding.FieldName:='FQTY';
                propertiesClass:=TcxCalcEditProperties;
                TcxCalcEditProperties(Properties).DisplayFormat:='#,#0';
              end;   *)


       i:=0;
       qry.SQL.Clear;
       qry.SQL.Add('Select SCHEME,SCDESC from  scheme  '+
                   ' Order By SCDESC');
       qry.Active:=true;
       //ds1.DataSet:=dbiqry;
       tbldata.Active:=false;
       tbldata.UpdateOptions.LockMode := lmNone;
       tbldata.CopyDataSet(qry, [coStructure, coRestart, coAppend]);
       tbldata.Active:=true;
       tbldata.First;
       ds1.DataSet:=tbldata;

       End;
    2://Branches
       Begin


           caption:='Branches Items';
           lbldescrip.caption:='Branches Items';
           tblview1.ClearItems;
            with tblview1.CreateColumn do
             begin
                width:=70;
                Caption:='Code';
                HeaderAlignmentHorz:= taCenter;
                DataBinding.FieldName:='BRCODE';
              end;
           with tblview1.CreateColumn do
             begin
                width:=170;
                Caption:='Description';
                HeaderAlignmentHorz:= taCenter;
                DataBinding.FieldName:='BRDESC';
                SUMMARY.FooterFormat:='#,#0';
                SUMMARY.FooterKind:=skCount;
                FooterAlignmentHorz:=taCenter;
//              visible:=false;
             end;
            with tblview1.CreateColumn do
             begin
                width:=50;
                Caption:='Code Reg.';
                HeaderAlignmentHorz:= taCenter;
                DataBinding.FieldName:='BRREGION';
              end;
             with tblview1.CreateColumn do
             begin
                width:=80;
                Caption:='Region';
                HeaderAlignmentHorz:= taCenter;
                DataBinding.FieldName:='RGDESC';
              end;



        qry.SQL.Clear;
        qry.SQL.Add('Select BRCODE,BRDESC,BRREGION,RGDESC from  branch b  '+
                    ' left join region r on r.RGCODE=BRREGION '+
                    ' Order By  BRDESC');
        qry.Active:=true;
         tbldata.Active:=false;
         tbldata.UpdateOptions.LockMode := lmNone;
         tbldata.CopyDataSet(qry, [coStructure, coRestart, coAppend]);
         tbldata.Active:=true;
         tbldata.First;
        ds1.DataSet:=tbldata;



       End;
       3://Cetegories
       Begin


           caption:='Category items';
           lbldescrip.caption:='Category items';
           tblview1.ClearItems;
            with tblview1.CreateColumn do
             begin
                width:=60;
                Caption:='Code';
                HeaderAlignmentHorz:= taCenter;
                DataBinding.FieldName:='CATEGORY';
                //propertiesClass:=TcxCalcEditProperties;
                //TcxCalcEditProperties(Properties).DisplayFormat:='#,#0.00';
                //Visible:=True;
              end;
           with tblview1.CreateColumn do
             begin
                width:=170;
                Caption:='Description';
                HeaderAlignmentHorz:= taCenter;
                DataBinding.FieldName:='CAT_DESC';
                SUMMARY.FooterFormat:='#,#0';
                SUMMARY.FooterKind:=skCount;
                FooterAlignmentHorz:=taCenter;
//              visible:=false;
             end;





       qry.SQL.Clear;
       qry.SQL.Add('select CATEGORY,CAT_DESC from category '+
                   ' Order By CAT_DESC');
       qry.Active:=true;
       tbldata.Active:=false;
       tbldata.UpdateOptions.LockMode := lmNone;
       tbldata.CopyDataSet(qry, [coStructure, coRestart, coAppend]);
       tbldata.Active:=true;
       tbldata.First;
        ds1.DataSet:=tbldata;

       End;
        4://Company Deposit
       Begin

           caption:='Company items';
           lbldescrip.caption:='Company items';
           tblview1.ClearItems;
            with tblview1.CreateColumn do
             begin
                width:=60;
                Caption:='Code';
                HeaderAlignmentHorz:= taCenter;
                DataBinding.FieldName:='COCODE';
                //propertiesClass:=TcxCalcEditProperties;
                //TcxCalcEditProperties(Properties).DisplayFormat:='#,#0.00';
                //Visible:=True;
              end;
           with tblview1.CreateColumn do
             begin
                width:=170;
                Caption:='Name';
                HeaderAlignmentHorz:= taCenter;
                DataBinding.FieldName:='CODESC';
                SUMMARY.FooterFormat:='#,#0';
                SUMMARY.FooterKind:=skCount;
                FooterAlignmentHorz:=taCenter;
//              visible:=false;
             end;
           with tblview1.CreateColumn do
             begin
                width:=60;
                Caption:='Status';
                HeaderAlignmentHorz:= taCenter;
                DataBinding.FieldName:='STATUS';
                //propertiesClass:=TcxCalcEditProperties;
                //TcxCalcEditProperties(Properties).DisplayFormat:='#,#0.00';
                //Visible:=True;
              end;

           with tblview1.CreateColumn do
             begin
                width:=60;
                Caption:='CodeBranch';
                HeaderAlignmentHorz:= taCenter;
                DataBinding.FieldName:='COBRANCH';
                //propertiesClass:=TcxCalcEditProperties;
                //TcxCalcEditProperties(Properties).DisplayFormat:='#,#0.00';
                //Visible:=True;
              end;
           with tblview1.CreateColumn do
             begin
                width:=120;
                Caption:='Branch';
                HeaderAlignmentHorz:= taCenter;
                DataBinding.FieldName:='BRDESC';

//              visible:=false;
             end;
              with tblview1.CreateColumn do
             begin
                width:=60;
                Caption:='CodeScheme';
                HeaderAlignmentHorz:= taCenter;
                DataBinding.FieldName:='COSCHEME';
                //propertiesClass:=TcxCalcEditProperties;
                //TcxCalcEditProperties(Properties).DisplayFormat:='#,#0.00';
                //Visible:=True;
              end;
           with tblview1.CreateColumn do
             begin
                width:=120;
                Caption:='Scheme';
                HeaderAlignmentHorz:= taCenter;
                DataBinding.FieldName:='SCDESC';

//              visible:=false;
             end;
             with tblview1.CreateColumn do
             begin
                width:=40;
                Caption:='CodeRegion';
                HeaderAlignmentHorz:= taCenter;
                DataBinding.FieldName:='COREGION';
                //propertiesClass:=TcxCalcEditProperties;
                //TcxCalcEditProperties(Properties).DisplayFormat:='#,#0.00';
                //Visible:=True;
              end;

             with tblview1.CreateColumn do
             begin
                width:=60;
                Caption:='Sick';
                HeaderAlignmentHorz:= taCenter;
                DataBinding.FieldName:='SICK';
                propertiesClass:=TcxCalcEditProperties;
                TcxCalcEditProperties(Properties).DisplayFormat:='#0.00';
                //Visible:=True;
              end;
              with tblview1.CreateColumn do
             begin
                width:=60;
                Caption:='Funeral';
                HeaderAlignmentHorz:= taCenter;
                DataBinding.FieldName:='FUNERAL';
                propertiesClass:=TcxCalcEditProperties;
                TcxCalcEditProperties(Properties).DisplayFormat:='#0.00';
                //Visible:=True;
              end;
                with tblview1.CreateColumn do
             begin
                width:=60;
                Caption:='Rand';
                HeaderAlignmentHorz:= taCenter;
                DataBinding.FieldName:='RAND';
                propertiesClass:=TcxCalcEditProperties;
                TcxCalcEditProperties(Properties).DisplayFormat:='#0.00';
                //Visible:=True;
              end;


       qry.SQL.Clear;
       qry.SQL.Add('SELECT c.COCODE,c.CODESC,c.COBRANCH,c.STATUS,br.BRDESC,'+
                   ' c.COSCHEME, sc.SCDESC,c.COREGION,sc.SICK,sc.FUNERAL,sc.RAND '+
                   ' from company c '+
                   '  LEFT JOIN branch br on br.BRCODE=c.COBRANCH '+
                   '  LEFT JOIN scheme sc on sc.SCHEME=c.COSCHEME '+
                   ' where STATUS=''OPEN'' '+
                   '  ORDER BY c.CODESC');
       qry.Active:=true;
       tbldata.Active:=false;
       tbldata.UpdateOptions.LockMode := lmNone;
       tbldata.CopyDataSet(qry, [coStructure, coRestart, coAppend]);
       tbldata.Active:=true;
       tbldata.First;
        ds1.DataSet:=tbldata;

       End;
      5://Regions
       Begin


           caption:='Regions';
           lbldescrip.caption:='Regions';
           tblview1.ClearItems;
            with tblview1.CreateColumn do
             begin
                width:=70;
                Caption:='Code';
                HeaderAlignmentHorz:= taCenter;
                DataBinding.FieldName:='RGCODE';
              end;
           with tblview1.CreateColumn do
             begin
                width:=170;
                Caption:='Description';
                HeaderAlignmentHorz:= taCenter;
                DataBinding.FieldName:='RGDESC';
                SUMMARY.FooterFormat:='#,#0';
                SUMMARY.FooterKind:=skCount;
                FooterAlignmentHorz:=taCenter;
//              visible:=false;
             end;

        qry.SQL.Clear;
        qry.SQL.Add('Select RGCODE,RGDESC from  region  '+
                    ' Order By  RGDESC');
        qry.Active:=true;
         tbldata.Active:=false;
         tbldata.UpdateOptions.LockMode := lmNone;
         tbldata.CopyDataSet(qry, [coStructure, coRestart, coAppend]);
         tbldata.Active:=true;
         tbldata.First;
        ds1.DataSet:=tbldata;



       End;

   end;
   tblview1.ApplyBestFit();
 end;


procedure TFrmhelp.tblview1CellDblClick(Sender: TcxCustomGridTableView;
  ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
  AShift: TShiftState; var AHandled: Boolean);
begin
  if tblview1.DataController.RowCount=0 then exit;
   btnsaveClick(Sender);
end;

end.
