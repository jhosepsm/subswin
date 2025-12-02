unit Ubackup;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, FireDAC.Stan.Def, FireDAC.VCLUI.Wait,
  FireDAC.Phys.IBWrapper, FireDAC.Phys.FBDef, cxGraphics, cxLookAndFeels,
  cxLookAndFeelPainters, Vcl.Menus, dxSkinsCore, dxSkinsDefaultPainters,
  Vcl.ComCtrls, Vcl.StdCtrls, cxButtons, FireDAC.Phys, FireDAC.Phys.IBBase,
  FireDAC.Phys.FB, FireDAC.Stan.Intf;

type
  TFrmbackup = class(TForm)
    FDFBNBackup1: TFDFBNBackup;
    FDPhysFBDriverLink1: TFDPhysFBDriverLink;
    btncancel: TcxButton;
    btnok: TcxButton;
    ProgressBar1: TProgressBar;
    procedure btncancelClick(Sender: TObject);
    procedure btnokClick(Sender: TObject);
    procedure FDFBNBackup1Progress(ASender: TFDPhysDriverService;
      const AMessage: string);
    procedure FDFBNBackup1AfterExecute(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Frmbackup: TFrmbackup;

implementation

{$R *.dfm}

uses Udm;

procedure TFrmbackup.btncancelClick(Sender: TObject);
begin
close;
end;

procedure TFrmbackup.btnokClick(Sender: TObject);
var namebck:string;
begin
// Set up the backup component
if messagedlg('Are you sure to backup Database?',
mtconfirmation,[mbyes,mbno],0)=mrno then exit;


progressbar1.Position:=0;
namebck:='back-'+formatdatetime('dd-MMM-yyyy-HH-mm-ss',now)+'.bak';
FDFBNBackup1.DriverLink := FDPhysFBDriverLink1;
FDFBNBackup1.Protocol := ipLocal; // or ipTCPIP for remote connection
FDFBNBackup1.UserName := 'sysdba';
FDFBNBackup1.Password := 'masterkey';
FDFBNBackup1.Database := dm.cnnFb.Params.Database;
FDFBNBackup1.BackupFile:=dm.pathapp+'\backup\'+namebck;

// Perform the backup
FDFBNBackup1.Backup;
end;

procedure TFrmbackup.FDFBNBackup1AfterExecute(Sender: TObject);
begin
  messagedlg('The backup was executed successfully!!',mtconfirmation,[mbok],0);
  close;
end;

procedure TFrmbackup.FDFBNBackup1Progress(ASender: TFDPhysDriverService;
  const AMessage: string);
begin
 progressbar1.Position:=progressbar1.Position+1;
end;

end.
