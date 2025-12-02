unit UMasterUsuarios;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxStyles, dxSkinsCore, dxSkinsDefaultPainters,
  cxCustomData, cxFilter, cxData, cxDataStorage, cxEdit, cxNavigator,
  dxDateRanges, Data.DB, cxDBData, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet,
  FireDAC.Comp.Client, Vcl.StdCtrls, Vcl.Buttons, sBitBtn, cxGridLevel,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxClasses,
  cxGridCustomView, cxGrid, cxCheckBox, sGroupBox;

type
  TFrmUsuarios = class(TForm)
    cxgrdusers: TcxGrid;
    tblView1: TcxGridDBTableView;
    tblView1Column1: TcxGridDBColumn;
    tblView1Column2: TcxGridDBColumn;
    tblView1Column3: TcxGridDBColumn;
    tblView1Column4: TcxGridDBColumn;
    tblView1Column5: TcxGridDBColumn;
    cxgrdusersLevel1: TcxGridLevel;
    btnnew: TsBitBtn;
    btnEdit: TsBitBtn;
    btnCancel: TsBitBtn;
    FDQry1: TFDQuery;
    ds1: TDataSource;
    tblView1Column6: TcxGridDBColumn;
    sRadioGroup1: TsRadioGroup;
    procedure btnCancelClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnnewClick(Sender: TObject);
    procedure btnEditClick(Sender: TObject);
    procedure tblView1CellDblClick(Sender: TcxCustomGridTableView;
      ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
      AShift: TShiftState; var AHandled: Boolean);
    procedure sRadioGroup1Change(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmUsuarios: TFrmUsuarios;

implementation

{$R *.dfm}

uses Usuario, Umain, Udm;

procedure TFrmUsuarios.btnCancelClick(Sender: TObject);
begin
close;
end;

procedure TFrmUsuarios.btnEditClick(Sender: TObject);
var i:integer;
begin
 if dm.usrrol<>'ADM' then
 if not dm.VerifyOption('NavBarUsers',dm.usrid,3) then exit;

  if tblview1.DataController.RowCount=0 then exit;
     i:=tblview1.DataController.FocusedRecordIndex;
 Application.CreateForm(TFrmUsuario, FrmUsuario);
 FrmUsuario.op:=2;
 FrmUsuario.id:=tblview1.DataController.Values[i,5];
 //FrmUsuario.toolbar:=FrmMain.StatusBar1;
 FrmUsuario.ShowModal;
 if not FrmUsuario.swsaved then
  begin
   FrmUsuario.Free;
   exit;
  end;
 FrmUsuario.Free;
 fdqry1.Active:=false;
 fdqry1.Active:=true;

end;

procedure TFrmUsuarios.btnnewClick(Sender: TObject);
begin

if dm.usrrol<>'ADM' then
if not dm.VerifyOption('NavBarUsers',dm.usrid,2) then exit;


 Application.CreateForm(TFrmUsuario, FrmUsuario);
 FrmUsuario.op:=1;
 //FrmUsuario.toolbar:=Frmprin.sToolBar1;
 FrmUsuario.ShowModal;
 if not FrmUsuario.swsaved then
  begin
   FrmUsuario.Free;
   exit;
  end;
 FrmUsuario.Free;
 fdqry1.Active:=false;
 fdqry1.Active:=true;


end;

procedure TFrmUsuarios.FormClose(Sender: TObject; var Action: TCloseAction);
begin
release;
end;

procedure TFrmUsuarios.FormShow(Sender: TObject);
begin
fdqry1.Active:=true;
sRadioGroup1Change(Sender);
tblview1.ApplyBestFit();
end;

procedure TFrmUsuarios.sRadioGroup1Change(Sender: TObject);
begin
FDQry1.Filtered:=false;
case sRadioGroup1.ItemIndex of
    0: begin
         FDQry1.Filter:='USR_ACTIVO=1';
       end;
    1: begin
       FDQry1.Filter:='USR_ACTIVO=0';
       end;
 end;
 FDQry1.Filtered:=true;
end;

procedure TFrmUsuarios.tblView1CellDblClick(Sender: TcxCustomGridTableView;
  ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
  AShift: TShiftState; var AHandled: Boolean);
begin
btnEditClick(Sender);
end;

end.
