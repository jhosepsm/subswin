unit Ucategory;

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
  TFrmCategory = class(TForm)
    Label1: TLabel;
    txtcode: TcxTextEdit;
    Label2: TLabel;
    txtdescrip: TcxTextEdit;
    qrysave: TFDQuery;
    btnsave: TsBitBtn;
    sBitBtn2: TsBitBtn;
    procedure sBitBtn2Click(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnsaveClick(Sender: TObject);
    function  verifyData:boolean;
  private
    { Private declarations }
  public
    { Public declarations }
    op:integer;
    code:string;
    swsave:boolean;
  end;

var
  FrmCategory: TFrmCategory;

implementation

{$R *.dfm}

uses Udm;
function TFrmCategory.verifyData:boolean;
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
    1: sql:='select * from category where CATEGORY='''+txtcode.Text+'''';
    2: sql:='select * from category where CATEGORY='''+txtcode.Text+''' and '+
             ' CATEGORY<>'''+code+'''';
  end;
  qryaux.SQL.Clear;
  qryaux.SQL.Add(sql);
  qryaux.Active:=true;
  if not qryaux.eof then
  begin
     txtcode.SetFocus;
     messagedlg('Exists other Category with same Code!!!',mtwarning, [mbok],0);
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
    1: sql:='select * from category where CAT_DESC='''+txtdescrip.Text+'''';
    2: sql:='select * from category where CAT_DESC='''+txtdescrip.Text+''' and '+
             ' CATEGORY<>'''+code+'''';
  end;
  qryaux.SQL.Clear;
  qryaux.SQL.Add(sql);
  qryaux.Active:=true;
  if not qryaux.eof then
  begin
     txtdescrip.SetFocus;
     messagedlg('Exists other Category with same description!!!',mtwarning, [mbok],0);
     result:=false;
     exit;
  end;

end;
procedure TFrmCategory.btnsaveClick(Sender: TObject);
begin
if not verifydata then exit;

case op of
  1: begin
     qrysave.SQL.Clear;
     qrysave.SQL.Add('insert into category(CATEGORY,CAT_DESC)'+
                     ' values(:CATEGORY,:CAT_DESC)');
     qrysave.ParamByName('CATEGORY').DataType:=Tfieldtype.ftString;
     qrysave.ParamByName('CAT_DESC').DataType:=Tfieldtype.ftString;

      qrysave.ParamByName('CATEGORY').AsString:=txtcode.text;
     qrysave.ParamByName('CAT_DESC').AsString:=txtdescrip.text;

     qrysave.ExecSQL;
     swsave:=true;
     close;
     end;
   2: begin
     qrysave.SQL.Clear;
     qrysave.SQL.Add('update category set CATEGORY=:CATEGORY,CAT_DESC=:CAT_DESC'+
                     ' where CATEGORY=:CODE ');
     qrysave.ParamByName('CATEGORY').DataType:=Tfieldtype.ftString;
     qrysave.ParamByName('CAT_DESC').DataType:=Tfieldtype.ftString;
      qrysave.ParamByName('CODE').DataType:=Tfieldtype.ftString;

     qrysave.ParamByName('CATEGORY').AsString:=txtcode.text;
     qrysave.ParamByName('CAT_DESC').AsString:=txtdescrip.text;
     qrysave.ParamByName('CODE').AsString:=code;

     qrysave.ExecSQL;
     swsave:=true;
     close;
     end;
end;
end;

procedure TFrmCategory.FormShow(Sender: TObject);
begin
  swsave:=false;
case op of
1: begin
     caption:='Category - [New]';
   end;
2: begin
     caption:='Category - [Edit]';
   end;
end;
end;

procedure TFrmCategory.sBitBtn2Click(Sender: TObject);
begin
close;
end;

end.
