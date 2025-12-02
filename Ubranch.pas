unit Ubranch;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, cxEdit, dxSkinsCore,
  dxSkinsDefaultPainters, cxMaskEdit, cxDropDownEdit, cxLookupEdit,
  cxDBLookupEdit, cxDBLookupComboBox, cxTextEdit, Vcl.StdCtrls, Vcl.Buttons,
  sBitBtn, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, Data.DB, FireDAC.Comp.DataSet,
  FireDAC.Comp.Client;

type
  TFrmBranch = class(TForm)
    btnsave: TsBitBtn;
    sBitBtn2: TsBitBtn;
    Label1: TLabel;
    txtcode: TcxTextEdit;
    btnhelp: TsBitBtn;
    cmbregions: TcxLookupComboBox;
    Label2: TLabel;
    txtdescrip: TcxTextEdit;
    Label3: TLabel;
    ds: TDataSource;
    qryreg: TFDQuery;
    qrysave: TFDQuery;
    procedure sBitBtn2Click(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnsaveClick(Sender: TObject);
    function verifyData:boolean;
  private
    { Private declarations }
  public
    { Public declarations }
    op:integer;
    swsave:boolean;
    code:string;
  end;

var
  FrmBranch: TFrmBranch;

implementation

{$R *.dfm}

uses Udm;
function TFrmBranch.verifyData:boolean;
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
    1: sql:='select * from branch where BRCODE='''+txtcode.Text+'''';
    2: sql:='select * from branch where BRCODE='''+txtcode.Text+''' and '+
             ' BRCODE<>'''+code+'''';
  end;
  qryaux.SQL.Clear;
  qryaux.SQL.Add(sql);
  qryaux.Active:=true;
  if not qryaux.eof then
  begin
     txtcode.SetFocus;
     messagedlg('Exists other Branch with same Code!!!',mtwarning, [mbok],0);
     result:=false;
     exit;
  end;

  if txtdescrip.Text='' then
   begin
     txtdescrip.SetFocus;
     messagedlg('Enter the description!!!',mtwarning, [mbok],0);
     result:=false;
     exit;
  end;
  case op of
    1: sql:='select * from branch where BRDESC='''+txtdescrip.Text+'''';
    2: sql:='select * from branch where BRDESC='''+txtdescrip.Text+''' and '+
             ' BRCODE<>'''+code+'''';
  end;
  qryaux.SQL.Clear;
  qryaux.SQL.Add(sql);
  qryaux.Active:=true;
  if not qryaux.eof then
  begin
     txtdescrip.SetFocus;
     messagedlg('Exists other Branch with same description!!!',mtwarning, [mbok],0);
     result:=false;
     exit;
  end;

end;
procedure TFrmBranch.btnsaveClick(Sender: TObject);
begin
if not verifydata then exit;

case op of
  1: begin
     qrysave.SQL.Clear;
     qrysave.SQL.Add('insert into branch(BRCODE,BRDESC,BRREGION)'+
                     ' values(:BRCODE,:BRDESC,:BRREGION)');
     qrysave.ParamByName('BRCODE').DataType:=Tfieldtype.ftString;
     qrysave.ParamByName('BRDESC').DataType:=Tfieldtype.ftString;
     qrysave.ParamByName('BRREGION').DataType:=Tfieldtype.ftString;

      qrysave.ParamByName('BRCODE').AsString:=txtcode.text;
     qrysave.ParamByName('BRDESC').AsString:=txtdescrip.text;
     qrysave.ParamByName('BRREGION').AsString:=cmbregions.EditValue;

     qrysave.ExecSQL;
     swsave:=true;
     close;
     end;
   2: begin
     qrysave.SQL.Clear;
     qrysave.SQL.Add('update branch set BRCODE=:BRCODE,BRDESC=:BRDESC,BRREGION=:BRREGION'+
                     ' where BRCODE=:CODE ');
     qrysave.ParamByName('BRCODE').DataType:=Tfieldtype.ftString;
     qrysave.ParamByName('BRDESC').DataType:=Tfieldtype.ftString;
     qrysave.ParamByName('BRREGION').DataType:=Tfieldtype.ftString;
     qrysave.ParamByName('CODE').DataType:=Tfieldtype.ftString;

     qrysave.ParamByName('BRCODE').AsString:=txtcode.text;
     qrysave.ParamByName('BRDESC').AsString:=txtdescrip.text;
     qrysave.ParamByName('BRREGION').AsString:=cmbregions.EditValue;
     qrysave.ParamByName('CODE').AsString:=code;

     qrysave.ExecSQL;
     swsave:=true;
     close;
     end;
end;
end;

procedure TFrmBranch.FormShow(Sender: TObject);
begin
  qryreg.Active:=true;
  swsave:=false;
case op of
1: begin
     caption:='Branch - [New]';
   end;
2: begin
     caption:='Branch - [Edit]';
   end;
end;
end;

procedure TFrmBranch.sBitBtn2Click(Sender: TObject);
begin
close;
end;

end.
