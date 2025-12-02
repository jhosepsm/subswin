unit Udeposit;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, cxEdit, dxSkinsCore,
  dxSkinsDefaultPainters, Vcl.ComCtrls, dxCore, cxDateUtils, Vcl.StdCtrls,
  cxSpinEdit, cxMaskEdit, cxDropDownEdit, cxCalendar, Vcl.Buttons, sBitBtn,
  cxTextEdit, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, Data.DB, FireDAC.Comp.DataSet,
  FireDAC.Comp.Client, dateutils;

type
  TFrmdeposit = class(TForm)
    txtcompany: TcxTextEdit;
    btnhelp: TsBitBtn;
    Label1: TLabel;
    txtbranch: TcxTextEdit;
    Label2: TLabel;
    txtscheme: TcxTextEdit;
    Label3: TLabel;
    Label4: TLabel;
    dateDep: TcxDateEdit;
    Label5: TLabel;
    Page: TcxSpinEdit;
    Label6: TLabel;
    members: TcxSpinEdit;
    Label7: TLabel;
    weeks: TcxSpinEdit;
    Label8: TLabel;
    amount: TcxSpinEdit;
    Label9: TLabel;
    compContrib: TcxSpinEdit;
    Label10: TLabel;
    empContrib: TcxSpinEdit;
    Label11: TLabel;
    agency: TcxSpinEdit;
    GroupBox1: TGroupBox;
    Label12: TLabel;
    compContribSick: TcxSpinEdit;
    Label13: TLabel;
    levyContrib: TcxSpinEdit;
    btnsave: TsBitBtn;
    sBitBtn2: TsBitBtn;
    qrySave: TFDQuery;
    procedure sBitBtn2Click(Sender: TObject);
    procedure btnsaveClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure showdata;
    procedure btnhelpClick(Sender: TObject);
    function  verifyData:boolean;
    procedure txtcompanyKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);

  private
    { Private declarations }
    codcomp,codbranch,codscheme,codreg:string;
    sick,funeral,rand:real;
  public
    { Public declarations }
    op,id:integer;
    swsave:boolean;
  end;

var
  Frmdeposit: TFrmdeposit;

implementation

{$R *.dfm}

uses Udm,uhelp;

procedure TFrmdeposit.btnhelpClick(Sender: TObject);
 var qryaux:tfdquery;

begin
Application.CreateForm(TFrmhelp, Frmhelp);
Frmhelp.op:=4;
Frmhelp.ShowModal;
if Frmhelp.idrecord>=0 then
  begin
   txtcompany.Text:= Frmhelp.tblview1.DataController.GetItemByFieldName('CODESC').EditValue;
   codcomp:=Frmhelp.tblview1.DataController.GetItemByFieldName('COCODE').EditValue;
   codreg:=Frmhelp.tblview1.DataController.GetItemByFieldName('COREGION').EditValue;
   txtbranch.Text:= Frmhelp.tblview1.DataController.GetItemByFieldName('BRDESC').EditValue;
   codbranch:=Frmhelp.tblview1.DataController.GetItemByFieldName('COBRANCH').EditValue;
   txtscheme.Text:= Frmhelp.tblview1.DataController.GetItemByFieldName('SCDESC').EditValue;
   codscheme:=Frmhelp.tblview1.DataController.GetItemByFieldName('COSCHEME').EditValue;
   sick:=Frmhelp.tblview1.DataController.GetItemByFieldName('SICK').EditValue;
   funeral:=Frmhelp.tblview1.DataController.GetItemByFieldName('FUNERAL').EditValue;
   rand:=Frmhelp.tblview1.DataController.GetItemByFieldName('RAND').EditValue;

   qryaux:=tfdquery.Create(self);
   qryaux.Connection:=dm.cnnFB;

   qryaux.SQL.Add('select count(*) nro from deposit where company='''+codcomp+'''and '+
                  ' extract(MONTH from  DEPDATE)='+monthof(datedep.Date).ToString+
                  ' and extract(YEAR from DEPDATE)='+yearof(datedep.Date).ToString);
   qryaux.Active:=true;
   if not qryaux.Eof then
     page.Value:= qryaux.FieldByName('nro').AsInteger+1;


  end;
Frmhelp.Free;

end;
function TFrmdeposit.verifyData:boolean;
var qryaux:tfdquery;
   sql:string;
  // rand,sick,funeral,
  aux:real;
begin
 qryaux:=tfdquery.Create(self);
  qryaux.Connection:=dm.cnnFB;
   qryaux.Active:=false;
  result:=true;
  if txtcompany.Text='' then
   begin
     btnhelp.SetFocus;
     messagedlg('Select de company!!!',mtwarning, [mbok],0);
     result:=false;
     exit;
  end;
//   funeral:=compContrib.Value;
//   rand:=Empcontrib.Value;
//   sick:=compcontribsick.Value;

  if members.Value=0 then
   begin
     members.SetFocus;
     messagedlg('Members must to be more than 0 (Zero)!!!',mtwarning, [mbok],0);
     result:=false;
     exit;
  end;
  if Amount.Value=0 then
   begin
     Amount.SetFocus;
     messagedlg('Amount must to be more than 0 (Zero)!!!',mtwarning, [mbok],0);
     result:=false;
     exit;
  end;
     aux:=members.Value*(sick+funeral+rand) * weeks.Value;
   if(aux>amount.Value) then
    begin
     Amount.SetFocus;
     messagedlg('Amount insuficient for number of members!!!',mtwarning, [mbok],0);
     result:=false;
     exit;
     end;

  result:=true;

end;

procedure TFrmdeposit.btnsaveClick(Sender: TObject);
var sql:string;
  deploans,depself35,randfund,depsubs:real;
begin
if not verifydata then exit;
 if amount.Value>0 then
          begin
            deploans:=members.Value*sick*weeks.Value;
            depself35:=members.Value*funeral*weeks.Value;
            randfund:=members.Value*rand*weeks.Value;
            depsubs:=amount.Value -members.Value*(sick+funeral+rand)* weeks.Value;
          end
          else
          begin
           deploans:=members.Value*sick*weeks.Value*-1;
           depself35:=members.Value*funeral*weeks.Value*-1;
           randfund:=members.Value*rand*weeks.Value*-1;
           depsubs:=amount.Value +members.Value*(sick+funeral+rand)* weeks.Value;

          end;
 case op of
   1:begin


      sql:='INSERT INTO deposit(COMPANY,BRANCH,REGION,COSCHEME,'+
           'DEPDATE,AMOUNT,MEMBERS,PAGED,EMP_BURS,CO_BURS,AGENCY,AIDS,TEXTILE,DEPSUBS,'+
           'RANDFUND,DEPSELF35,DEPLOANS) ' +
           ' VALUES(:COMPANY,:BRANCH,:REGION,:COSCHEME,'+
           ':DEPDATE,:AMOUNT,:MEMBERS,:PAGED,:EMP_BURS,:CO_BURS,:AGENCY,'+
           ':AIDS,:TEXTILE,:DEPSUBS,:RANDFUND,:DEPSELF35,:DEPLOANS)';
       qrysave.SQL.Clear;
       qrysave.SQL.Add(sql);
       qrysave.ParamByName('COMPANY').DataType:=tfieldtype.ftString;
       qrysave.ParamByName('BRANCH').DataType:=tfieldtype.ftString;
       qrysave.ParamByName('REGION').DataType:=tfieldtype.ftString;
       qrysave.ParamByName('COSCHEME').DataType:=tfieldtype.ftString;
       qrysave.ParamByName('DEPDATE').DataType:=tfieldtype.ftDateTime;
       qrysave.ParamByName('AMOUNT').DataType:=tfieldtype.ftFloat;
       qrysave.ParamByName('MEMBERS').DataType:=tfieldtype.ftInteger;
       qrysave.ParamByName('PAGED').DataType:=tfieldtype.ftInteger;
       qrysave.ParamByName('EMP_BURS').DataType:=tfieldtype.ftFloat;
       qrysave.ParamByName('CO_BURS').DataType:=tfieldtype.ftFloat;
       qrysave.ParamByName('AGENCY').DataType:=tfieldtype.ftFloat;
       qrysave.ParamByName('AIDS').DataType:=tfieldtype.ftFloat;
       qrysave.ParamByName('TEXTILE').DataType:=tfieldtype.ftFloat;
       qrysave.ParamByName('DEPSUBS').DataType:=tfieldtype.ftFloat;
       qrysave.ParamByName('RANDFUND').DataType:=tfieldtype.ftFloat;
       qrysave.ParamByName('DEPSELF35').DataType:=tfieldtype.ftFloat;
       qrysave.ParamByName('DEPLOANS').DataType:=tfieldtype.ftFloat;




       qrysave.ParamByName('COMPANY').AsString:=codcomp;
       qrysave.ParamByName('BRANCH').AsString:=codbranch;
       qrysave.ParamByName('REGION').AsString:=codreg;
       qrysave.ParamByName('COSCHEME').AsString:=codscheme;
       qrysave.ParamByName('DEPDATE').asdatetime:=dateDep.Date;
       qrysave.ParamByName('AMOUNT').AsFloat:=amount.Value;
       qrysave.ParamByName('MEMBERS').AsInteger:=members.Value;
       qrysave.ParamByName('PAGED').AsInteger:=page.Value;
       qrysave.ParamByName('EMP_BURS').AsFloat:= empcontrib.Value;
       qrysave.ParamByName('CO_BURS').AsFloat:=compcontrib.Value;
       qrysave.ParamByName('AGENCY').AsFloat:=agency.Value;
       qrysave.ParamByName('AIDS').AsFloat:=levycontrib.Value;
       qrysave.ParamByName('TEXTILE').AsFloat:=compcontribsick.Value;
       qrysave.ParamByName('DEPSUBS').AsFloat:=depsubs;
       qrysave.ParamByName('RANDFUND').AsFloat:=randfund;
       qrysave.ParamByName('DEPSELF35').AsFloat:=depself35;
       qrysave.ParamByName('DEPLOANS').AsFloat:=deploans;
       qrysave.ExecSQL;

       swsave:=true;
       close;


  (*txtbranch.Text:=qry.FieldByName('BRDESC').AsString;
  txtscheme.Text:=qry.FieldByName('SCDESC').AsString;
  datedep.Date:= qry.FieldByName('DEPDATE').AsDateTime;
  amount.Value:= qry.FieldByName('AMOUNT').AsFloat;
  members.Value:= qry.FieldByName('MEMBERS').AsFloat;
  empcontrib.Value:= qry.FieldByName('EMP_BURS').AsFloat;
  compcontrib.Value:= qry.FieldByName('CO_BURS').AsFloat;
  agency.Value:= qry.FieldByName('AGENCY').AsFloat;
  levycontrib.Value:= qry.FieldByName('AIDS').AsFloat;
  compcontribsick.Value:= qry.FieldByName('DEPSUBS').AsFloat; *)
   end;
   2:begin    //edit
      sql:='UPDATE deposit set COMPANY=:COMPANY,BRANCH=:BRANCH,'+
           'REGION=:REGION,COSCHEME=:COSCHEME,'+
           'DEPDATE=:DEPDATE,AMOUNT=:AMOUNT,MEMBERS=:MEMBERS,PAGED=:PAGED,'+
           'EMP_BURS=:EMP_BURS,CO_BURS=:CO_BURS,AGENCY=:AGENCY,'+
           'AIDS=:AIDS,TEXTILE=:TEXTILE,DEPSUBS=:DEPSUBS,RANDFUND=:RANDFUND,'+
           'DEPSELF35=:DEPSELF35,DEPLOANS=:DEPLOANS '+
           'where ID=:CODE' ;
       qrysave.SQL.Clear;
       qrysave.SQL.Add(sql);
       qrysave.ParamByName('COMPANY').DataType:=tfieldtype.ftString;
       qrysave.ParamByName('BRANCH').DataType:=tfieldtype.ftString;
       qrysave.ParamByName('REGION').DataType:=tfieldtype.ftString;
       qrysave.ParamByName('COSCHEME').DataType:=tfieldtype.ftString;
       qrysave.ParamByName('DEPDATE').DataType:=tfieldtype.ftDateTime;
       qrysave.ParamByName('AMOUNT').DataType:=tfieldtype.ftFloat;
       qrysave.ParamByName('MEMBERS').DataType:=tfieldtype.ftInteger;
       qrysave.ParamByName('PAGED').DataType:=tfieldtype.ftInteger;
       qrysave.ParamByName('EMP_BURS').DataType:=tfieldtype.ftFloat;
       qrysave.ParamByName('CO_BURS').DataType:=tfieldtype.ftFloat;
       qrysave.ParamByName('AGENCY').DataType:=tfieldtype.ftFloat;
       qrysave.ParamByName('AIDS').DataType:=tfieldtype.ftFloat;
       qrysave.ParamByName('TEXTILE').DataType:=tfieldtype.ftFloat;
       qrysave.ParamByName('DEPSUBS').DataType:=tfieldtype.ftFloat;
       qrysave.ParamByName('RANDFUND').DataType:=tfieldtype.ftFloat;
       qrysave.ParamByName('DEPSELF35').DataType:=tfieldtype.ftFloat;
       qrysave.ParamByName('DEPLOANS').DataType:=tfieldtype.ftFloat;

       qrysave.ParamByName('CODE').DataType:=tfieldtype.ftString;

       qrysave.ParamByName('COMPANY').AsString:=codcomp;
       qrysave.ParamByName('BRANCH').AsString:=codbranch;
       qrysave.ParamByName('REGION').AsString:=codreg;
       qrysave.ParamByName('COSCHEME').AsString:=codscheme;
       qrysave.ParamByName('DEPDATE').asdatetime:=dateDep.Date;
       qrysave.ParamByName('AMOUNT').AsFloat:=amount.Value;
       qrysave.ParamByName('MEMBERS').AsInteger:=members.Value;
       qrysave.ParamByName('PAGED').AsInteger:=page.Value;
       qrysave.ParamByName('EMP_BURS').AsFloat:= empcontrib.Value;
       qrysave.ParamByName('CO_BURS').AsFloat:=compcontrib.Value;
       qrysave.ParamByName('AGENCY').AsFloat:=agency.Value;
       qrysave.ParamByName('AIDS').AsFloat:=levycontrib.Value;
       qrysave.ParamByName('TEXTILE').AsFloat:=compcontribsick.Value;
       qrysave.ParamByName('DEPSUBS').AsFloat:=depsubs;
       qrysave.ParamByName('RANDFUND').AsFloat:=randfund;
       qrysave.ParamByName('DEPSELF35').AsFloat:=depself35;
       qrysave.ParamByName('DEPLOANS').AsFloat:=deploans;
       qrysave.ParamByName('CODE').AsInteger:=id;
       qrysave.ExecSQL;

       swsave:=true;
       close;


   end;
 end;
end;
procedure TFrmdeposit.showdata;
var qry:tfdquery;
 begin
  qry:=tfdquery.Create(self);
  qry.Connection:=dm.cnnFB;
  qry.SQL.Add('Select d.*, c.CODESC compname , br.BRDESC , sc.SCDESC,'+
              'sc.SICK,sc.FUNERAL,sc.RAND '+
              ' from deposit d  '+
              ' INNER JOIN company c on c.COCODE=d.COMPANY '+
              ' LEFT JOIN  branch br on br.BRCODE=d.BRANCH '+
              ' LEFT JOIN  scheme  sc on sc.SCHEME= d.COSCHEME '+
              ' where d.ID='+id.ToString) ;
  qry.Active:=true;
  txtcompany.Text:=qry.FieldByName('compname').AsString;
  codcomp:=qry.FieldByName('COMPANY').AsString;
  txtbranch.Text:=qry.FieldByName('BRDESC').AsString;
  codbranch:=qry.FieldByName('BRANCH').AsString;
  txtscheme.Text:=qry.FieldByName('SCDESC').AsString;
  codscheme:=qry.FieldByName('COSCHEME').AsString;
  codreg:=qry.FieldByName('REGION').AsString;
  datedep.Date:= qry.FieldByName('DEPDATE').AsDateTime;
  amount.Value:= qry.FieldByName('AMOUNT').AsFloat;
  members.Value:= qry.FieldByName('MEMBERS').AsFloat;
  page.Value:= qry.FieldByName('PAGED').AsFloat;
  empcontrib.Value:= qry.FieldByName('EMP_BURS').AsFloat;
  compcontrib.Value:= qry.FieldByName('CO_BURS').AsFloat;
  agency.Value:= qry.FieldByName('AGENCY').AsFloat;
  levycontrib.Value:= qry.FieldByName('AIDS').AsFloat;
  compcontribsick.Value:= qry.FieldByName('TEXTILE').AsFloat;

   sick:=qry.FieldByName('SICK').AsFloat;
   funeral:=qry.FieldByName('FUNERAL').AsFloat;
   rand:=qry.FieldByName('RAND').AsFloat;

  //weeks.Value:= qry.FieldByName('WEEKS').AsFloat;



end;
procedure TFrmdeposit.txtcompanyKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
  var qryaux:tfdquery;
      code:string;
begin
if key=13 then
  begin
   if txtcompany.Text='' then exit;
     code:=txtcompany.Text;
    codcomp:='';
    codbranch:='';
    codscheme:='';
    codreg:= '';
    txtcompany.Text:='';
    txtbranch.Text:='';
    txtscheme.Text:='';
    sick:= 0;
    funeral:= 0;
    rand:= 0;
    qryaux:=tfdquery.Create(self);
    qryaux.Connection:=dm.cnnFB;
    qryaux.SQL.Add('SELECT c.COCODE,c.CODESC,c.COBRANCH,br.BRDESC,'+
                   ' c.COSCHEME, sc.SCDESC,c.COREGION ,sc.SICK,sc.FUNERAL,sc.RAND '+
                   ' from company c '+
                   '  LEFT JOIN branch br on br.BRCODE=c.COBRANCH '+
                   '  LEFT JOIN scheme sc on sc.SCHEME=c.COSCHEME '+
                   ' where STATUS=''OPEN'''+
                   ' and c.COCODE='''+code+ '''');
    qryaux.Active:=true;
     if not qryaux.Eof then
      begin
        codcomp:=qryaux.FieldByName('COCODE').AsString;
        codbranch:=qryaux.FieldByName('COBRANCH').AsString;
        codscheme:=qryaux.FieldByName('COSCHEME').AsString;
        codreg:= qryaux.FieldByName('COREGION').AsString;
        txtcompany.Text:=qryaux.FieldByName('CODESC').AsString;
        txtbranch.Text:=qryaux.FieldByName('BRDESC').AsString;
        txtscheme.Text:=qryaux.FieldByName('SCDESC').AsString;
        sick:= qryaux.FieldByName('SICK').AsFloat;
        funeral:= qryaux.FieldByName('FUNERAL').AsFloat;
        rand:= qryaux.FieldByName('RAND').AsFloat;
      end;
  end;

end;

procedure TFrmdeposit.FormShow(Sender: TObject);
begin
   datedep.Date:=now;
   swsave:=false;
   case op of
   1:begin
      caption:='Deposit - [New]';
   end;
   2:begin    //edit
      caption:='Deposit - [Edit]';
      showdata;
   end;
 end;
end;

procedure TFrmdeposit.sBitBtn2Click(Sender: TObject);
begin
close;
end;

end.
