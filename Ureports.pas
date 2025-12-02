unit Ureports;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, frxClass, frxPreview, frxDesgn,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, frxDBSet, Data.DB, FireDAC.Comp.DataSet,
  FireDAC.Comp.Client, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, cxEdit, Vcl.ComCtrls, dxCore, cxDateUtils,
  dxSkinsCore, dxSkinsDefaultPainters, Vcl.StdCtrls, cxTextEdit, cxMaskEdit,
  cxDropDownEdit, cxCalendar, Vcl.Menus, cxButtons,dateutils, frxExportPDF,
  frxExportBaseDialog, frxExportXLSX, Vcl.ExtCtrls, dxBar, cxClasses, dxRibbon,
  dxBarApplicationMenu;

type
  TFrmReports = class(TForm)
    frxPreview1: TfrxPreview;
    frxRep: TfrxReport;
    frxDesigner1: TfrxDesigner;
    qry1: TFDQuery;
    frxDBDataset1: TfrxDBDataset;
    fromdate: TcxDateEdit;
    Label1: TLabel;
    Label2: TLabel;
    cmbreport: TComboBox;
    cxButton1: TcxButton;
    tbldata: TFDMemTable;
    cxButton2: TcxButton;
    qrycomp: TFDQuery;
    frxDBDataset2: TfrxDBDataset;
    Label3: TLabel;
    cmbyear: TcxComboBox;
    Label4: TLabel;
    cmbmonth: TcxComboBox;
    frxXLSXExport1: TfrxXLSXExport;
    frxPDFExport1: TfrxPDFExport;
    dxBarManager1: TdxBarManager;
    dxBarManager1Bar1: TdxBar;
    dxBarSubItem1: TdxBarSubItem;
    dxBarSubItem2: TdxBarSubItem;
    dxBarSubItem3: TdxBarSubItem;
    dxBarSubItem4: TdxBarSubItem;
    dxBarSubItem5: TdxBarSubItem;
    dxBarButton1: TdxBarButton;
    dxBarButton2: TdxBarButton;
    dxBarButton3: TdxBarButton;
    dxBarButton4: TdxBarButton;
    dxBarButton5: TdxBarButton;
    dxBarButton6: TdxBarButton;
    dxBarButton7: TdxBarButton;
    dxBarButton8: TdxBarButton;
    dxBarButton9: TdxBarButton;
    dxBarButton10: TdxBarButton;
    frxDBDataset3: TfrxDBDataset;
    qryregion: TFDQuery;
    frxDBDataset4: TfrxDBDataset;
    qrybranch: TFDQuery;
    frxDBDataset5: TfrxDBDataset;
    qryscheme: TFDQuery;
    dxBarSubItem6: TdxBarSubItem;
    dxBarSubItem7: TdxBarSubItem;
    dxBarSubItem8: TdxBarSubItem;
    dxBarSubItem9: TdxBarSubItem;
    dxBarSubItem10: TdxBarSubItem;
    dxBarButton11: TdxBarButton;
    dxBarButton12: TdxBarButton;
    dxBarButton13: TdxBarButton;
    dxBarSubItem11: TdxBarSubItem;
    dxBarButton14: TdxBarButton;
    dxBarButton15: TdxBarButton;
    dxBarButton16: TdxBarButton;
    dxBarButton17: TdxBarButton;
    dxBarButton18: TdxBarButton;
    dxBarButton19: TdxBarButton;
    dxBarButton20: TdxBarButton;
    dxBarButton21: TdxBarButton;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure cxButton1Click(Sender: TObject);
    procedure cxButton2Click(Sender: TObject);
    procedure cmbreportChange(Sender: TObject);
    procedure dxBarButton3Click(Sender: TObject);
    procedure dxBarButton4Click(Sender: TObject);
    procedure dxBarButton5Click(Sender: TObject);
    procedure dxBarButton1Click(Sender: TObject);
    procedure dxBarButton2Click(Sender: TObject);
    procedure dxBarButton6Click(Sender: TObject);
    procedure dxBarButton10Click(Sender: TObject);
    procedure dxBarButton7Click(Sender: TObject);
    procedure dxBarButton8Click(Sender: TObject);
    procedure dxBarButton9Click(Sender: TObject);
  private
    { Private declarations }
    repname:string;
  public
    { Public declarations }
  end;

var
  FrmReports: TFrmReports;

implementation

{$R *.dfm}

uses Udm, UparamRep01;

procedure TFrmReports.cmbreportChange(Sender: TObject);
begin
  cmbyear.Enabled:=false;
  cmbmonth.Enabled:=false;
  fromdate.Enabled:=false;
case cmbreport.ItemIndex of
   0: fromdate.Enabled:=true;
   1: begin
      cmbyear.Enabled:=true;
      cmbmonth.Enabled:=true;
   end;
end;
end;

procedure TFrmReports.cxButton1Click(Sender: TObject);
var mthcurrent,disMth:integer;
 totalBr:real;
 qryaux:tfdquery;
begin
if cmbreport.Text='' then exit;

case cmbreport.ItemIndex of
  0:begin
       qry1.Active:=false;
       qry1.ParamByName('dfrom').AsDate:=fromdate.Date;
       qry1.Active:=true;
       tbldata.Active:=false;
       tbldata.UpdateOptions.LockMode := lmNone;
       tbldata.CopyDataSet(qry1, [coStructure, coRestart, coAppend]);
       tbldata.Active:=true;
       tbldata.First;
       mthcurrent:=monthof(fromdate.Date);

       //+180
        qryaux:=tfdquery.Create(self);
        qryaux.Connection:=dm.cnnmy;
        qryaux.SQL.Add('SELECT d.REGION,r.RGDESC,d.BRANCH,br.BRDESC,'+
                          ' SUM(d.AMOUNT) amount'+
                          ' from deposit d '+
                          ' left JOIN region r on r.RGCODE=d.REGION '+
                          ' LEFT JOIN branch br on br.BRCODE=d.BRANCH '  +
                          ' WHERE d.DEPDATE BETWEEN  DATE_ADD(:dfrom,INTERVAL -360 DAY) '+
                          '  and DATE_ADD(:dfrom,INTERVAL -180 DAY) '+
                          ' GROUP BY d.REGION,r.RGDESC,d.BRANCH,br.BRDESC '+
                          ' ORDER BY d.REGION');
         qryaux.ParamByName('dfrom').DataType:=tfieldtype.ftDate;
         qryaux.ParamByName('dfrom').AsDate:=fromdate.Date;
         qryaux.Active:=true;
      while not qryaux.Eof do
       begin
            tbldata.Filtered:=false;
            tbldata.Filter:='REGION='''+qryaux.FieldByName('REGION').AsString+
                            ''' and BRANCH='''+qryaux.FieldByName('BRANCH').AsString+ '''';
            tbldata.Filtered:=true;
            if not tbldata.Eof then
            begin
            tbldata.Edit;
             tbldata.FieldByName('subt180').AsFloat:= qryaux.FieldByName('amount').AsFloat;
             tbldata.Post;
            end;
         qryaux.Next;
       end;
       tbldata.Filtered:=false;
       tbldata.First;

       while not tbldata.Eof do
       begin

        
            totalbr:=0;
            disMth:= mthcurrent-tbldata.FieldByName('mth').AsInteger;
             tbldata.Edit;
         case disMth  of
            0: begin
                tbldata.FieldByName('subt').AsFloat:=tbldata.FieldByName('amount').AsFloat;
                 totalbr:= totalbr+tbldata.FieldByName('amount').AsFloat;
               end;
            1: begin
                tbldata.FieldByName('subt30').AsFloat:=tbldata.FieldByName('amount').AsFloat;
                 totalbr:= totalbr+tbldata.FieldByName('amount').AsFloat;
               end;
            2: begin
                tbldata.FieldByName('subt60').AsFloat:=tbldata.FieldByName('amount').AsFloat;
                 totalbr:= totalbr+tbldata.FieldByName('amount').AsFloat;
               end;
            3: begin
                tbldata.FieldByName('subt90').AsFloat:=tbldata.FieldByName('amount').AsFloat;
                 totalbr:= totalbr+tbldata.FieldByName('amount').AsFloat;
               end;
            4: begin
                tbldata.FieldByName('subt120').AsFloat:=tbldata.FieldByName('amount').AsFloat;
                 totalbr:= totalbr+tbldata.FieldByName('amount').AsFloat;
               end;
            5: begin
                tbldata.FieldByName('subt150').AsFloat:=tbldata.FieldByName('amount').AsFloat;
                 totalbr:= totalbr+tbldata.FieldByName('amount').AsFloat;
               end;
           
         end;
         tbldata.FieldByName('total').AsFloat := totalbr;
         tbldata.Post;
         tbldata.Next;

       end;
      frxDBDataset1.DataSet:=tbldata;
       frxRep.LoadFromFile(dm.pathapp+'\Reports\repAgingRegionBranch.fr3');
       frxRep.Variables['fromdate'] := QuotedStr(formatdatetime('dd-MMM-YYYY',fromdate.Date));
       frxRep.PrintOptions.ShowDialog := True;
       frxRep.ShowReport();



  end;
  1:begin

       qrycomp.Active:=false;
       qrycomp.ParamByName('year').AsInteger:=strtoint(cmbyear.Text);
       qrycomp.ParamByName('mth').AsInteger:=cmbmonth.ItemIndex+1;
       qrycomp.Active:=true;
       tbldata.Active:=false;
       tbldata.UpdateOptions.LockMode := lmNone;
       tbldata.CopyDataSet(qrycomp, [coStructure, coRestart, coAppend]);
       tbldata.Active:=true;
       tbldata.First;
       frxDBDataset2.DataSet:=tbldata;
       frxRep.LoadFromFile(dm.pathapp+'\Reports\repMonthCompDeposits.fr3');
       frxRep.PrintOptions.ShowDialog := True;
       frxRep.ShowReport();

  end;
end;
end;

procedure TFrmReports.cxButton2Click(Sender: TObject);
begin
//if cmbreport.Text='' then exit;
   if repname='' then exit;
   frxRep.LoadFromFile(dm.pathapp+'\Reports\'+repname);
   frxRep.DesignReport();
//case cmbreport.ItemIndex of
//  0:begin
//     frxRep.LoadFromFile(dm.pathapp+'\Reports\repAgingRegionBranch.fr3');
//     frxRep.DesignReport();
//  end;
//  1:begin
//      frxRep.LoadFromFile(dm.pathapp+'\Reports\repMonthCompDeposits.fr3');
//      frxRep.DesignReport();
//  end;
//end;

end;

procedure TFrmReports.dxBarButton10Click(Sender: TObject);
begin
Application.CreateForm(TFrmParam01, FrmParam01);
FrmParam01.op:=2;
FrmParam01.ophelp:=1;
FrmParam01.oprint:=7;
FrmParam01.ShowModal;
//repname:='';
//if not FrmParam01.swcancel then
//  begin
//       qryscheme.Filtered:=false;
//       qryscheme.Active:=false;
//       qryscheme.ParamByName('year').AsInteger:=FrmParam01.year;
//       qryscheme.ParamByName('mth').AsInteger:=FrmParam01.mth;
//       qryscheme.Active:=true;
//         if FrmParam01.code<>'' then
//         begin
//           qryscheme.Filtered:=false;
//           qryscheme.Filter:='COSCHEME='''+FrmParam01.code+'''';
//           qryscheme.Filtered:=true;
//         end;
//       tbldata.Active:=false;
//       tbldata.UpdateOptions.LockMode := lmNone;
//       tbldata.CopyDataSet(qryscheme, [coStructure, coRestart, coAppend]);
//       tbldata.Active:=true;
//       tbldata.First;
//       frxDBDataset5.DataSet:=tbldata;
//       frxRep.LoadFromFile(dm.pathapp+'\Reports\repMonthSchemeDeposits.fr3');
//       frxRep.PrintOptions.ShowDialog := True;
//       repname:='repMonthSchemeDeposits.fr3';
//       frxRep.ShowReport();
//   end;

FrmParam01.Free;
end;

procedure TFrmReports.dxBarButton1Click(Sender: TObject);
begin
Application.CreateForm(TFrmParam01, FrmParam01);
FrmParam01.op:=2;
FrmParam01.ophelp:=5;
FrmParam01.oprint:=4;
FrmParam01.ShowModal;
//repname:='';
//if not FrmParam01.swcancel then
//  begin
//       qryregion.Filtered:=false;
//       qryregion.Active:=false;
//       qryregion.ParamByName('year').AsInteger:=FrmParam01.year;
//       qryregion.ParamByName('mth').AsInteger:=FrmParam01.mth;
//       qryregion.Active:=true;
//       if FrmParam01.code<>'' then
//         begin
//           qryregion.Filtered:=false;
//           qryregion.Filter:='REGION='''+FrmParam01.code+'''';
//           qryregion.Filtered:=true;
//         end;
//       tbldata.Active:=false;
//       tbldata.UpdateOptions.LockMode := lmNone;
//       tbldata.CopyDataSet(qryregion, [coStructure, coRestart, coAppend]);
//       tbldata.Active:=true;
//
//       tbldata.First;
//       frxDBDataset3.DataSet:=tbldata;
//       frxRep.LoadFromFile(dm.pathapp+'\Reports\repMonthRegionDeposits.fr3');
//       frxRep.PrintOptions.ShowDialog := True;
//       repname:='repMonthRegionDeposits.fr3';
//       frxRep.ShowPreparedReport();
//   end;
FrmParam01.Free;
end;

procedure TFrmReports.dxBarButton2Click(Sender: TObject);
begin
Application.CreateForm(TFrmParam01, FrmParam01);
FrmParam01.op:=2;
FrmParam01.ophelp:=2;
FrmParam01.oprint:=5;
FrmParam01.ShowModal;
//repname:='';
//if not FrmParam01.swcancel then
//  begin
//       qrybranch.Filtered:=false;
//       qrybranch.Active:=false;
//       qrybranch.ParamByName('year').AsInteger:=FrmParam01.year;
//       qrybranch.ParamByName('mth').AsInteger:=FrmParam01.mth;
//       qrybranch.Active:=true;
//         if FrmParam01.code<>'' then
//         begin
//           qrybranch.Filtered:=false;
//           qrybranch.Filter:='BRANCH='''+FrmParam01.code+'''';
//           qrybranch.Filtered:=true;
//         end;
//       tbldata.Active:=false;
//       tbldata.UpdateOptions.LockMode := lmNone;
//       tbldata.CopyDataSet(qrybranch, [coStructure, coRestart, coAppend]);
//       tbldata.Active:=true;
//       tbldata.First;
//       frxDBDataset4.DataSet:=tbldata;
//       frxRep.LoadFromFile(dm.pathapp+'\Reports\repMonthBranchDeposits.fr3');
//       frxRep.PrintOptions.ShowDialog := True;
//       repname:='repMonthBranchDeposits.fr3';
//       frxRep.ShowReport();
//   end;
FrmParam01.Free;
end;

procedure TFrmReports.dxBarButton3Click(Sender: TObject);
begin
Application.CreateForm(TFrmParam01, FrmParam01);
FrmParam01.op:=1;
FrmParam01.ophelp:=5;
FrmParam01.oprint:=1;//Region Daily
FrmParam01.ShowModal;
//repname:='';
//if not FrmParam01.swcancel then
//  begin
//       qryregion.Filtered:=false;
//       qryregion.Active:=false;
//       qryregion.SQL.Clear;
//       qryregion.SQL.Add('SELECT d.*, r.RGDESC  from deposit d ' +
//                         ' LEFT JOIN region r on r.RGCODE=d.REGION  '+
//                         ' where date(d.DEPDATE)=:dref'+
//                         ' order by r.RGDESC,d.DEPDATE ' ) ;
//       qryregion.ParamByName('dref').DataType:=tfieldtype.ftDate;
//       qryregion.ParamByName('dref').AsDate:=FrmParam01.pdate;
//       qryregion.Active:=true;
//       if FrmParam01.code<>'' then
//         begin
//           qryregion.Filtered:=false;
//           qryregion.Filter:='REGION='''+FrmParam01.code+'''';
//           qryregion.Filtered:=true;
//         end;
//       tbldata.Active:=false;
//       tbldata.UpdateOptions.LockMode := lmNone;
//       tbldata.CopyDataSet(qryregion, [coStructure, coRestart, coAppend]);
//       tbldata.Active:=true;
//       tbldata.First;
//       frxDBDataset3.DataSet:=tbldata;
//       frxRep.LoadFromFile(dm.pathapp+'\Reports\repMonthRegionDeposits.fr3');
//       frxRep.PrintOptions.ShowDialog := True;
//       repname:='repMonthRegionDeposits.fr3';
//       frxRep.ShowPreparedReport();
//   end;

FrmParam01.Free;
end;

procedure TFrmReports.dxBarButton4Click(Sender: TObject);
begin
Application.CreateForm(TFrmParam01, FrmParam01);
FrmParam01.op:=1;
FrmParam01.ophelp:=2;
FrmParam01.oprint:=2;
FrmParam01.ShowModal;
//repname:='';
//if not FrmParam01.swcancel then
//  begin
//       qrybranch.Filtered:=false;
//       qrybranch.Active:=false;
//       qrybranch.SQL.Clear;
//       qrybranch.SQL.Add('SELECT d.*, br.BRDESC from deposit d '+
//                         ' LEFT JOIN branch br on br.BRCODE=d.BRANCH '+
//                         ' where d.DEPDATE=:dref'+
//                         ' order by br.BRDESC' );
//       qrybranch.ParamByName('dref').DataType:=tfieldtype.ftDate;
//       qrybranch.ParamByName('dref').AsDate:=FrmParam01.pdate;
//       qrybranch.Active:=true;
//         if FrmParam01.code<>'' then
//         begin
//           qrybranch.Filtered:=false;
//           qrybranch.Filter:='BRANCH='''+FrmParam01.code+'''';
//           qrybranch.Filtered:=true;
//         end;
//       tbldata.Active:=false;
//       tbldata.UpdateOptions.LockMode := lmNone;
//       tbldata.CopyDataSet(qrybranch, [coStructure, coRestart, coAppend]);
//       tbldata.Active:=true;
//       tbldata.First;
//       frxDBDataset4.DataSet:=tbldata;
//       frxRep.LoadFromFile(dm.pathapp+'\Reports\repMonthBranchDeposits.fr3');
//       frxRep.PrintOptions.ShowDialog := True;
//       repname:='repMonthBranchDeposits.fr3';
//       frxRep.ShowReport();
//   end;

FrmParam01.Free;
end;

procedure TFrmReports.dxBarButton5Click(Sender: TObject);
begin
Application.CreateForm(TFrmParam01, FrmParam01);
FrmParam01.op:=1;
FrmParam01.ophelp:=4;
FrmParam01.oprint:=3;//Company Daily
FrmParam01.ShowModal;
//repname:='';
//if not FrmParam01.swcancel then
//  begin
//       qrycomp.Filtered:=false;
//       qrycomp.Active:=false;
//       qrycomp.SQL.Clear;
//       qrycomp.SQL.Add('SELECT d.*, c.CODESC  from deposit d '+
//                       ' LEFT JOIN company c on c.COCODE=d.company '+
//                       ' where d.DEPDATE=:dref'+
//                       ' order by c.CODESC ' );
//       qrycomp.ParamByName('dref').DataType:=tfieldtype.ftDate;
//       qrycomp.ParamByName('dref').AsDate:=FrmParam01.pdate;
//       qrycomp.Active:=true;
//       if FrmParam01.code<>'' then
//         begin
//           qrycomp.Filtered:=false;
//           qrycomp.Filter:='company='''+FrmParam01.code+'''';
//           qrycomp.Filtered:=true;
//         end;
//       tbldata.Active:=false;
//       tbldata.UpdateOptions.LockMode := lmNone;
//       tbldata.CopyDataSet(qrycomp, [coStructure, coRestart, coAppend]);
//       tbldata.Active:=true;
//       tbldata.First;
//       frxDBDataset2.DataSet:=tbldata;
//       frxRep.LoadFromFile(dm.pathapp+'\Reports\repMonthCompDeposits.fr3');
//       frxRep.PrintOptions.ShowDialog := True;
//       repname:='repMonthCompDeposits.fr3';
//       frxRep.ShowReport();
//   end;
FrmParam01.Free;
end;

procedure TFrmReports.dxBarButton6Click(Sender: TObject);
begin
Application.CreateForm(TFrmParam01, FrmParam01);
FrmParam01.op:=2;
FrmParam01.ophelp:=4;
FrmParam01.oprint:=6;
FrmParam01.ShowModal;
//repname:='';
//if not FrmParam01.swcancel then
//  begin
//       qrycomp.Filtered:=false;
//       qrycomp.Active:=false;
//       qrycomp.ParamByName('year').AsInteger:=FrmParam01.year;
//       qrycomp.ParamByName('mth').AsInteger:=FrmParam01.mth;
//       qrycomp.Active:=true;
//        if FrmParam01.code<>'' then
//         begin
//           qrycomp.Filtered:=false;
//           qrycomp.Filter:='company='''+FrmParam01.code+'''';
//           qrycomp.Filtered:=true;
//         end;
//       tbldata.Active:=false;
//       tbldata.UpdateOptions.LockMode := lmNone;
//       tbldata.CopyDataSet(qrycomp, [coStructure, coRestart, coAppend]);
//       tbldata.Active:=true;
//
//       tbldata.First;
//       frxDBDataset2.DataSet:=tbldata;
//       frxRep.LoadFromFile(dm.pathapp+'\Reports\repMonthCompDeposits.fr3');
//       frxRep.PrintOptions.ShowDialog := True;
//       repname:='repMonthCompDeposits.fr3';
//       frxRep.ShowReport();
//   end;



FrmParam01.Free;
end;

procedure TFrmReports.dxBarButton7Click(Sender: TObject);
begin
Application.CreateForm(TFrmParam01, FrmParam01);
FrmParam01.op:=3;
FrmParam01.ophelp:=5;
FrmParam01.oprint:=8;
FrmParam01.ShowModal;
//repname:='';
//if not FrmParam01.swcancel then
//  begin
//       qryregion.Filtered:=false;
//       qryregion.Active:=false;
//       qryregion.SQL.Clear;
//       qryregion.SQL.Add('SELECT d.*, r.RGDESC  from deposit d ' +
//                         ' LEFT JOIN region r on r.RGCODE=d.REGION  '+
//                         ' where Year(d.DEPDATE)=:year'+
//                         ' order by r.RGDESC,d.DEPDATE ' ) ;
//       qryregion.ParamByName('year').DataType:=tfieldtype.ftInteger;
//       qryregion.ParamByName('year').AsInteger:=FrmParam01.year;
//       qryregion.Active:=true;
//       if FrmParam01.code<>'' then
//         begin
//           qryregion.Filtered:=false;
//           qryregion.Filter:='REGION='''+FrmParam01.code+'''';
//           qryregion.Filtered:=true;
//         end;
//       tbldata.Active:=false;
//       tbldata.UpdateOptions.LockMode := lmNone;
//       tbldata.CopyDataSet(qryregion, [coStructure, coRestart, coAppend]);
//       tbldata.Active:=true;
//       tbldata.First;
//       frxDBDataset3.DataSet:=tbldata;
//       frxRep.LoadFromFile(dm.pathapp+'\Reports\repMonthRegionDeposits.fr3');
//       frxRep.PrintOptions.ShowDialog := True;
//       repname:='repMonthRegionDeposits.fr3';
//       frxRep.ShowReport();
//   end;

FrmParam01.Free;
end;

procedure TFrmReports.dxBarButton8Click(Sender: TObject);
begin
Application.CreateForm(TFrmParam01, FrmParam01);
FrmParam01.op:=3;
FrmParam01.ophelp:=2;
FrmParam01.oprint:=9;
FrmParam01.ShowModal;
//repname:='';
//if not FrmParam01.swcancel then
//  begin
//       qrybranch.Filtered:=false;
//       qrybranch.Active:=false;
//       qrybranch.SQL.Clear;
//       qrybranch.SQL.Add('SELECT d.*, br.BRDESC from deposit d '+
//                         ' LEFT JOIN branch br on br.BRCODE=d.BRANCH '+
//                         ' where YEAR(d.DEPDATE)=:year'+
//                         ' order by br.BRDESC,d.DEPDATE' );
//       qrybranch.ParamByName('year').DataType:=tfieldtype.ftInteger;
//       qrybranch.ParamByName('year').AsInteger:=FrmParam01.year;
//       qrybranch.Active:=true;
//         if FrmParam01.code<>'' then
//         begin
//           qrybranch.Filtered:=false;
//           qrybranch.Filter:='BRANCH='''+FrmParam01.code+'''';
//           qrybranch.Filtered:=true;
//         end;
//       tbldata.Active:=false;
//       tbldata.UpdateOptions.LockMode := lmNone;
//       tbldata.CopyDataSet(qrybranch, [coStructure, coRestart, coAppend]);
//       tbldata.Active:=true;
//       tbldata.First;
//       frxDBDataset4.DataSet:=tbldata;
//       frxRep.LoadFromFile(dm.pathapp+'\Reports\repMonthBranchDeposits.fr3');
//       frxRep.PrintOptions.ShowDialog := True;
//       repname:='repMonthBranchDeposits.fr3';
//       frxRep.ShowReport();
//   end;
FrmParam01.Free;
end;

procedure TFrmReports.dxBarButton9Click(Sender: TObject);
begin
Application.CreateForm(TFrmParam01, FrmParam01);
FrmParam01.op:=3;
FrmParam01.ophelp:=4;
FrmParam01.oprint:=10;
FrmParam01.ShowModal;
//repname:='';
//if not FrmParam01.swcancel then
//  begin
//       qrycomp.Filtered:=false;
//       qrycomp.Active:=false;
//       qrycomp.SQL.Clear;
//       qrycomp.SQL.Add('SELECT d.*, c.CODESC  from deposit d '+
//                       ' LEFT JOIN company c on c.COCODE=d.company '+
//                       ' where year(d.DEPDATE)=:year'+
//                       ' order by c.CODESC,d.DEPDATE ' );
//       qrycomp.ParamByName('year').DataType:=tfieldtype.ftInteger;
//       qrycomp.ParamByName('year').AsDate:=FrmParam01.year;
//       qrycomp.Active:=true;
//       if FrmParam01.code<>'' then
//         begin
//           qrycomp.Filtered:=false;
//           qrycomp.Filter:='company='''+FrmParam01.code+'''';
//           qrycomp.Filtered:=true;
//         end;
//       tbldata.Active:=false;
//       tbldata.UpdateOptions.LockMode := lmNone;
//       tbldata.CopyDataSet(qrycomp, [coStructure, coRestart, coAppend]);
//       tbldata.Active:=true;
//       tbldata.First;
//       frxDBDataset2.DataSet:=tbldata;
//       frxRep.LoadFromFile(dm.pathapp+'\Reports\repMonthCompDeposits.fr3');
//       frxRep.PrintOptions.ShowDialog := True;
//       repname:='repMonthCompDeposits.fr3';
//       frxRep.ShowReport();
//   end;
FrmParam01.Free;
end;

procedure TFrmReports.FormClose(Sender: TObject; var Action: TCloseAction);
begin
release;
end;

procedure TFrmReports.FormShow(Sender: TObject);
var qryaux:Tfdquery;
begin
  qryaux:=Tfdquery.Create(self);
  qryaux.Connection:=dm.cnnmy;
  qryaux.SQL.Clear;
  qryaux.SQL.Add('SELECT DISTINCT YEAR(d.DEPDATE) year  FROM deposit d '+
                 ' where d.DEPDATE is not null and YEAR(d.DEPDATE)>=2020 '+
                 ' ORDER BY YEAR(d.DEPDATE) asc');
  qryaux.Active:=true;
  while not qryaux.Eof do
  begin
     cmbyear.Properties.Items.Add(qryaux.FieldByName('year').AsString);
     qryaux.Next;
  end;
  cmbyear.Text:= yearof(now).ToString;
  cmbmonth.ItemIndex:= monthof(now)-1;
fromdate.date:=now;
end;

end.
