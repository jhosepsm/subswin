unit USysOpciones;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxStyles, dxSkinsCore, dxSkinsDefaultPainters,
  cxCustomData, cxFilter, cxData, cxDataStorage, cxEdit, cxNavigator,
  dxDateRanges, Data.DB, cxDBData, cxCalendar, Vcl.StdCtrls, Vcl.Buttons,
  sBitBtn, cxGridLevel, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxClasses, cxGridCustomView, cxGrid, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, cxButtonEdit;

type
  TFrmSysOpciones = class(TForm)
    con: TcxGrid;
    tblview1: TcxGridDBTableView;
    Nombre: TcxGridDBColumn;
    Descripcion: TcxGridDBColumn;
    tblview1Column4: TcxGridDBColumn;
    tblview1Column5: TcxGridDBColumn;
    conLevel1: TcxGridLevel;
    sBitBtn1: TsBitBtn;
    btnnueva: TsBitBtn;
    qry: TFDQuery;
    ds: TDataSource;
    tblview1Column1: TcxGridDBColumn;
    cxStyleRepository1: TcxStyleRepository;
    tblview1Column2: TcxGridDBColumn;
    procedure sBitBtn1Click(Sender: TObject);
    procedure btnnuevaClick(Sender: TObject);
    procedure mostrar;
    procedure FormShow(Sender: TObject);
    procedure tblview1CellClick(Sender: TcxCustomGridTableView;
      ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
      AShift: TShiftState; var AHandled: Boolean);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmSysOpciones: TFrmSysOpciones;

implementation

{$R *.dfm}

uses UOpcionSys, udm;

procedure TFrmSysOpciones.btnnuevaClick(Sender: TObject);
begin
Application.CreateForm(TFrmOpcionSys, FrmOpcionSys);
FrmOpcionSys.op:=1;
FrmOpcionSys.ShowModal;
if FrmOpcionSys.swok then
   mostrar;
FrmOpcionSys.Free;
end;
procedure TFrmSysOpciones.FormShow(Sender: TObject);
begin
mostrar;
end;

procedure TFrmSysOpciones.mostrar;
begin
  qry.Active:=false;
  qry.Active:=true;

end;

procedure TFrmSysOpciones.sBitBtn1Click(Sender: TObject);
begin
close;
end;

procedure TFrmSysOpciones.tblview1CellClick(Sender: TcxCustomGridTableView;
  ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
  AShift: TShiftState; var AHandled: Boolean);
  var nom,descrip,grupo:string;
  id:integer;
  qryaux:tfdquery;
begin
     if(tblview1.DataController.RowCount=0) then exit;
     if AcellViewinfo.Item.Caption='Edit' then
      begin
      id:=tblview1.DataController.GetItemByFieldName('id').EditValue;
      nom:=tblview1.DataController.GetItemByFieldName('nombre').EditValue;
      descrip:=tblview1.DataController.GetItemByFieldName('descripcion').EditValue;
      grupo:=tblview1.DataController.GetItemByFieldName('grupo').EditValue;


      Application.CreateForm(TFrmOpcionSys, FrmOpcionSys);
      FrmOpcionSys.txtnombre.Text:=nom;
      FrmOpcionSys.txtdescrip.Text:=descrip;
      FrmOpcionSys.cmbgrupo.Text:=grupo;
      FrmOpcionSys.idop:=id;
      FrmOpcionSys.op:=2;
      FrmOpcionSys.ShowModal;
      if FrmOpcionSys.swok then
         mostrar;
      FrmOpcionSys.Free;

      end;

      if AcellViewinfo.Item.Caption='Del' then
      begin
         id:=tblview1.DataController.GetItemByFieldName('id').EditValue;
         nom:=tblview1.DataController.GetItemByFieldName('nombre').EditValue;
        descrip:=tblview1.DataController.GetItemByFieldName('descripcion').EditValue;
       if messagedlg('Are sure to delete the Option:'+descrip+' ?', mtconfirmation,[mbyes,mbno],0)=mryes then
         begin
           qryaux:=tfdquery.Create(self);
           qryaux.Connection:=dm.cnnsql;
           qryaux.SQL.Add('delete from sys_opciones where id='+id.ToString);
           qryaux.ExecSQL;
           mostrar;
         end;


      end;
end;

end.
