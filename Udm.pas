unit Udm;

interface

uses
  System.SysUtils,VCL.Forms, System.Classes,System.IniFiles, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Error, FireDAC.UI.Intf, FireDAC.Phys.Intf, FireDAC.Stan.Def,
  FireDAC.Stan.Pool, FireDAC.Stan.Async, FireDAC.Phys, FireDAC.Phys.MySQL,
  FireDAC.Phys.MySQLDef, FireDAC.VCLUI.Wait, Data.DB, FireDAC.Comp.Client,
  FireDAC.Phys.MSSQL, FireDAC.Phys.MSSQLDef, FireDAC.Phys.FB, FireDAC.Phys.FBDef,
  shellapi;

type
  Tdm = class(TDataModule)
    cnnmy: TFDConnection;
    cnnsql: TFDConnection;
    cnnFB: TFDConnection;
    procedure DataModuleCreate(Sender: TObject);
    function VerifyOption(nomop:string;usr,opcion:integer):boolean;
  private
    { Private declarations }
  public
    { Public declarations }
    pathapp:string;
    usrLogueado,usrrol:string;
    usrid:integer;
  end;

var
  dm: Tdm;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

{$R *.dfm}
uses IWSystem,Ucrypt, UconfigServer;

procedure Tdm.DataModuleCreate(Sender: TObject);
var IniFile: TIniFile;
  straux:string;
 // fserver:TFrmconfigServer;
begin

 pathapp:=ExtractFileDir(gsAppPath);//+'\DB';
  IniFile:= TIniFile.Create(dm.pathapp+'\disfru.ini');
  try


  with cnnFB.Params  do
   begin
     Values['Database'] :=pathapp+'\DB\DBSUBS.FDB';
     Values['Server'] := IniFile.ReadString('main','server','');
     Values['Port'] := IniFile.ReadString('main','puerto','');
   end;
  finally
     IniFile.Free;
  end;
  try
  cnnfb.Connected:=true;

  except on E: Exception do
   begin
   Application.CreateForm(TFrmconfigServer, FrmconfigServer);
   FrmconfigServer.ShowModal;
   FrmconfigServer.Free;
   Application.Terminate;

   end;

   //ShellExecute(sender, nil, PChar(Application.ExeName), nil, nil, 1);

  end;

//  IniFile:= TIniFile.Create(dm.pathapp+'\disfru.ini');
//   try
//   with dm.cnnsql.Params  do
//   begin
//     Values['Server'] := IniFile.ReadString('main','server','');
//     Values['Database'] := IniFile.ReadString('main','BD','');
//     Values['User_name'] := IniFile.ReadString('main','usuario','');
//     straux:=IniFile.ReadString('main','clave','');
//     straux:=Decrypt(straux);
//     Values['Password'] := straux;
//   end;
////     txtserver.Text:=IniFile.ReadString('main','server','');
////     spuerto.Text:=IniFile.ReadString('main','puerto','');
////     txtusuario.Text:=IniFile.ReadString('main','usuario','');
////     txtbasededatos.Text:=IniFile.ReadString('main','BD','');
////     straux:=IniFile.ReadString('main','clave','');
////     straux:=Decrypt(straux);
////     txtpass.Text:=straux;
//   finally
//     IniFile.Free;
//   end;
//   dm.cnnsql.Connected:=true;
end;
function tdm.VerifyOption(nomop:string;usr,opcion:integer):boolean;
var qry:Tfdquery;
    sql,opstr:string;
begin
   qry:=Tfdquery.Create(self);
   qry.Connection:=cnnsql;
    sql:='select *  from usrpermisos where OP_NOMBRE='''+
                nomop+''' and OP_USER='+usr.ToString;
   qry.SQL.Add(sql);
   qry.Active:=true;

   case opcion of
     1:
         if qry.FieldByName('OP_ACTIVA').asstring='1' then
          Result:=true
          else
          Result:=false;
     2:  begin
           opstr:=qry.FieldByName('OP_NUEVO').asstring;
           if qry.FieldByName('OP_NUEVO').asstring='1' then
            Result:=true
            else
            Result:=false;
         end;
     3:
         if qry.FieldByName('OP_EDITAR').asstring='1' then
          Result:=true
          else
          Result:=false;
     4:
         if qry.FieldByName('OP_ELIM').asstring='1' then
          Result:=true
          else
          Result:=false;
     5:
         if qry.FieldByName('OP_IMPRI').asstring='1' then
          Result:=true
          else
          Result:=false;
   end;


end;

end.
