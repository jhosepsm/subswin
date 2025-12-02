unit UPermisosRol;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxStyles, dxSkinsCore, dxSkinsDefaultPainters,
  cxCustomData, cxFilter, cxData, cxDataStorage, cxEdit, cxNavigator,
  dxDateRanges, Data.DB, cxDBData, cxCalendar, cxButtonEdit, Vcl.StdCtrls,
  Vcl.Buttons, sBitBtn, sComboBox, sLabel, cxGridLevel, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxClasses, cxGridCustomView, cxGrid,
  cxCheckBox, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client,
  cxEditRepositoryItems;

type
  TFrmPermisosRol = class(TForm)
    sLabel3: TsLabel;
    cmbrol: TsComboBox;
    btnguardar: TsBitBtn;
    btncerrar: TsBitBtn;
    ds: TDataSource;
    qry: TFDQuery;
    tblview1: TcxGridDBTableView;
    gridopLevel1: TcxGridLevel;
    gridop: TcxGrid;
    tblview1Column1: TcxGridDBColumn;
    tblview1Column2: TcxGridDBColumn;
    tblview1Column3: TcxGridDBColumn;
    tblview1Column4: TcxGridDBColumn;
    tblview1Column5: TcxGridDBColumn;
    tblview1Column6: TcxGridDBColumn;
    tblview1Column7: TcxGridDBColumn;
    tblview1Column8: TcxGridDBColumn;
    tblview1Column9: TcxGridDBColumn;
    cxEditRepository1: TcxEditRepository;
    repocheck1: TcxEditRepositoryCheckBoxItem;
    qryID: TIntegerField;
    qryNOMBRE: TWideStringField;
    qryDESCRIPCION: TWideStringField;
    qryGRUPO: TWideStringField;
    qryACTIVO: TWideStringField;
    qryNUEVO: TWideStringField;
    qryEDITAR: TWideStringField;
    qryELIM: TWideStringField;
    qryIMPRI: TWideStringField;
    procedure btncerrarClick(Sender: TObject);
    procedure cmbrolChange(Sender: TObject);
    Procedure mostrar;
    procedure btnguardarClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmPermisosRol: TFrmPermisosRol;

implementation

{$R *.dfm}

uses udm;

procedure TFrmPermisosRol.btncerrarClick(Sender: TObject);
begin
close;
end;
Procedure TFrmPermisosRol.mostrar;
var qryaux:tfdquery;

begin
     qry.Active:=false;
    if cmbrol.Text='' then
     begin
       cmbrol.SetFocus;
       messagedlg('Seleccione el Rol!!!', mtwarning,[mbok],0);
       exit;
     end;

   qry.Active:=true;
   qryaux:=tfdquery.Create(self);
   qryaux.Connection:=dm.cnnFB;
   qryaux.SQL.Add('select * from permisos_rol where rol='''+cmbrol.Text+'''');
   qryaux.Active:=true;
   if(qryaux.Eof) then exit;
   while not qry.Eof do
     begin
       qryaux.Filtered:=false;
       qryaux.Filter:='idop='+qry.FieldByName('id').AsString;
       qryaux.Filtered:=true;
       if(not qryaux.Eof) then
       begin
          qry.Edit;
          qry.FieldByName('activo').AsString:=qryaux.FieldByName('activo').AsString;
          qry.FieldByName('nuevo').AsString:=qryaux.FieldByName('nuevo').AsString;
          qry.FieldByName('editar').AsString:=qryaux.FieldByName('editar').AsString;
          qry.FieldByName('elim').AsString:=qryaux.FieldByName('elim').AsString;
          qry.FieldByName('impri').AsString:=qryaux.FieldByName('impri').AsString;

       end;

       qry.Next;
     end;
     qry.First;
     tblview1.ApplyBestFit();

end;
procedure TFrmPermisosRol.btnguardarClick(Sender: TObject);
var qry01:tfdquery;
  idop:integer;
  activo,editar,nuevo,elim,impri:string;
begin
 qry01:=tfdquery.Create(self);
 qry01.Connection:=dm.cnnFB;
 if messagedlg('Are you sure to save the Rol permits?', mtconfirmation,[mbyes,mbno],0)=mryes then
 begin

 qry01.SQL.Add('delete from permisos_rol where rol='''+cmbrol.Text+'''');
 qry01.ExecSQL;
 qry01.SQL.Clear;
 qry01.SQL.Add('insert into  permisos_rol (idop,rol,activo,editar,nuevo,elim,impri)'+
                 ' values(:idop,:rol,:activo,:editar,:nuevo,:elim,:impri)');
 qry01.ParamByName('idop').DataType:=tfieldtype.ftInteger;
 qry01.ParamByName('rol').DataType:=tfieldtype.ftString;
 qry01.ParamByName('activo').DataType:=tfieldtype.ftString;
 qry01.ParamByName('editar').DataType:=tfieldtype.ftString;
 qry01.ParamByName('nuevo').DataType:=tfieldtype.ftString;
 qry01.ParamByName('elim').DataType:=tfieldtype.ftString;
 qry01.ParamByName('impri').DataType:=tfieldtype.ftString;

  qry.First;
  while not qry.Eof do
  begin
     idop:=qry.FieldByName('id').asinteger;
     activo:=qry.FieldByName('activo').AsString;
     editar:=qry.FieldByName('editar').asstring;
     nuevo:=qry.FieldByName('nuevo').AsString;
     elim:=qry.FieldByName('elim').AsString;
     impri:=qry.FieldByName('impri').asstring;

     qry01.ParamByName('idop').AsInteger:=idop;
     qry01.ParamByName('rol').AsString:=cmbrol.Text;
     qry01.ParamByName('activo').AsString:=activo;
     qry01.ParamByName('editar').AsString:=editar;
     qry01.ParamByName('nuevo').AsString:=nuevo;
     qry01.ParamByName('elim').AsString:=elim;
     qry01.ParamByName('impri').AsString:=impri;
    qry01.ExecSQL;
    qry.Next;
  end;
 end;
    messagedlg('The data was saved successfully!!!',
    mtinformation,[mbok],0);
 qry.First;

end;

procedure TFrmPermisosRol.cmbrolChange(Sender: TObject);
begin
mostrar;
end;

procedure TFrmPermisosRol.FormClose(Sender: TObject; var Action: TCloseAction);
begin
release;
end;

procedure TFrmPermisosRol.FormShow(Sender: TObject);
begin
tblview1.GetColumnByFieldName('grupo').Visible:=false;
end;

end.
