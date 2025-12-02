unit Uregion;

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
  TFrmRegion = class(TForm)
    Label1: TLabel;
    txtcode: TcxTextEdit;
    Label2: TLabel;
    txtdescrip: TcxTextEdit;
    qrysave: TFDQuery;
    btnsave: TsBitBtn;
    sBitBtn2: TsBitBtn;
    procedure sBitBtn2Click(Sender: TObject);
    function verifyData:boolean;
    procedure btnsaveClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    op:integer;
    code:string;
    swsave:boolean;
  end;

var
  FrmRegion: TFrmRegion;

implementation

{$R *.dfm}

uses Udm;
function TFrmRegion.verifyData:boolean;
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
    1: sql:='select * from region where RGCODE='''+txtcode.Text+'''';
    2: sql:='select * from region where RGCODE='''+txtcode.Text+''' and '+
             ' RGCODE<>'''+code+'''';
  end;
  qryaux.SQL.Clear;
  qryaux.SQL.Add(sql);
  qryaux.Active:=true;
  if not qryaux.eof then
  begin
     txtcode.SetFocus;
     messagedlg('Exists other Region with same Code!!!',mtwarning, [mbok],0);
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
    1: sql:='select * from region where RGDESC='''+txtdescrip.Text+'''';
    2: sql:='select * from region where RGDESC='''+txtdescrip.Text+''' and '+
             ' RGCODE<>'''+code+'''';
  end;
  qryaux.SQL.Clear;
  qryaux.SQL.Add(sql);
  qryaux.Active:=true;
  if not qryaux.eof then
  begin
     txtdescrip.SetFocus;
     messagedlg('Exists other Region with same description!!!',mtwarning, [mbok],0);
     result:=false;
     exit;
  end;
   result:=true;
end;

procedure TFrmRegion.btnsaveClick(Sender: TObject);
begin
if not verifydata then exit;

case op of
  1: begin
     qrysave.SQL.Clear;
     qrysave.SQL.Add('insert into region(RGCODE,RGDESC)'+
                     ' values(:RGCODE,:RGDESC)');
     qrysave.ParamByName('RGCODE').DataType:=Tfieldtype.ftString;
     qrysave.ParamByName('RGDESC').DataType:=Tfieldtype.ftString;

      qrysave.ParamByName('RGCODE').AsString:=txtcode.text;
     qrysave.ParamByName('RGDESC').AsString:=txtdescrip.text;

     qrysave.ExecSQL;
     swsave:=true;
     close;
     end;
   2: begin
     qrysave.SQL.Clear;
     qrysave.SQL.Add('update region set RGCODE=:RGCODE,RGDESC=:RGDESC'+
                     ' where RGCODE=:CODE ');
     qrysave.ParamByName('RGCODE').DataType:=Tfieldtype.ftString;
     qrysave.ParamByName('RGDESC').DataType:=Tfieldtype.ftString;
      qrysave.ParamByName('CODE').DataType:=Tfieldtype.ftString;

     qrysave.ParamByName('RGCODE').AsString:=txtcode.text;
     qrysave.ParamByName('RGDESC').AsString:=txtdescrip.text;
     qrysave.ParamByName('CODE').AsString:=code;

     qrysave.ExecSQL;
     swsave:=true;
     close;
     end;
end;

end;

procedure TFrmRegion.FormShow(Sender: TObject);
begin
 swsave:=false;
case op of
1: begin
     caption:='Region - [New]';
   end;
2: begin
     caption:='Region - [Edit]';
   end;
end;
end;

procedure TFrmRegion.sBitBtn2Click(Sender: TObject);
begin
close;
end;

end.
