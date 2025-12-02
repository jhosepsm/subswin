unit UCompany;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, cxEdit, dxSkinsCore,
  dxSkinsDefaultPainters, Vcl.ComCtrls, dxCore, cxDateUtils, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  Data.DB, FireDAC.Comp.DataSet, FireDAC.Comp.Client, Vcl.StdCtrls, cxSpinEdit,
  cxMaskEdit, cxDropDownEdit, cxCalendar, Vcl.Buttons, sBitBtn, cxTextEdit,
  cxMemo, cxGroupBox, cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox;

type
  TFrmcompany = class(TForm)
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    txtcompany: TcxTextEdit;
    btnhelpBranch: TsBitBtn;
    btnsave: TsBitBtn;
    sBitBtn2: TsBitBtn;
    qrySave: TFDQuery;
    txtcode: TcxTextEdit;
    Label14: TLabel;
    Label15: TLabel;
    cxGroupBox1: TcxGroupBox;
    memaddress: TcxMemo;
    Label4: TLabel;
    Label5: TLabel;
    txtpostcode: TcxTextEdit;
    Label6: TLabel;
    txtphone: TcxTextEdit;
    Label7: TLabel;
    txtfax: TcxTextEdit;
    txtcontact: TcxTextEdit;
    Label8: TLabel;
    cmbstatus: TcxComboBox;
    Label9: TLabel;
    Label10: TLabel;
    cmbgeneral: TcxComboBox;
    Label12: TLabel;
    cmbbargaCouncil: TcxComboBox;
    Label13: TLabel;
    txtsteward: TcxTextEdit;
    Label16: TLabel;
    txtmanager: TcxTextEdit;
    btnhelpSche: TsBitBtn;
    btnhelpCat: TsBitBtn;
    txtscheme: TcxTextEdit;
    txtbranch: TcxTextEdit;
    txtcateg: TcxTextEdit;
    txtemail1: TcxTextEdit;
    Label11: TLabel;
    Label17: TLabel;
    txtemail2: TcxTextEdit;
    Label18: TLabel;
    txtregion: TcxTextEdit;
    procedure FormShow(Sender: TObject);
    procedure sBitBtn2Click(Sender: TObject);
    procedure btnhelpScheClick(Sender: TObject);
    procedure btnhelpBranchClick(Sender: TObject);
    procedure btnhelpCatClick(Sender: TObject);
    function  verifyData:boolean;
    procedure btnsaveClick(Sender: TObject);
    procedure showdata;

  private
    { Private declarations }
    codbr,codcat,codsche,codreg:string;
  public
    { Public declarations }
    op:integer;
    code,id:string;
    swsave:boolean;
  end;

var
  Frmcompany: TFrmcompany;

implementation

{$R *.dfm}
uses uhelp, Udm;
function TFrmcompany.verifyData:boolean;
var qryaux:tfdquery;
   sql:string;
begin
 qryaux:=tfdquery.Create(self);
 qryaux.Connection:=dm.cnnFB;
 qryaux.Active:=false;
  result:=true;
  if txtcode.Text='' then
   begin
     txtcode.SetFocus;
     messagedlg('Enter the Code!!!',mtwarning, [mbok],0);
     result:=false;
     exit;
  end;
  case op of
    1: sql:='select * from company where COCODE='''+txtcode.Text+'''';
    2: sql:='select * from company where COCODE='''+txtcode.Text+''' and '+
             ' COCODE<>'''+code+'''';
  end;
  qryaux.SQL.Clear;
  qryaux.SQL.Add(sql);
  qryaux.Active:=true;
  if not qryaux.eof then
  begin
     txtcode.SetFocus;
     messagedlg('Exists other Company with same Code!!!',mtwarning, [mbok],0);
     result:=false;
     exit;
  end;

  if txtcompany.Text='' then
   begin
     txtcompany.SetFocus;
     messagedlg('Enter the Name!!!',mtwarning, [mbok],0);
     result:=false;
     exit;
  end;
  case op of
    1: sql:='select * from company where CODESC='''+txtcompany.Text+'''';
    2: sql:='select * from company where CODESC='''+txtcompany.Text+''' and '+
             ' COCODE<>'''+code+'''';
  end;
  qryaux.SQL.Clear;
  qryaux.SQL.Add(sql);
  qryaux.Active:=true;
  if not qryaux.eof then
  begin
     txtcompany.SetFocus;
     messagedlg('Exists other Company with same Name!!!',mtwarning, [mbok],0);
     result:=false;
     exit;
  end;
  if txtscheme.Text='' then
   begin
     btnhelpsche.SetFocus;
     messagedlg('Select the Scheme!!!',mtwarning, [mbok],0);
     result:=false;
     exit;
  end;
   if txtcateg.Text='' then
   begin
     btnhelpcat.SetFocus;
     messagedlg('Select the Category!!!',mtwarning, [mbok],0);
     result:=false;
     exit;
  end;
    if memaddress.Text='' then
   begin
     memaddress.SetFocus;
     messagedlg('Enter the Address!!!',mtwarning, [mbok],0);
     result:=false;
     exit;
  end;
   if txtpostcode.Text='' then
   begin
     txtpostcode.SetFocus;
     messagedlg('Enter the PostCode!!!',mtwarning, [mbok],0);
     result:=false;
     exit;
  end;
  if txtphone.Text='' then
   begin
     txtphone.SetFocus;
     messagedlg('Enter the Telephone/mobil!!!',mtwarning, [mbok],0);
     result:=false;
     exit;
  end;
  if txtcontact.Text='' then
   begin
     txtcontact.SetFocus;
     messagedlg('Enter the Contact!!!',mtwarning, [mbok],0);
     result:=false;
     exit;
  end;
  if cmbstatus.Text='' then
   begin
     cmbstatus.SetFocus;
     messagedlg('Select the Status!!!',mtwarning, [mbok],0);
     result:=false;
     exit;
  end;
  result:=true;

end;
 function getNewCode(codeBR:string):string;
 var qryaux:Tfdquery;
      nb,code:string;

 begin
     qryaux:=Tfdquery.Create(nil);
     qryaux.connection:=dm.cnnFB;
     qryaux.SQL.Add('SELECT  COUNT(*)+1 nro  from company where COBRANCH='''+codeBR+'''');
     qryaux.Active:=true;
     if not qryaux.Eof then
       begin
         nb:=qryaux.FieldByName('nro').AsString;
         case nb.Length of
          1: code:=codeBR+'00'+nb;
          2: code:=codeBR+'0'+nb;
          3: code:=codeBR+nb;
          end;
       end;


      result:=code;

 end;
procedure TFrmcompany.btnhelpBranchClick(Sender: TObject);
begin
Application.CreateForm(TFrmhelp, Frmhelp);
Frmhelp.op:=2;
Frmhelp.ShowModal;
if Frmhelp.idrecord>=0 then
  begin
   txtbranch.Text:= Frmhelp.tblview1.DataController.GetItemByFieldName('BRDESC').EditValue;
   codbr:=Frmhelp.tblview1.DataController.GetItemByFieldName('BRCODE').EditValue;
   codreg:=Frmhelp.tblview1.DataController.GetItemByFieldName('BRREGION').EditValue;
   txtregion.text:=Frmhelp.tblview1.DataController.GetItemByFieldName('RGDESC').EditValue;
//   if op=1 then
//     begin
//       txtcode.Text:=getNewCode(codbr);
//     end;
  end;
Frmhelp.Free;

end;

procedure TFrmcompany.btnhelpCatClick(Sender: TObject);
begin
Application.CreateForm(TFrmhelp, Frmhelp);
Frmhelp.op:=3;
Frmhelp.ShowModal;
if Frmhelp.idrecord>=0 then
  begin
   txtcateg.Text:= Frmhelp.tblview1.DataController.GetItemByFieldName('CAT_DESC').EditValue;
   codcat:=Frmhelp.tblview1.DataController.GetItemByFieldName('CATEGORY').EditValue;
  end;
Frmhelp.Free;
end;

procedure TFrmcompany.btnhelpScheClick(Sender: TObject);
begin
Application.CreateForm(TFrmhelp, Frmhelp);
Frmhelp.op:=1;
Frmhelp.ShowModal;
if Frmhelp.idrecord>=0 then
  begin
   txtscheme.Text:= Frmhelp.tblview1.DataController.GetItemByFieldName('SCDESC').EditValue;
   codsche:=Frmhelp.tblview1.DataController.GetItemByFieldName('SCHEME').EditValue;
  end;
Frmhelp.Free;

end;

procedure TFrmcompany.btnsaveClick(Sender: TObject);
var sql:string;
begin
if not verifydata then exit;

case op of
  1: begin
     qrysave.SQL.Clear;
     sql:='INSERT INTO company (COCODE,CODESC,LEGAL_NAME,COSCHEME,COBRANCH,COREGION,TAKEON,'+
          'ADDR1,POSTCODE,CONTACT,'+
          'TELEPHONE,FAX,CATEGORY,STATUS,CNCL_YN,MANAGER,STEWARD,GENERAL,EMAIL1,EMAIL2) '+
          ' VALUES(:COCODE,:CODESC,:LEGAL_NAME,:COSCHEME,:COBRANCH,:COREGION,:TAKEON,'+
          ':ADDR1,:POSTCODE,:CONTACT,'+
          ':TELEPHONE,:FAX,:CATEGORY,:STATUS,:CNCL_YN,:MANAGER,:STEWARD,:GENERAL,:EMAIL1,:EMAIL2)';

     qrysave.SQL.Add(sql);
     qrysave.ParamByName('COCODE').DataType:=Tfieldtype.ftString;
     qrysave.ParamByName('CODESC').DataType:=Tfieldtype.ftString;
     qrysave.ParamByName('LEGAL_NAME').DataType:=Tfieldtype.ftString;
     qrysave.ParamByName('COSCHEME').DataType:=Tfieldtype.ftString;
     qrysave.ParamByName('COBRANCH').DataType:=Tfieldtype.ftString;
     qrysave.ParamByName('COREGION').DataType:=Tfieldtype.ftString;
     qrysave.ParamByName('TAKEON').DataType:=Tfieldtype.ftDateTime;
     //qrysave.ParamByName('TAKEOFF').DataType:=Tfieldtype.ftdate;
     qrysave.ParamByName('ADDR1').DataType:=Tfieldtype.ftString;
     qrysave.ParamByName('POSTCODE').DataType:=Tfieldtype.ftString;
     qrysave.ParamByName('CONTACT').DataType:=Tfieldtype.ftString;
     qrysave.ParamByName('TELEPHONE').DataType:=Tfieldtype.ftString;
     qrysave.ParamByName('FAX').DataType:=Tfieldtype.ftString;
     qrysave.ParamByName('CATEGORY').DataType:=Tfieldtype.ftString;
     qrysave.ParamByName('STATUS').DataType:=Tfieldtype.ftString;
     qrysave.ParamByName('CNCL_YN').DataType:=Tfieldtype.ftBoolean;
     qrysave.ParamByName('MANAGER').DataType:=Tfieldtype.ftString;
     qrysave.ParamByName('STEWARD').DataType:=Tfieldtype.ftString;
     qrysave.ParamByName('GENERAL').DataType:=Tfieldtype.ftString;
     qrysave.ParamByName('EMAIL1').DataType:=Tfieldtype.ftString;
     qrysave.ParamByName('EMAIL2').DataType:=Tfieldtype.ftString;



     qrysave.ParamByName('COCODE').asstring:=txtcode.Text;
     qrysave.ParamByName('CODESC').asstring:=txtcompany.Text;
     qrysave.ParamByName('LEGAL_NAME').asstring:=txtcompany.Text;
     qrysave.ParamByName('COSCHEME').asstring:=codsche;
     qrysave.ParamByName('COBRANCH').asstring:=codbr;
     qrysave.ParamByName('COREGION').asstring:=codreg;
     qrysave.ParamByName('TAKEON').AsDateTime:=now;
     qrysave.ParamByName('ADDR1').asstring:=memaddress.Text;
     qrysave.ParamByName('POSTCODE').asstring:=txtpostcode.Text;
     qrysave.ParamByName('CONTACT').asstring:=txtcontact.Text;
     qrysave.ParamByName('TELEPHONE').asstring:=txtphone.Text;
     qrysave.ParamByName('FAX').asstring:=txtfax.Text;
     qrysave.ParamByName('CATEGORY').asstring:=codcat;
     qrysave.ParamByName('STATUS').asstring:=cmbstatus.Text;
     if(cmbbargacouncil.Text='YES') then
     qrysave.ParamByName('CNCL_YN').AsInteger:=1
     else
     qrysave.ParamByName('CNCL_YN').AsInteger:=0;

     qrysave.ParamByName('MANAGER').asstring:=txtmanager.Text;
     qrysave.ParamByName('STEWARD').asstring:=txtsteward.Text;
     qrysave.ParamByName('GENERAL').asstring:=cmbgeneral.Text;
     qrysave.ParamByName('EMAIL1').asstring:=txtemail1.Text;
     qrysave.ParamByName('EMAIL2').asstring:=txtemail2.Text;


     qrysave.ExecSQL;
     swsave:=true;
     close;
     end;
   2: begin
     qrysave.SQL.Clear;
       sql:='UPDATE company SET COCODE=:COCODE,CODESC=:CODESC,LEGAL_NAME=:LEGAL_NAME,'+
            'COSCHEME=:COSCHEME,COBRANCH=:COBRANCH,COREGION=:COREGION,'+
          'ADDR1=:ADDR1,POSTCODE=:POSTCODE,CONTACT=:CONTACT,TAKEOFF=:TAKEOFF,'+
          'TELEPHONE=:TELEPHONE,FAX=:FAX,CATEGORY=:CATEGORY,STATUS=:STATUS,'+
          'CNCL_YN=:CNCL_YN,MANAGER=:MANAGER,STEWARD=:STEWARD,GENERAL=:GENERAL '+
          ',EMAIL1=:EMAIL1,EMAIL2=:EMAIL2 '+
          ' where ID=:CODE ';


     qrysave.SQL.Add(sql);
     qrysave.ParamByName('COCODE').DataType:=Tfieldtype.ftString;
     qrysave.ParamByName('CODESC').DataType:=Tfieldtype.ftString;
     qrysave.ParamByName('LEGAL_NAME').DataType:=Tfieldtype.ftString;
     qrysave.ParamByName('COSCHEME').DataType:=Tfieldtype.ftString;
     qrysave.ParamByName('COBRANCH').DataType:=Tfieldtype.ftString;
     qrysave.ParamByName('COREGION').DataType:=Tfieldtype.ftString;
     qrysave.ParamByName('ADDR1').DataType:=Tfieldtype.ftString;
     qrysave.ParamByName('POSTCODE').DataType:=Tfieldtype.ftString;
     qrysave.ParamByName('CONTACT').DataType:=Tfieldtype.ftString;
     qrysave.ParamByName('TAKEOFF').DataType:=Tfieldtype.ftDateTime;
     qrysave.ParamByName('TELEPHONE').DataType:=Tfieldtype.ftString;
     qrysave.ParamByName('FAX').DataType:=Tfieldtype.ftString;
     qrysave.ParamByName('CATEGORY').DataType:=Tfieldtype.ftString;
     qrysave.ParamByName('STATUS').DataType:=Tfieldtype.ftString;
     qrysave.ParamByName('CNCL_YN').DataType:=Tfieldtype.ftBoolean;
     qrysave.ParamByName('MANAGER').DataType:=Tfieldtype.ftString;
     qrysave.ParamByName('STEWARD').DataType:=Tfieldtype.ftString;
     qrysave.ParamByName('GENERAL').DataType:=Tfieldtype.ftString;
     qrysave.ParamByName('EMAIL1').DataType:=Tfieldtype.ftString;
     qrysave.ParamByName('EMAIL2').DataType:=Tfieldtype.ftString;
     qrysave.ParamByName('CODE').DataType:=Tfieldtype.ftString;



     qrysave.ParamByName('COCODE').asstring:=txtcode.Text;
     qrysave.ParamByName('CODESC').asstring:=txtcompany.Text;
     qrysave.ParamByName('LEGAL_NAME').asstring:=txtcompany.Text;
     qrysave.ParamByName('COSCHEME').asstring:=codsche;
     qrysave.ParamByName('COBRANCH').asstring:=codbr;
     qrysave.ParamByName('COREGION').asstring:=codreg;
     qrysave.ParamByName('ADDR1').asstring:=memaddress.Text;
     qrysave.ParamByName('POSTCODE').asstring:=txtpostcode.Text;
     qrysave.ParamByName('CONTACT').asstring:=txtcontact.Text;
     qrysave.ParamByName('TELEPHONE').asstring:=txtphone.Text;
     qrysave.ParamByName('FAX').asstring:=txtfax.Text;
     qrysave.ParamByName('CATEGORY').asstring:=codcat;
     qrysave.ParamByName('STATUS').asstring:=cmbstatus.Text;
     if(cmbbargacouncil.Text='YES') then
     qrysave.ParamByName('CNCL_YN').AsInteger:=1
     else
     qrysave.ParamByName('CNCL_YN').AsInteger:=0;
     if(cmbstatus.Text<>'OPEN') then
     qrysave.ParamByName('TAKEOFF').AsDateTime:=now;

     qrysave.ParamByName('MANAGER').asstring:=txtmanager.Text;
     qrysave.ParamByName('STEWARD').asstring:=txtsteward.Text;
     qrysave.ParamByName('GENERAL').asstring:=cmbgeneral.Text;
     qrysave.ParamByName('EMAIL1').asstring:=txtemail1.Text;
     qrysave.ParamByName('EMAIL2').asstring:=txtemail2.Text;

     qrysave.ParamByName('CODE').asstring:=id;

     qrysave.ExecSQL;
     swsave:=true;
     close;
     end;
end;

end;
procedure TFrmcompany.showdata;
var qryaux:Tfdquery;
begin
  qryaux:=Tfdquery.Create(self);
  qryaux.Connection:=dm.cnnFB;
  qryaux.SQL.Add('SELECT c.*, sc.SCDESC , br.BRDESC, ca.CAT_DESC,r.RGDESC '+
                 '  from company c '+
                 ' left JOIN scheme sc on sc.SCHEME=c.COSCHEME '+
                 ' LEFT JOIN branch br on br.BRCODE=c.COBRANCH'+
                 ' LEFT JOIN category ca on ca.CATEGORY=c.CATEGORY'+
                 ' LEFT JOIN region r on r.RGCODE=c.COREGION '+
                 ' where c.ID='+id);
  qryaux.Active:=true;
  txtcode.Text:= qryaux.FieldByName('COCODE').AsString;
  txtcode.Properties.ReadOnly:=true;
  txtCompany.Text:= qryaux.FieldByName('CODESC').AsString;
  txtscheme.Text:= qryaux.FieldByName('SCDESC').AsString;
  codsche:= qryaux.FieldByName('COSCHEME').AsString;
  txtbranch.Text:= qryaux.FieldByName('BRDESC').AsString;
  codbr:=qryaux.FieldByName('COBRANCH').AsString;
  codreg:=qryaux.FieldByName('COREGION').AsString;
  txtregion.Text:=qryaux.FieldByName('RGDESC').AsString;
  txtcateg.Text:= qryaux.FieldByName('CAT_DESC').AsString;
  codcat:=qryaux.FieldByName('CATEGORY').AsString;
  memaddress.Text:= qryaux.FieldByName('ADDR1').AsString;
  txtpostcode.Text:= qryaux.FieldByName('POSTCODE').AsString;
  txtphone.Text:= qryaux.FieldByName('TELEPHONE').AsString;
  txtfax.Text:= qryaux.FieldByName('FAX').AsString;
  txtcontact.Text:= qryaux.FieldByName('CONTACT').AsString;
  cmbstatus.Text:= qryaux.FieldByName('STATUS').AsString;
  cmbgeneral.Text:= qryaux.FieldByName('GENERAL').AsString;
  txtemail1.Text:=qryaux.FieldByName('EMAIL1').asstring;
  txtemail2.Text:=qryaux.FieldByName('EMAIL2').asstring;

  IF(qryaux.FieldByName('CNCL_YN').AsInteger=1) THEN
  cmbbargacouncil.Text:= 'YES'
  ELSE
  cmbbargacouncil.Text:= 'NO';

  txtsteward.Text:= qryaux.FieldByName('STEWARD').AsString;
  txtmanager.Text:= qryaux.FieldByName('MANAGER').AsString;

end;
procedure TFrmcompany.FormShow(Sender: TObject);
begin

swsave:=false;
case op of
1: begin
     caption:='Company - [New]';
   end;
2: begin
     caption:='Company - [Edit]';
     showdata;
   end;
end;

end;

procedure TFrmcompany.sBitBtn2Click(Sender: TObject);
begin
close;
end;

end.
