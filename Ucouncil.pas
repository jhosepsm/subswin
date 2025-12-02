unit Ucouncil;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, cxEdit, dxSkinsCore,
  dxSkinsDefaultPainters, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, Vcl.StdCtrls,
  Vcl.Buttons, sBitBtn, Data.DB, FireDAC.Comp.DataSet, FireDAC.Comp.Client,
  cxTextEdit;

type
  TFrmCouncil = class(TForm)
    Label1: TLabel;
    txtcode: TcxTextEdit;
    Label2: TLabel;
    txtdescrip: TcxTextEdit;
    qrysave: TFDQuery;
    btnsave: TsBitBtn;
    sBitBtn2: TsBitBtn;
    procedure sBitBtn2Click(Sender: TObject);
    function  verifyData:boolean;
    procedure FormShow(Sender: TObject);
    procedure btnsaveClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    op:integer;
    code:string;
    swsave:boolean;
  end;

var
  FrmCouncil: TFrmCouncil;

implementation

{$R *.dfm}

uses Udm;
function TFrmCouncil.verifyData:boolean;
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
    1: sql:='select * from councils where CODE='''+txtcode.Text+'''';
    2: sql:='select * from councils where CODE='''+txtcode.Text+''' and '+
             ' CODE<>'''+code+'''';
  end;
  qryaux.SQL.Clear;
  qryaux.SQL.Add(sql);
  qryaux.Active:=true;
  if not qryaux.eof then
  begin
     txtcode.SetFocus;
     messagedlg('Exists other Council with same Code!!!',mtwarning, [mbok],0);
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
    1: sql:='select * from councils where COUNCIL='''+txtdescrip.Text+'''';
    2: sql:='select * from councils where COUNCIL='''+txtdescrip.Text+''' and '+
             ' CODE<>'''+code+'''';
  end;
  qryaux.SQL.Clear;
  qryaux.SQL.Add(sql);
  qryaux.Active:=true;
  if not qryaux.eof then
  begin
     txtdescrip.SetFocus;
     messagedlg('Exists other Council with same description!!!',mtwarning, [mbok],0);
     result:=false;
     exit;
  end;

end;
procedure TFrmCouncil.btnsaveClick(Sender: TObject);
begin
if not verifydata then exit;

case op of
  1: begin
     qrysave.SQL.Clear;
     qrysave.SQL.Add('insert into councils(CODE,COUNCIL)'+
                     ' values(:CODE,:COUNCIL)');
     qrysave.ParamByName('CODE').DataType:=Tfieldtype.ftString;
     qrysave.ParamByName('COUNCIL').DataType:=Tfieldtype.ftString;

      qrysave.ParamByName('CODE').AsString:=txtcode.text;
     qrysave.ParamByName('COUNCIL').AsString:=txtdescrip.text;

     qrysave.ExecSQL;
     swsave:=true;
     close;
     end;
   2: begin
     qrysave.SQL.Clear;
     qrysave.SQL.Add('update councils set CODE=:CODE,COUNCIL=:COUNCIL'+
                     ' where CODE=:CODE ');
     qrysave.ParamByName('CODE').DataType:=Tfieldtype.ftString;
     qrysave.ParamByName('COUNCIL').DataType:=Tfieldtype.ftString;
      qrysave.ParamByName('CODE').DataType:=Tfieldtype.ftString;

     qrysave.ParamByName('CODE').AsString:=txtcode.text;
     qrysave.ParamByName('COUNCIL').AsString:=txtdescrip.text;
     qrysave.ParamByName('CODE').AsString:=code;

     qrysave.ExecSQL;
     swsave:=true;
     close;
     end;
end;

end;

procedure TFrmCouncil.FormShow(Sender: TObject);
begin
swsave:=false;
case op of
1: begin
     caption:='Council - [New]';
   end;
2: begin
     caption:='Council - [Edit]';
   end;
end;
end;

procedure TFrmCouncil.sBitBtn2Click(Sender: TObject);
begin
close;
end;

end.
