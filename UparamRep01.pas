unit UparamRep01;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, cxEdit, Vcl.ComCtrls, dxCore, cxDateUtils,
  dxSkinsCore, dxSkinsDefaultPainters, cxDropDownEdit, cxTextEdit, cxMaskEdit,
  cxCalendar, Vcl.StdCtrls, Vcl.Menus, cxButtons, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  Data.DB, FireDAC.Comp.DataSet, FireDAC.Comp.Client,dateutils, Vcl.Buttons,
  sBitBtn, frxClass, frxDBSet, frxDesgn, frxExportXLSX, frxExportBaseDialog,
  frxExportPDF;

type
  TFrmParam01 = class(TForm)
    GroupBox1: TGroupBox;
    Label1: TLabel;
    fromdate: TcxDateEdit;
    Label3: TLabel;
    cmbyear: TcxComboBox;
    Label4: TLabel;
    cmbmonth: TcxComboBox;
    btncancel: TcxButton;
    btnok: TcxButton;
    FDQuery1: TFDQuery;
    Lbldesc: TLabel;
    btnhelp: TsBitBtn;
    txtdesc: TcxTextEdit;
    btnedit: TcxButton;
    frxPDFExport1: TfrxPDFExport;
    frxRep: TfrxReport;
    frxXLSXExport1: TfrxXLSXExport;
    frxDesigner1: TfrxDesigner;
    frxDBDataset1: TfrxDBDataset;
    qry1: TFDQuery;
    tbldata: TFDMemTable;
    frxDBDataset2: TfrxDBDataset;
    qrycomp: TFDQuery;
    frxDBDataset3: TfrxDBDataset;
    qryregion: TFDQuery;
    frxDBDataset4: TfrxDBDataset;
    qrybranch: TFDQuery;
    frxDBDataset5: TfrxDBDataset;
    qryscheme: TFDQuery;
    chkall: TCheckBox;
    procedure btncancelClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnhelpClick(Sender: TObject);
    procedure btnokClick(Sender: TObject);
    procedure btneditClick(Sender: TObject);
    procedure chkallClick(Sender: TObject);
  private
    { Private declarations }
      repname:string;
      code,desc:string;
      mth,year:integer;
      pdate:tdatetime;
  public
    { Public declarations }
    op,ophelp, oprint:integer;
    swcancel:boolean;
  end;

var
  FrmParam01: TFrmParam01;


implementation

{$R *.dfm}

uses Udm,uhelp;


procedure TFrmParam01.btncancelClick(Sender: TObject);
begin
swcancel:=true;
close;
end;

procedure TFrmParam01.btneditClick(Sender: TObject);
begin
if repname='' then exit;
   frxRep.LoadFromFile(dm.pathapp+'\Reports\'+repname);
   frxRep.DesignReport();
end;

procedure TFrmParam01.btnhelpClick(Sender: TObject);
begin
Application.CreateForm(TFrmhelp, Frmhelp);
Frmhelp.op:=ophelp;
Frmhelp.ShowModal;
if Frmhelp.idrecord>=0 then
  begin
  case ophelp of
   1: begin//Schemes
       code:=Frmhelp.tblview1.DataController.GetItemByFieldName('SCHEME').EditValue;
       desc:=Frmhelp.tblview1.DataController.GetItemByFieldName('SCDESC').EditValue;
     end;
   2: begin//Branches
       code:=Frmhelp.tblview1.DataController.GetItemByFieldName('BRCODE').EditValue;
       desc:=Frmhelp.tblview1.DataController.GetItemByFieldName('BRDESC').EditValue;
     end;
   4: begin //Companies
       code:=Frmhelp.tblview1.DataController.GetItemByFieldName('COCODE').EditValue;
       desc:=Frmhelp.tblview1.DataController.GetItemByFieldName('CODESC').EditValue;
     end;
   5: begin //Regions
       code:=Frmhelp.tblview1.DataController.GetItemByFieldName('RGCODE').EditValue;
       desc:=Frmhelp.tblview1.DataController.GetItemByFieldName('RGDESC').EditValue;
     end;
  end;
    txtdesc.Text:=desc;
  end;

end;

procedure TFrmParam01.btnokClick(Sender: TObject);
var mthcurrent,disMth:integer;
 totalBr:real;
 qryaux:tfdquery;
 dfrom,dto:tdatetime;
begin
 case op of
  2: begin
   if cmbyear.Text='' then
     begin
       messagedlg('Select the Year!!!',mtwarning,[mbok],0);
       exit;
     end;
     if cmbmonth.Text='' then
     begin
       messagedlg('Select the Month!!!',mtwarning,[mbok],0);
       exit;
     end;

   end;

   3: begin
     if cmbyear.Text='' then
     begin
       messagedlg('Select the Year!!!',mtwarning,[mbok],0);
       exit;
     end;
   end;
 end;
   if not chkall.Checked and  (txtdesc.Text='') then
   begin
     btnhelp.SetFocus;
     messagedlg('Select the Parameter!!!',mtwarning,[mbok],0);
    exit;
   end;

//if txtdesc.Text='' then
//   begin
//     messagedlg('Select the Parameter!!!',mtwarning,[mbok],0);
//     exit;
//   end;
 mth:=cmbmonth.ItemIndex+1;
 year:=strtoint(cmbyear.Text);
 pdate:=fromdate.Date;
 //repname:='';
 case oprint of

 1: begin
       qryregion.Filtered:=false;
       qryregion.Active:=false;
       qryregion.SQL.Clear;
       qryregion.SQL.Add('SELECT d.*, r.RGDESC  from deposit d ' +
                         ' LEFT JOIN region r on r.RGCODE=d.REGION  '+
                         ' where cast(d.DEPDATE as date)=cast(:dref as date)'+
                         ' order by r.RGDESC,d.DEPDATE ' ) ;
       qryregion.ParamByName('dref').DataType:=tfieldtype.ftDateTime;
       qryregion.ParamByName('dref').AsDateTime:=pdate;
       qryregion.Active:=true;
       if FrmParam01.code<>'' then
         begin
           qryregion.Filtered:=false;
           qryregion.Filter:='REGION='''+code+'''';
           qryregion.Filtered:=true;
         end;
       tbldata.Active:=false;
       tbldata.UpdateOptions.LockMode := lmNone;
       tbldata.CopyDataSet(qryregion, [coStructure, coRestart, coAppend]);
       tbldata.Active:=true;
       tbldata.First;
       frxDBDataset3.DataSet:=tbldata;
       frxRep.LoadFromFile(dm.pathapp+'\Reports\repMonthRegionDeposits.fr3');
       frxRep.Variables.Variables['title'] := QuotedStr('Daily deposits by region for all regions :'+formatdatetime('dd-MMM-yyyy',pdate));

       frxRep.PrintOptions.ShowDialog := True;
//       repname:='repMonthRegionDeposits.fr3';
       frxRep.ShowReport();

  end;
  2: begin
       qrybranch.Filtered:=false;
       qrybranch.Active:=false;
       qrybranch.SQL.Clear;
       qrybranch.SQL.Add('SELECT d.*, br.BRDESC from deposit d '+
                         ' LEFT JOIN branch br on br.BRCODE=d.BRANCH '+
                         ' where cast(d.DEPDATE as date)=cast(:dref as date)'+
                         ' order by br.BRDESC' );
       qrybranch.ParamByName('dref').DataType:=tfieldtype.ftDateTime;
       qrybranch.ParamByName('dref').AsDateTime:=pdate;
       qrybranch.Active:=true;
         if FrmParam01.code<>'' then
         begin
           qrybranch.Filtered:=false;
           qrybranch.Filter:='BRANCH='''+code+'''';
           qrybranch.Filtered:=true;
         end;
       tbldata.Active:=false;
       tbldata.UpdateOptions.LockMode := lmNone;
       tbldata.CopyDataSet(qrybranch, [coStructure, coRestart, coAppend]);
       tbldata.Active:=true;
       tbldata.First;
       frxDBDataset4.DataSet:=tbldata;
       frxRep.LoadFromFile(dm.pathapp+'\Reports\repMonthBranchDeposits.fr3');
       frxRep.Variables.Variables['title'] := QuotedStr('Daily deposits by branch for all branches :'+formatdatetime('dd-MMM-yyyy',pdate));

       frxRep.PrintOptions.ShowDialog := True;
//       repname:='repMonthBranchDeposits.fr3';
       frxRep.ShowReport();
     end;
  3: begin
       qrycomp.Filtered:=false;
       qrycomp.Active:=false;
       qrycomp.SQL.Clear;
       qrycomp.SQL.Add('SELECT d.*, c.CODESC  from deposit d '+
                       ' LEFT JOIN company c on c.COCODE=d.company '+
                       ' where cast(d.DEPDATE as date)=cast(:dref as date)'+
                       ' order by c.CODESC ' );
       qrycomp.ParamByName('dref').DataType:=tfieldtype.ftDateTime;
       qrycomp.ParamByName('dref').AsDateTime:=pdate;
       qrycomp.Active:=true;
       if FrmParam01.code<>'' then
         begin
           qrycomp.Filtered:=false;
           qrycomp.Filter:='company='''+code+'''';
           qrycomp.Filtered:=true;
         end;
       tbldata.Active:=false;
       tbldata.UpdateOptions.LockMode := lmNone;
       tbldata.CopyDataSet(qrycomp, [coStructure, coRestart, coAppend]);
       tbldata.Active:=true;
       tbldata.First;
       frxDBDataset2.DataSet:=tbldata;
       frxRep.LoadFromFile(dm.pathapp+'\Reports\repMonthCompDeposits.fr3');
       frxRep.Variables.Variables['title'] := QuotedStr('Daily deposits by company for all companies :'+formatdatetime('dd-MMM-yyyy',pdate));

       frxRep.PrintOptions.ShowDialog := True;
//       repname:='repMonthCompDeposits.fr3';
       frxRep.ShowReport();

     end;
   //monthly
   4: begin  //Region
        qryregion.Filtered:=false;
       qryregion.Active:=false;
       qryregion.ParamByName('year').AsInteger:=year;
       qryregion.ParamByName('mth').AsInteger:=mth;
       qryregion.Active:=true;
       if FrmParam01.code<>'' then
         begin
           qryregion.Filtered:=false;
           qryregion.Filter:='REGION='''+code+'''';
           qryregion.Filtered:=true;
         end;
       tbldata.Active:=false;
       tbldata.UpdateOptions.LockMode := lmNone;
       tbldata.CopyDataSet(qryregion, [coStructure, coRestart, coAppend]);
       tbldata.Active:=true;

       tbldata.First;
       frxDBDataset3.DataSet:=tbldata;
       frxRep.LoadFromFile(dm.pathapp+'\Reports\repMonthRegionDeposits.fr3');
       frxRep.Variables.Variables['title'] := QuotedStr('Monthly deposits by region for all regions :'+cmbmonth.Text+' - '+cmbyear.Text);

       frxRep.PrintOptions.ShowDialog := True;
//       repname:='repMonthRegionDeposits.fr3';
       frxRep.ShowReport();
      end;

    5:begin  //Branch
        qrybranch.Filtered:=false;
       qrybranch.Active:=false;
       qrybranch.ParamByName('year').AsInteger:=year;
       qrybranch.ParamByName('mth').AsInteger:=mth;
       qrybranch.Active:=true;
         if FrmParam01.code<>'' then
         begin
           qrybranch.Filtered:=false;
           qrybranch.Filter:='BRANCH='''+code+'''';
           qrybranch.Filtered:=true;
         end;
       tbldata.Active:=false;
       tbldata.UpdateOptions.LockMode := lmNone;
       tbldata.CopyDataSet(qrybranch, [coStructure, coRestart, coAppend]);
       tbldata.Active:=true;
       tbldata.First;
       frxDBDataset4.DataSet:=tbldata;
       frxRep.LoadFromFile(dm.pathapp+'\Reports\repMonthBranchDeposits.fr3');
       frxRep.Variables.Variables['title'] := QuotedStr('Monthly deposits by branch for all branches :'+cmbmonth.Text+' - '+cmbyear.Text);

       frxRep.PrintOptions.ShowDialog := True;
//       repname:='repMonthBranchDeposits.fr3';
       frxRep.ShowReport();

     end;
     6:begin  //Companies Monthly
       qrycomp.Filtered:=false;
       qrycomp.Active:=false;
       qrycomp.ParamByName('year').AsInteger:=year;
       qrycomp.ParamByName('mth').AsInteger:=mth;
       qrycomp.Active:=true;
        if FrmParam01.code<>'' then
         begin
           qrycomp.Filtered:=false;
           qrycomp.Filter:='company='''+code+'''';
           qrycomp.Filtered:=true;
         end;
       tbldata.Active:=false;
       tbldata.UpdateOptions.LockMode := lmNone;
       tbldata.CopyDataSet(qrycomp, [coStructure, coRestart, coAppend]);
       tbldata.Active:=true;

       tbldata.First;
       frxDBDataset2.DataSet:=tbldata;
       frxRep.LoadFromFile(dm.pathapp+'\Reports\repMonthCompDeposits.fr3');
       frxRep.Variables.Variables['title'] := QuotedStr('Monthly deposits by company for all companies :'+cmbmonth.Text+' - '+cmbyear.Text);

       frxRep.PrintOptions.ShowDialog := True;
//       repname:='repMonthCompDeposits.fr3';
       frxRep.ShowReport();

       end;
       7:begin  //Schemes
        qryscheme.Filtered:=false;
       qryscheme.Active:=false;
       qryscheme.ParamByName('year').AsInteger:=year;
       qryscheme.ParamByName('mth').AsInteger:=mth;
       qryscheme.Active:=true;
         if FrmParam01.code<>'' then
         begin
           qryscheme.Filtered:=false;
           qryscheme.Filter:='COSCHEME='''+code+'''';
           qryscheme.Filtered:=true;
         end;
       tbldata.Active:=false;
       tbldata.UpdateOptions.LockMode := lmNone;
       tbldata.CopyDataSet(qryscheme, [coStructure, coRestart, coAppend]);
       tbldata.Active:=true;
       tbldata.First;
       frxDBDataset5.DataSet:=tbldata;
       frxRep.LoadFromFile(dm.pathapp+'\Reports\repMonthSchemeDeposits.fr3');
       frxRep.Variables.Variables['title'] := QuotedStr('Monthly deposits by scheme for all schemes :'+cmbmonth.Text+' - '+cmbyear.Text);

       frxRep.PrintOptions.ShowDialog := True;
//       repname:='repMonthSchemeDeposits.fr3';
       frxRep.ShowReport();
       end;
     //Yearly
     8:begin  // Region

       qryregion.Filtered:=false;
       qryregion.Active:=false;
       qryregion.SQL.Clear;
       qryregion.SQL.Add('SELECT d.*, r.RGDESC  from deposit d ' +
                         ' LEFT JOIN region r on r.RGCODE=d.REGION  '+
                         ' where extract(Year from d.DEPDATE)=:year'+
                         ' order by r.RGDESC,d.DEPDATE ' ) ;
       qryregion.ParamByName('year').DataType:=tfieldtype.ftInteger;
       qryregion.ParamByName('year').AsInteger:=year;
       qryregion.Active:=true;
       if FrmParam01.code<>'' then
         begin
           qryregion.Filtered:=false;
           qryregion.Filter:='REGION='''+code+'''';
           qryregion.Filtered:=true;
         end;
       tbldata.Active:=false;
       tbldata.UpdateOptions.LockMode := lmNone;
       tbldata.CopyDataSet(qryregion, [coStructure, coRestart, coAppend]);
       tbldata.Active:=true;
       tbldata.First;
       frxDBDataset3.DataSet:=tbldata;
       frxRep.LoadFromFile(dm.pathapp+'\Reports\repMonthRegionDeposits.fr3');
       frxRep.Variables.Variables['title'] := QuotedStr('Yearly deposits by region for all regions :'+cmbyear.Text);

       frxRep.PrintOptions.ShowDialog := True;
//       repname:='repMonthRegionDeposits.fr3';
       frxRep.ShowReport();

       end;
     9:begin   //Branch
       qrybranch.Filtered:=false;
       qrybranch.Active:=false;
       qrybranch.SQL.Clear;
       qrybranch.SQL.Add('SELECT d.*, br.BRDESC from deposit d '+
                         ' LEFT JOIN branch br on br.BRCODE=d.BRANCH '+
                         ' where extract(YEAR from d.DEPDATE)=:year'+
                         ' order by br.BRDESC,d.DEPDATE' );
       qrybranch.ParamByName('year').DataType:=tfieldtype.ftInteger;
       qrybranch.ParamByName('year').AsInteger:=year;
       qrybranch.Active:=true;
         if FrmParam01.code<>'' then
         begin
           qrybranch.Filtered:=false;
           qrybranch.Filter:='BRANCH='''+code+'''';
           qrybranch.Filtered:=true;
         end;
       tbldata.Active:=false;
       tbldata.UpdateOptions.LockMode := lmNone;
       tbldata.CopyDataSet(qrybranch, [coStructure, coRestart, coAppend]);
       tbldata.Active:=true;
       tbldata.First;
       frxDBDataset4.DataSet:=tbldata;
       frxRep.LoadFromFile(dm.pathapp+'\Reports\repMonthBranchDeposits.fr3');
       frxRep.Variables.Variables['title'] := QuotedStr('Yearly deposits by branch for all branches :'+cmbyear.Text);

       frxRep.PrintOptions.ShowDialog := True;
//       repname:='repMonthBranchDeposits.fr3';
       frxRep.ShowReport();

       end;
     10:begin  //Companies
       qrycomp.Filtered:=false;
       qrycomp.Active:=false;
       qrycomp.SQL.Clear;
       qrycomp.SQL.Add('SELECT d.*, c.CODESC  from deposit d '+
                       ' LEFT JOIN company c on c.COCODE=d.company '+
                       ' where extract(year from d.DEPDATE)=:year'+
                       ' order by c.CODESC,d.DEPDATE ' );
       qrycomp.ParamByName('year').DataType:=tfieldtype.ftInteger;
       qrycomp.ParamByName('year').AsInteger:=year;
       qrycomp.Active:=true;
       if FrmParam01.code<>'' then
         begin
           qrycomp.Filtered:=false;
           qrycomp.Filter:='company='''+code+'''';
           qrycomp.Filtered:=true;
         end;
       tbldata.Active:=false;
       tbldata.UpdateOptions.LockMode := lmNone;
       tbldata.CopyDataSet(qrycomp, [coStructure, coRestart, coAppend]);
       tbldata.Active:=true;
       tbldata.First;
       frxDBDataset2.DataSet:=tbldata;
       frxRep.LoadFromFile(dm.pathapp+'\Reports\repMonthCompDeposits.fr3');
       frxRep.Variables.Variables['title'] := QuotedStr('Yearly deposits by company for all companies :'+cmbyear.Text);

       frxRep.PrintOptions.ShowDialog := True;
//       repname:='repMonthCompDeposits.fr3';
       frxRep.ShowReport();

     end;
     11:begin
       qry1.Filtered:=false;
          qry1.Active:=false;
       qry1.ParamByName('dfrom').AsDateTime:=fromdate.Date;
       qry1.Active:=true;

         if code<>'' then
         begin
           qry1.Filtered:=false;
           qry1.Filter:='BRANCH='''+code+'''';
           qry1.Filtered:=true;
         end;
       tbldata.Active:=false;
       tbldata.UpdateOptions.LockMode := lmNone;
       tbldata.CopyDataSet(qry1, [coStructure, coRestart, coAppend]);
       tbldata.Active:=true;
       tbldata.First;
       mthcurrent:=monthof(fromdate.Date);

       //+180
         dfrom:=IncDay(fromdate.Date, -360); ;
         dto:=IncDay(fromdate.Date,-180);
        qryaux:=tfdquery.Create(self);
        qryaux.Connection:=dm.cnnsql;
        qryaux.SQL.Add('SELECT d.REGION,r.RGDESC,d.BRANCH,br.BRDESC,'+
                          ' SUM(d.AMOUNT) amount'+
                          ' from deposit d '+
                          ' left JOIN region r on r.RGCODE=d.REGION '+
                          ' LEFT JOIN branch br on br.BRCODE=d.BRANCH '  +
                          ' WHERE d.DEPDATE BETWEEN  :dfrom '+
                          '  and  :dto  '+
                          ' GROUP BY d.REGION,r.RGDESC,d.BRANCH,br.BRDESC '+
                          ' ORDER BY d.REGION');
         qryaux.ParamByName('dfrom').DataType:=tfieldtype.ftDateTime;
         qryaux.ParamByName('dto').DataType:=tfieldtype.ftDateTime;
         qryaux.ParamByName('dfrom').AsDateTime:=dfrom;
         qryaux.ParamByName('dto').AsDateTime:=dfrom;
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

 end;


//close;
end;

procedure TFrmParam01.chkallClick(Sender: TObject);
begin
if chkall.Checked then
   begin
   btnhelp.Enabled:=false;
   txtdesc.Text:='';
   code:='';
   desc:='';
   end
   else
   begin
   btnhelp.Enabled:=true;
   txtdesc.Text:='';
   code:='';
   desc:='';
   end;
end;

procedure TFrmParam01.FormShow(Sender: TObject);
var qryaux:Tfdquery;
begin
  code:='';
  desc:='';
  swcancel:=false;
  qryaux:=Tfdquery.Create(self);
  qryaux.Connection:=dm.cnnfb;
  qryaux.SQL.Clear;
  qryaux.SQL.Add('SELECT DISTINCT extract(YEAR from d.DEPDATE) yeard  FROM deposit d '+
                 ' where d.DEPDATE is not null and extract(YEAR from d.DEPDATE)>=2000 '+
                 ' ORDER BY extract(YEAR from d.DEPDATE) asc');
  qryaux.Active:=true;
  while not qryaux.Eof do
  begin
     cmbyear.Properties.Items.Add(qryaux.FieldByName('yeard').AsString);
     qryaux.Next;
  end;
  cmbyear.Text:= yearof(now).ToString;
  cmbmonth.ItemIndex:= monthof(now)-1;
fromdate.date:=now;
  fromdate.Enabled:=false;
  cmbyear.Enabled:=false;
  cmbmonth.Enabled:=false;
case op of
   1:  begin
       fromdate.Enabled:=true;

      end;
   2:  begin
       cmbyear.Enabled:=true;
       cmbmonth.Enabled:=true;
      end;
   3:  begin
       cmbyear.Enabled:=true;

      end;

end;
case ophelp of
   1:  begin
       lbldesc.Caption:='Scheme :';

      end;
   2:  begin
       lbldesc.Caption:='Branch :';
      end;
   4:  begin
       lbldesc.Caption:='Company :';

      end;
   5:  begin
       lbldesc.Caption:='Region :';

      end;

end;
 case oprint of
  1,4,8:repname:='repMonthRegionDeposits.fr3';
  2,5,9:repname:='repMonthBranchDeposits.fr3';
  3,6,10:repname:='repMonthCompDeposits.fr3';
  7: repname:='repMonthSchemeDeposits.fr3';
  11:repname:='repAgingRegionBranch.fr3';

 end;

end;

end.
