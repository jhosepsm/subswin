unit UconfigServer;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.Buttons, sBitBtn,
  sEdit, sLabel,inifiles, sSpinEdit;

type
  TFrmconfigServer = class(TForm)
    sLabel1: TsLabel;
    txtserver: TsEdit;
    btnguardar: TsBitBtn;
    btncerrar: TsBitBtn;
    sLabel2: TsLabel;
    spuerto: TsSpinEdit;
    sLabel3: TsLabel;
    txtpass: TsEdit;
    txtusuario: TsEdit;
    sLabel4: TsLabel;
    sLabel5: TsLabel;
    txtbasedeDatos: TsEdit;
    procedure btncerrarClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnguardarClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmconfigServer: TFrmconfigServer;

implementation

{$R *.dfm}

uses udm,Ucrypt;

procedure TFrmconfigServer.btncerrarClick(Sender: TObject);
begin
application.Terminate;
close;
end;


procedure TFrmconfigServer.btnguardarClick(Sender: TObject);
var IniFile:TIniFile;
begin
  if txtserver.Text='' then
     begin
      txtserver.SetFocus;
      messagedlg('Enter the Host/Ip of the Server!!!', mtWarning,[mbok],0);
      exit;
    end;
   if spuerto.Value=0 then
    begin
      spuerto.SetFocus;
      messagedlg('Enter the Access Port!!!', mtWarning,[mbok],0);
      exit;
    end;
   if txtusuario.Text='' then
    begin
      txtusuario.SetFocus;
      messagedlg('Enter the user!!!', mtWarning,[mbok],0);
      exit;
    end;

 (* if txtpass.Text='' then
    begin
      txtpass.SetFocus;
      messagedlg('Debe introducir la clave del Servidor!!!', mtWarning,[mbok],0);
      exit;
    end;  *)
   if txtbasededatos.Text='' then
    begin
      txtbasededatos.SetFocus;
      messagedlg('Enter the Database Name!!!', mtWarning,[mbok],0);
      exit;
    end;

   IniFile:= TIniFile.Create(dm.pathapp+'\disfru.ini');
  try
    IniFile.WriteString('main','server',txtserver.Text);
    IniFile.WriteString('main','puerto',spuerto.Text);
    IniFile.WriteString('main','usuario',txtusuario.Text);
    IniFile.WriteString('main','BD',txtbasededatos.Text);
    IniFile.WriteString('main','clave',encrypt(txtpass.Text));
  finally
    IniFile.Free;
  end;
  application.Terminate;
  close;
end;

procedure TFrmconfigServer.FormShow(Sender: TObject);
var IniFile:TIniFile;
  straux:string;
begin
   IniFile:= TIniFile.Create(dm.pathapp+'\disfru.ini');
   try
     txtserver.Text:=IniFile.ReadString('main','server','');
     spuerto.Text:=IniFile.ReadString('main','puerto','');
     txtusuario.Text:=IniFile.ReadString('main','usuario','');
     txtbasededatos.Text:=IniFile.ReadString('main','BD','');
     straux:=IniFile.ReadString('main','clave','');
     straux:=Decrypt(straux);
     txtpass.Text:=straux;
   finally
     IniFile.Free;
   end;
end;

end.
