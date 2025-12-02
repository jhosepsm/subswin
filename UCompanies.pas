unit UCompanies;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxStyles, dxSkinsCore, dxSkinsDefaultPainters,
  cxCustomData, cxFilter, cxData, cxDataStorage, cxEdit, cxNavigator,
  dxDateRanges, Data.DB, cxDBData, cxButtonEdit, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, cxGridLevel, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxClasses, cxGridCustomView, cxGrid,
  Vcl.StdCtrls, Vcl.Buttons, sBitBtn, cxCalendar, cxTextEdit;

type
  TFrmCompanies = class(TForm)
    btnNew: TsBitBtn;
    cxGrid1: TcxGrid;
    tblcompanies: TcxGridDBTableView;
    tblcompaniesColumn1: TcxGridDBColumn;
    tblcompaniesColumn2: TcxGridDBColumn;
    tblcompaniesColumn4: TcxGridDBColumn;
    tblcompaniesColumn5: TcxGridDBColumn;
    tblcompaniesColumn8: TcxGridDBColumn;
    tblcompaniesColumn7: TcxGridDBColumn;
    tblcompaniesColumn6: TcxGridDBColumn;
    cxGrid1Level1: TcxGridLevel;
    qry: TFDQuery;
    ds: TDataSource;
    tblcompaniesColumn9: TcxGridDBColumn;
    tblcompaniesColumn3: TcxGridDBColumn;
    tblcompaniesColumn10: TcxGridDBColumn;
    tblcompaniesColumn12: TcxGridDBColumn;
    tblcompaniesColumn11: TcxGridDBColumn;
    tblcompaniesColumn13: TcxGridDBColumn;
    tblcompaniesColumn14: TcxGridDBColumn;
    tblcompaniesColumn15: TcxGridDBColumn;
    tblcompaniesColumn16: TcxGridDBColumn;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnNewClick(Sender: TObject);
    procedure showdata;
    procedure FormShow(Sender: TObject);
    procedure tblcompaniesColumn7PropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    procedure tblcompaniesColumn6PropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmCompanies: TFrmCompanies;

implementation

{$R *.dfm}

uses  Udm,ucompany;
procedure TFrmCompanies.showdata;
begin
  qry.Active:=false;
  qry.Active:=true;
  tblcompanies.ApplyBestFit();
end;
procedure TFrmCompanies.tblcompaniesColumn6PropertiesButtonClick(
  Sender: TObject; AButtonIndex: Integer);
  var code,id,desc:string;
  Column: TcxGridColumn;
  ColumnDB:TcxGridDBColumn;
  swsave:boolean;
  qryaux:tfdquery;
begin
//    if tblcompanies.Controller.IsFilterRowFocused then
//     exit;
    if dm.usrrol<>'ADM' then
     if not dm.VerifyOption('NavBarCompanies',dm.usrid,4) then exit;
     code:= tblcompanies.DataController.GetItemByFieldName('COCODE').EditValue;
     id:= tblcompanies.DataController.GetItemByFieldName('ID').EditValue;
     desc:= tblcompanies.DataController.GetItemByFieldName('CODESC').EditValue;


      if messagedlg('Are you sure to delete the Company: '+desc,mtconfirmation, [mbyes,mbno],0)=mrno then
       exit;
         qryaux:=tfdquery.Create(self);
        qryaux.Connection:=dm.cnnFB;
        qryaux.SQL.Add('select * from deposit where company='''+code+'''');
        qryaux.Active:=true;
        if not qryaux.Eof then
        begin
         messagedlg('The Company: '+desc+#13+' can not be deleted, it has deposits associed!!',
         mtconfirmation, [mbok],0) ;
         exit;
        end;

        qryaux.SQL.Clear;
        qryaux.Active:=false;
        qryaux.SQL.Add('delete from company where cocode='''+code+'''');
        qryaux.ExecSQL;
        showdata;
end;

procedure TFrmCompanies.tblcompaniesColumn7PropertiesButtonClick(
  Sender: TObject; AButtonIndex: Integer);
  var code,id,desc:string;
  Column: TcxGridColumn;
  ColumnDB:TcxGridDBColumn;
  swsave:boolean;
  //qryaux:tfdquery;
begin
    code:= tblcompanies.DataController.GetItemByFieldName('COCODE').EditValue;
     id:= tblcompanies.DataController.GetItemByFieldName('ID').EditValue;
     desc:= tblcompanies.DataController.GetItemByFieldName('CODESC').EditValue;
     //Column := ACellViewInfo.Item as TcxGridColumn;
  if dm.usrrol<>'ADM' then
     if not dm.VerifyOption('NavBarCompanies',dm.usrid,3) then exit;

      Application.CreateForm(TFrmCompany, FrmCompany);
      FrmCompany.op:=2;
      FrmCompany.code:=code;
      FrmCompany.id:=id;
      FrmCompany.ShowModal;
      if (FrmCompany.swsave) then
       begin
        ColumnDB := tblcompanies.GetColumnByFieldName('CODESC');
        tblcompanies.DataController.SetValue(tblcompanies.DataController.FocusedRecordIndex,
                                         ColumnDB.Index,FrmCompany.txtcompany.Text );

        ColumnDB := tblcompanies.GetColumnByFieldName('CONTACT');
        tblcompanies.DataController.SetValue(tblcompanies.DataController.FocusedRecordIndex,
                                         ColumnDB.Index,FrmCompany.txtcontact.Text );
        ColumnDB := tblcompanies.GetColumnByFieldName('TELEPHONE');
        tblcompanies.DataController.SetValue(tblcompanies.DataController.FocusedRecordIndex,
                                         ColumnDB.Index,FrmCompany.txtphone.Text );
        ColumnDB := tblcompanies.GetColumnByFieldName('EMAIL1');
        tblcompanies.DataController.SetValue(tblcompanies.DataController.FocusedRecordIndex,
                                         ColumnDB.Index,FrmCompany.txtemail1.Text );

         tblcompanies.ApplyBestFit();
       end;
       FrmCompany.Free;

end;

procedure TFrmCompanies.btnNewClick(Sender: TObject);
begin
 if dm.usrrol<>'ADM' then
    if not dm.VerifyOption('NavBarCompanies',dm.usrid,2) then exit;
 Application.CreateForm(TFrmCompany, FrmCompany);
 FrmCompany.op:=1;
 FrmCompany.ShowModal;
  if FrmCompany.swsave then
   showdata;
end;

procedure TFrmCompanies.FormClose(Sender: TObject; var Action: TCloseAction);
begin
tblcompanies.StoreToIniFile(dm.pathapp + '/gridinits/grdcompanies.ini', true, [gsoUseFilter, gsoUseSummary]);
release;
end;

procedure TFrmCompanies.FormShow(Sender: TObject);
begin
tblcompanies.RestoreFromIniFile(dm.pathapp + '/gridinits/grdcompanies.ini', true,false, [gsoUseFilter, gsoUseSummary]);
showdata;
end;

end.
