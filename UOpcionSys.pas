unit UOpcionSys;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, Data.DB,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, Vcl.StdCtrls, sLabel, sEdit,
  Vcl.Buttons, sBitBtn, sComboBox;

type
  TFrmOpcionSys = class(TForm)
    btnguardar: TsBitBtn;
    btncerrar: TsBitBtn;
    txtnombre: TsEdit;
    txtdescrip: TsEdit;
    sLabel1: TsLabel;
    sLabel2: TsLabel;
    qry: TFDQuery;
    sLabel3: TsLabel;
    cmbgrupo: TsComboBox;
    procedure btncerrarClick(Sender: TObject);
    procedure btnguardarClick(Sender: TObject);
    function validar:boolean;
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    op,idop:integer;
    swok:boolean;
  end;

var
  FrmOpcionSys: TFrmOpcionSys;

implementation

{$R *.dfm}

uses Udm;



procedure TFrmOpcionSys.btncerrarClick(Sender: TObject);
begin
close;
end;
function TFrmOpcionSys.validar:boolean;
var qryaux:tfdquery;
begin
   qryaux:=tfdquery.Create(self);
   qryaux.Connection:=dm.cnnFB;

   if(txtnombre.Text='') then
   begin
     txtnombre.SetFocus;
     messagedlg('Enter the Name !!',mtwarning, [mbok],0);
     result:=false;
     exit;
   end;
   case op of
       1: begin
          qryaux.SQL.Add('select * from sys_opciones where nombre='''+txtnombre.Text+'''');
          end;
       2: begin
          qryaux.SQL.Add('select * from sys_opciones where nombre='''+txtnombre.Text+''''+
                         ' and id<>'+idop.ToString);
          end;
   end;
    qryaux.Active:=true;
   if(not qryaux.Eof) then
   begin
     txtnombre.SetFocus;
     messagedlg('Exists an option with same name!!!',mtwarning, [mbok],0);
     result:=false;
     exit;
   end;
    if(txtdescrip.Text='') then
   begin
     txtdescrip.SetFocus;
     messagedlg('Enter the Description !!',mtwarning, [mbok],0);
     result:=false;
      exit;
   end;
   if(cmbgrupo.Text='') then
   begin
     cmbgrupo.SetFocus;
     messagedlg('Select the Group !!',mtwarning, [mbok],0);
     result:=false;
      exit;
   end;


  result:=true;
end;
procedure TFrmOpcionSys.btnguardarClick(Sender: TObject);
begin
if(not validar) then exit;
case op of
 1: begin
     qry.SQL.Clear;
     qry.SQL.Add('insert into sys_opciones(nombre,descripcion,grupo)'+
                 ' values(:nombre,:descripcion,:grupo) ' );
     qry.ParamByName('nombre').DataType:=tfieldtype.ftString;
     qry.ParamByName('descripcion').DataType:=tfieldtype.ftString;
     qry.ParamByName('grupo').DataType:=tfieldtype.ftString;
     qry.ParamByName('nombre').AsString:=txtnombre.Text;
     qry.ParamByName('descripcion').AsString:=txtdescrip.Text;
     qry.ParamByName('grupo').AsString:=cmbgrupo.Text;
     qry.ExecSQL;
     swok:=true;
      close;
    end;
 2: begin //Editar
    qry.SQL.Clear;
     qry.SQL.Add('update sys_opciones set nombre=:nombre,descripcion=:descripcion '+
                 ',grupo=:grupo where id= '+idop.ToString );
     qry.ParamByName('nombre').DataType:=tfieldtype.ftString;
     qry.ParamByName('descripcion').DataType:=tfieldtype.ftString;
     qry.ParamByName('grupo').DataType:=tfieldtype.ftString;
     qry.ParamByName('nombre').AsString:=txtnombre.Text;
     qry.ParamByName('descripcion').AsString:=txtdescrip.Text;
     qry.ParamByName('grupo').AsString:=cmbgrupo.Text;
     qry.ExecSQL;
     swok:=true;
     close;

    end;
end;
end;

procedure TFrmOpcionSys.FormShow(Sender: TObject);
begin
 swok:=false;
end;

end.
