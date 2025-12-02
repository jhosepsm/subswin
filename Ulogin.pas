unit Ulogin;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, Vcl.StdCtrls,
  Vcl.DBCtrls, sDBComboBox, Data.DB, FireDAC.Comp.DataSet, FireDAC.Comp.Client,
  Vcl.Buttons, sBitBtn, sEdit, sLabel, dxGDIPlusClasses, Vcl.ExtCtrls, acImage,
  sDBLookupComboBox;

type
  TFrmlogin = class(TForm)
    sLabel1: TsLabel;
    sLabel2: TsLabel;
    txtpass: TsEdit;
    btnok: TsBitBtn;
    btncancel: TsBitBtn;
    FDQry1: TFDQuery;
    ds1: TDataSource;
    sImage1: TsImage;
    cmbusers: TsDBLookupComboBox;
    FDQry2: TFDQuery;
    procedure btncancelClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnokClick(Sender: TObject);
    procedure txtpassKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
  private
    { Private declarations }
  public
    { Public declarations }
    swlogged:boolean;
  end;

var
  Frmlogin: TFrmlogin;

implementation

{$R *.dfm}
uses udm,Ucrypt;

procedure TFrmlogin.btncancelClick(Sender: TObject);
begin
 swlogged:=false;
close;
end;

procedure TFrmlogin.btnokClick(Sender: TObject);
var straux,strclave:string;
begin
if cmbusers.Text='' then
 begin
    Messagedlg('Select the User!!',
    mtinformation, [mbOK],0);
    cmbusers.SetFocus;
    exit;
 end;
 if txtpass.Text='' then
 begin
    Messagedlg('Enter the password!!!',
    mtinformation, [mbOK],0);
    txtpass.SetFocus;
    exit;
 end;
   fdqry2.SQL.Clear;
   straux:=Encrypt(txtpass.Text);


   if uppercase( cmbusers.Text)<>'ADM' then
   begin
//   strclave:=Decrypt(txtpass.Text);
   fdqry2.SQL.Add('select * from  usuarios where usr_login='''+cmbusers.Text+''''+
                  ' and usr_pass='''+Encrypt(txtpass.Text)+'''')
   end
   else
   fdqry2.SQL.Add('select * from  usuarios where usr_login='''+Uppercase(cmbusers.Text)+''''+
                  ' and usr_pass='''+txtpass.Text+'''');

   fdqry2.Active:=true;
   if fdqry2.Eof then
     begin
      Messagedlg('Denied Access !!'+char(13) +'Review your credentials!!!',
      mtwarning, [mbOK],0);
      exit;
     end;
    dm.usrlogueado:=cmbusers.Text;
    dm.usrid:=fdqry2.FieldByName('usr_id').AsInteger;
    dm.usrRol:=fdqry2.FieldByName('usr_rol').AsString;
    (*dm.usrDivision:=fdqry2.FieldByName('usr_div').AsString;
    fdqry2.Active:=false;
    fdqry2.SQL.Clear;
    fdqry2.SQL.Add('Select * From AccCompanySetupN ');
    fdqry2.Active:=true;
     if not fdqry2.Eof then
     begin
     dm.smtpserver:=fdqry2.FieldByName('EMAIL_SMTP').AsString;
     dm.smtpPort:=fdqry2.FieldByName('EMAIL_PORT').AsString;
     dm.emailAcc:=fdqry2.FieldByName('EMAIL_USER').AsString;
     dm.emailPass:=Decrypt(fdqry2.FieldByName('EMAIL_PASS').AsString);
    IF NOT fdqry2.FieldByName('TIME_VERIF_CODE').IsNull THEN
     dm.timeVerifCode:=fdqry2.FieldByName('TIME_VERIF_CODE').AsInteger
     ELSE
     dm.timeVerifCode:=0;

     end;  *)
   swlogged:=true;
   close;
end;

procedure TFrmlogin.FormShow(Sender: TObject);
begin
 swlogged:=false;
 fdqry1.Active:=true;

 //cmbusers.DataField:='usr_name';

end;

procedure TFrmlogin.txtpassKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
if(key=13) then
 begin
   btnokClick(sender);
 end;
end;

end.
