unit Uscheme;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, cxEdit, dxSkinsCore,
  dxSkinsDefaultPainters, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, Vcl.StdCtrls,
  Vcl.Buttons, sBitBtn, Data.DB, FireDAC.Comp.DataSet, FireDAC.Comp.Client,
  cxTextEdit, cxMaskEdit, cxSpinEdit;

type
  TFrmscheme = class(TForm)
    Label1: TLabel;
    txtcode: TcxTextEdit;
    Label2: TLabel;
    txtdescrip: TcxTextEdit;
    qrysave: TFDQuery;
    btnsave: TsBitBtn;
    sBitBtn2: TsBitBtn;
    Label9: TLabel;
    rate: TcxSpinEdit;
    Label3: TLabel;
    sick: TcxSpinEdit;
    Label4: TLabel;
    rand: TcxSpinEdit;
    Label5: TLabel;
    funeral: TcxSpinEdit;
    function verifyData:boolean;
    procedure sBitBtn2Click(Sender: TObject);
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
  Frmscheme: TFrmscheme;

implementation

{$R *.dfm}

uses Udm;
procedure TFrmscheme.btnsaveClick(Sender: TObject);
begin
if not verifydata then exit;

case op of
  1: begin
     qrysave.SQL.Clear;
     qrysave.SQL.Add('insert into scheme(SCHEME,SCDESC,RATE, SICK, RAND, FUNERAL)'+
                     ' values(:SCHEME,:SCDESC,:RATE, :SICK, :RAND, :FUNERAL)');
     qrysave.ParamByName('SCHEME').DataType:=Tfieldtype.ftString;
     qrysave.ParamByName('SCDESC').DataType:=Tfieldtype.ftString;
      qrysave.ParamByName('RATE').DataType:=Tfieldtype.ftFloat;
      qrysave.ParamByName('SICK').DataType:=Tfieldtype.ftFloat;
      qrysave.ParamByName('RAND').DataType:=Tfieldtype.ftFloat;
      qrysave.ParamByName('FUNERAL').DataType:=Tfieldtype.ftFloat;


      qrysave.ParamByName('SCHEME').AsString:=txtcode.text;
      qrysave.ParamByName('SCDESC').AsString:=txtdescrip.text;
       qrysave.ParamByName('RATE').AsFloat:=RATE.Value;
       qrysave.ParamByName('SICK').AsFloat:=SICK.Value;
       qrysave.ParamByName('RAND').AsFloat:=RAND.Value;
       qrysave.ParamByName('FUNERAL').AsFloat:=FUNERAL.Value;

     qrysave.ExecSQL;
     swsave:=true;
     close;
     end;
   2: begin
     qrysave.SQL.Clear;
     qrysave.SQL.Add('update scheme set SCHEME=:SCHEME,SCDESC=:SCDESC'+
                     ',RATE=:RATE,SICK=:SICK,RAND=:RAND,FUNERAL=:FUNERAL '+
                     ' where SCHEME=:CODE ');
     qrysave.ParamByName('SCHEME').DataType:=Tfieldtype.ftString;
     qrysave.ParamByName('SCDESC').DataType:=Tfieldtype.ftString;
     qrysave.ParamByName('RATE').DataType:=Tfieldtype.ftFloat;
     qrysave.ParamByName('SICK').DataType:=Tfieldtype.ftFloat;
     qrysave.ParamByName('RAND').DataType:=Tfieldtype.ftFloat;
     qrysave.ParamByName('FUNERAL').DataType:=Tfieldtype.ftFloat;
     qrysave.ParamByName('CODE').DataType:=Tfieldtype.ftString;


     qrysave.ParamByName('SCHEME').AsString:=txtcode.text;
     qrysave.ParamByName('SCDESC').AsString:=txtdescrip.text;
     qrysave.ParamByName('RATE').AsFloat:=RATE.Value;
     qrysave.ParamByName('SICK').AsFloat:=SICK.Value;
     qrysave.ParamByName('RAND').AsFloat:=RAND.Value;
     qrysave.ParamByName('FUNERAL').AsFloat:=FUNERAL.Value;

     qrysave.ParamByName('CODE').AsString:=code;

     qrysave.ExecSQL;
     swsave:=true;
     close;
     end;
end;

end;

procedure TFrmscheme.FormShow(Sender: TObject);
begin
swsave:=false;
case op of
1: begin
     caption:='Scheme - [New]';
   end;
2: begin
     caption:='Scheme - [Edit]';
   end;
end;
end;

procedure TFrmscheme.sBitBtn2Click(Sender: TObject);
begin
close;
end;

function TFrmscheme.verifyData:boolean;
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
    1: sql:='select * from scheme where SCHEME='''+txtcode.Text+'''';
    2: sql:='select * from scheme where SCHEME='''+txtcode.Text+''' and '+
             ' SCHEME<>'''+code+'''';
  end;
  qryaux.SQL.Clear;
  qryaux.SQL.Add(sql);
  qryaux.Active:=true;
  if not qryaux.eof then
  begin
     txtcode.SetFocus;
     messagedlg('Exists other Scheme with same Code!!!',mtwarning, [mbok],0);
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
    1: sql:='select * from scheme where SCDESC='''+txtdescrip.Text+'''';
    2: sql:='select * from scheme where SCDESC='''+txtdescrip.Text+''' and '+
             ' SCHEME<>'''+code+'''';
  end;
  qryaux.SQL.Clear;
  qryaux.SQL.Add(sql);
  qryaux.Active:=true;
  if not qryaux.eof then
  begin
     txtdescrip.SetFocus;
     messagedlg('Exists other Scheme with same description!!!',mtwarning, [mbok],0);
     result:=false;
     exit;
  end;

end;


end.
