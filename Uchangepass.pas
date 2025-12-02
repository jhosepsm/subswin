unit Uchangepass;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, dxGDIPlusClasses, Vcl.ExtCtrls, acImage,
  Vcl.StdCtrls, Vcl.Buttons, sBitBtn, sEdit, sLabel, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  Data.DB, FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TFrmChangepass = class(TForm)
    sLabel1: TsLabel;
    txtUserName: TsEdit;
    sLabel2: TsLabel;
    txtpass: TsEdit;
    txtnewpass: TsEdit;
    sLabel3: TsLabel;
    btnok: TsBitBtn;
    btncancel: TsBitBtn;
    sImage1: TsImage;
    FDQry1: TFDQuery;
    sLabel4: TsLabel;
    txtconfirm: TsEdit;
    procedure btncancelClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnokClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    swchanged:boolean;
  end;

var
  FrmChangepass: TFrmChangepass;

implementation

{$R *.dfm}

uses Udm,Ucrypt;

procedure TFrmChangepass.btncancelClick(Sender: TObject);
begin
close;
end;

procedure TFrmChangepass.btnokClick(Sender: TObject);
begin
 fdqry1.SQL.Clear;
 fdqry1.SQL.Add('');
if txtpass.Text='' then
 begin
    Messagedlg('Enter the Current Password!!',
    mtinformation, [mbOK],0);
    txtpass.SetFocus;
    exit;
 end;
   fdqry1.SQL.Clear;
   if dm.usrLogueado='ADM' then
    fdqry1.SQL.Add('select * from  usuarios where usr_login='''+txtusername.Text+''''+
                  ' and usr_pass='''+txtpass.Text+'''')
    else
   fdqry1.SQL.Add('select * from  usuarios where usr_login='''+txtusername.Text+''''+
                  ' and usr_pass='''+encrypt(txtpass.Text)+'''');
   fdqry1.Active:=true;
   if fdqry1.Eof then
     begin
      Messagedlg('the credentials are not correct!!!'+char(13)+' Review your Credentials!!',
      mtwarning, [mbOK],0);
      exit;
     end;

   if txtnewpass.Text='' then
   begin
    Messagedlg('Enter the New Password!!',
    mtinformation, [mbOK],0);
    txtnewpass.SetFocus;
    exit;
   end;
   if txtconfirm.Text='' then
   begin
    Messagedlg('Enter the Confirmation!!',
    mtinformation, [mbOK],0);
    txtconfirm.SetFocus;
    exit;
   end;

   if trim(txtconfirm.Text)<> trim(txtnewpass.Text) then
   begin
    Messagedlg('The new password and the confirmation are different!!',
    mtinformation, [mbOK],0);
    exit;
   end;
   if MessageDlg('Are you sure to chnge the password?',
     mtConfirmation, [mbYes, mbNo], 0) = mrNo then
      exit ;
   fdqry1.SQL.Clear;
   if dm.usrLogueado='ADM' then
    fdqry1.SQL.Add('update usuarios set usr_pass='''+txtnewpass.Text+
                  ''' where usr_login='''+txtusername.Text+'''')
    else
     fdqry1.SQL.Add('update usuarios set usr_pass='''+encrypt(txtnewpass.Text)+
                  ''' where usr_login='''+txtusername.Text+'''');

   fdqry1.ExecSQL;
   Messagedlg('The Password was changed Successfully!!',
   mtwarning, [mbOK],0);
   swchanged:=true;
   close;

end;

procedure TFrmChangepass.FormShow(Sender: TObject);
begin
 swchanged:=false;
 txtusername.Text:=dm.usrlogueado;
end;

end.
