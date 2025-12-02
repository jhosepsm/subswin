unit Uschemes;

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
  Vcl.StdCtrls, Vcl.Buttons, sBitBtn;

type
  TFrmSchemes = class(TForm)
    btnNew: TsBitBtn;
    cxGrid1: TcxGrid;
    tblschemes: TcxGridDBTableView;
    tblschemesColumn1: TcxGridDBColumn;
    tblschemesColumn2: TcxGridDBColumn;
    tblschemesColumn7: TcxGridDBColumn;
    tblschemesColumn6: TcxGridDBColumn;
    cxGrid1Level1: TcxGridLevel;
    qry: TFDQuery;
    ds: TDataSource;
    tblschemesColumn3: TcxGridDBColumn;
    tblschemesColumn4: TcxGridDBColumn;
    tblschemesColumn5: TcxGridDBColumn;
    tblschemesColumn8: TcxGridDBColumn;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure showdata;
    procedure FormShow(Sender: TObject);
    procedure btnNewClick(Sender: TObject);
    procedure tblschemesColumn7PropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    procedure tblschemesColumn6PropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmSchemes: TFrmSchemes;

implementation

{$R *.dfm}

uses Uscheme, Udm;

procedure TFrmSchemes.btnNewClick(Sender: TObject);
begin
  if dm.usrrol<>'ADM' then
   if not dm.VerifyOption('NavBarSchemes',dm.usrid,2) then exit;

 Application.CreateForm(TFrmscheme, Frmscheme);
   Frmscheme.op:=1;
   Frmscheme.ShowModal;
   if Frmscheme.swsave then
      showdata;
end;

procedure TFrmSchemes.FormClose(Sender: TObject; var Action: TCloseAction);
begin
tblschemes.StoreToIniFile(dm.pathapp + '/gridinits/grdschemes.ini', true, [gsoUseFilter, gsoUseSummary]);
release;
end;
procedure TFrmSchemes.FormShow(Sender: TObject);
begin
tblschemes.RestoreFromIniFile(dm.pathapp + '/gridinits/grdschemes.ini', true,false, [gsoUseFilter, gsoUseSummary]);
showdata;
end;

procedure TFrmSchemes.showdata;
begin
      qry.Active:=false;
      qry.Active:=true;
      tblschemes.ApplyBestFit();
end;
procedure TFrmSchemes.tblschemesColumn6PropertiesButtonClick(Sender: TObject;
  AButtonIndex: Integer);
 var qryaux:tfdquery;
 code,desc:string;
begin
  if dm.usrrol<>'ADM' then
        if not dm.VerifyOption('NavBarSchemes',dm.usrid,4) then exit;

       if messagedlg('Are you sure to delete the Scheme: '+desc,mtconfirmation, [mbyes,mbno],0)=mrno then
          exit;
       code:= tblschemes.DataController.GetItemByFieldName('scheme').EditValue;
       desc:= tblschemes.DataController.GetItemByFieldName('SCDESC').EditValue;

        qryaux:=tfdquery.Create(self);
        qryaux.Connection:=dm.cnnfb;
        qryaux.SQL.Add('select * from deposit where coscheme='''+code+'''');
        qryaux.Active:=true;
        if not qryaux.Eof then
        begin
         messagedlg('The Scheme: '+desc+#13+' can not be deleted, it has deposits associed!!',
         mtconfirmation, [mbok],0) ;
         exit;
        end;

        qryaux.SQL.Clear;
        qryaux.Active:=false;
        qryaux.SQL.Add('delete from scheme where scheme='''+code+'''');
        qryaux.ExecSQL;
        showdata;
end;

procedure TFrmSchemes.tblschemesColumn7PropertiesButtonClick(Sender: TObject;
  AButtonIndex: Integer);
  var code,desc:string;
begin
     code:= tblschemes.DataController.GetItemByFieldName('scheme').EditValue;
     desc:= tblschemes.DataController.GetItemByFieldName('SCDESC').EditValue;

        if dm.usrrol<>'ADM' then
        if not dm.VerifyOption('NavBarSchemes',dm.usrid,3) then exit;

          Application.CreateForm(TFrmscheme, Frmscheme);
         Frmscheme.op:=2;
         Frmscheme.code:=code;
         Frmscheme.txtcode.Text:=code;
         Frmscheme.txtdescrip.Text:=tblschemes.DataController.GetItemByFieldName('SCDESC').EditValue;
         Frmscheme.RATE.Text:=tblschemes.DataController.GetItemByFieldName('RATE').EditValue;
         Frmscheme.SICK.text:=tblschemes.DataController.GetItemByFieldName('SICK').EditValue;
         Frmscheme.RAND.text:=tblschemes.DataController.GetItemByFieldName('RAND').EditValue;
         Frmscheme.FUNERAL.text:=tblschemes.DataController.GetItemByFieldName('FUNERAL').EditValue;

         Frmscheme.ShowModal;
         if Frmscheme.swsave then
         showdata;
         Frmscheme.Free;




end;

end.
