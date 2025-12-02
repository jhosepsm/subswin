unit Ubranches;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxStyles, dxSkinsCore, dxSkinsDefaultPainters,
  cxCustomData, cxFilter, cxData, cxDataStorage, cxEdit, cxNavigator,
  dxDateRanges, Data.DB, cxDBData, cxButtonEdit, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, Vcl.StdCtrls, Vcl.Buttons, sBitBtn,
  cxGridLevel, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxClasses, cxGridCustomView, cxGrid;

type
  TFrmBranches = class(TForm)
    cxGrid1: TcxGrid;
    tblbranches: TcxGridDBTableView;
    tblbranchesColumn1: TcxGridDBColumn;
    tblbranchesColumn2: TcxGridDBColumn;
    tblbranchesColumn3: TcxGridDBColumn;
    tblbranchesColumn6: TcxGridDBColumn;
    tblbranchesColumn7: TcxGridDBColumn;
    cxGrid1Level1: TcxGridLevel;
    btnNew: TsBitBtn;
    qry: TFDQuery;
    ds: TDataSource;
    tblbranchesColumn4: TcxGridDBColumn;
    procedure showdata;
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnNewClick(Sender: TObject);
    procedure tblbranchesCellClick(Sender: TcxCustomGridTableView;
      ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
      AShift: TShiftState; var AHandled: Boolean);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmBranches: TFrmBranches;

implementation

{$R *.dfm}

uses Ubranch, Udm;
procedure TFrmBranches.btnNewClick(Sender: TObject);
begin

if dm.usrrol<>'ADM' then
if not dm.VerifyOption('NavBarBranches',dm.usrid,2) then exit;
Application.CreateForm(TFrmBranch, FrmBranch);
FrmBranch.op:=1;
FrmBranch.ShowModal;
if (frmbranch.swsave) then
  showdata;
end;

procedure TFrmBranches.FormClose(Sender: TObject; var Action: TCloseAction);
begin
tblbranches.StoreToIniFile(dm.pathapp + '/gridinits/grdbranches.ini', true, [gsoUseFilter, gsoUseSummary]);
release;
end;

procedure TFrmBranches.FormShow(Sender: TObject);
begin
     tblbranches.reStorefromIniFile(dm.pathapp + '/gridinits/grdbranches.ini', true,false, [gsoUseFilter, gsoUseSummary]);
     showdata;
end;

procedure TFrmBranches.showdata;
begin
  qry.Active:=false;
  qry.Active:=true;
  tblbranches.ApplyBestFit;

end;

procedure TFrmBranches.tblbranchesCellClick(Sender: TcxCustomGridTableView;
  ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
  AShift: TShiftState; var AHandled: Boolean);
  var code,desc:string;
  Column: TcxGridColumn;
  qryaux:tfdquery;
begin
  if tblbranches.Controller.IsFilterRowFocused then
  exit;
 if ACellViewInfo <> nil then
  begin
    // Get the column associated with the clicked cell
     code:= tblbranches.DataController.GetItemByFieldName('BRCODE').EditValue;
     desc:= tblbranches.DataController.GetItemByFieldName('BRDESC').EditValue;
      Column := ACellViewInfo.Item as TcxGridColumn;
    if(column.Caption='Edit') then
     begin
       if dm.usrrol<>'ADM' then
       if not dm.VerifyOption('NavBarBranches',dm.usrid,3) then exit;
      Application.CreateForm(TFrmBranch, FrmBranch);
      FrmBranch.op:=2;
      FrmBranch.code:=code;
      FrmBranch.txtcode.Text:=code;
      FrmBranch.txtdescrip.Text:=tblbranches.DataController.GetItemByFieldName('BRDESC').EditValue;
      FrmBranch.cmbregions.EditValue:=tblbranches.DataController.GetItemByFieldName('BRREGION').EditValue;
      FrmBranch.ShowModal;
      if (frmbranch.swsave) then
        showdata;
      // Get the header caption of the column
     // HeaderValue := Column.Caption;

      // Now you have the header value, you can use it as needed

     end;
      if(column.Caption='Del') then
     begin
       if dm.usrrol<>'ADM' then
       if not dm.VerifyOption('NavBarBranches',dm.usrid,4) then exit;
       if messagedlg('Are you sure to delete the Branch:'+desc,mtconfirmation, [mbyes,mbno],0)=mrno then
       exit;

        qryaux:=tfdquery.Create(self);
        qryaux.Connection:=dm.cnnFB;
        qryaux.SQL.Add('select * from deposit where branch='''+code+'''');
        qryaux.Active:=true;
        if not qryaux.Eof then
        begin
         messagedlg('The Branch: '+desc+#13+' can not be deleted, it has deposits associed!!',
         mtconfirmation, [mbok],0) ;
         exit;
        end;

        qryaux.SQL.Clear;
        qryaux.Active:=false;
        qryaux.SQL.Add('delete from branch where brcode='''+code+'''');
        qryaux.ExecSQL;
        showdata;
     end;
  end;
end;

end.
