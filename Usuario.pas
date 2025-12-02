unit Usuario;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, Data.DB,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, NxColumns6, NxGridView6,
  NxControls6, NxCustomGrid6, NxVirtualGrid6, NxGrid6, Vcl.StdCtrls, sCheckBox,
  Vcl.Buttons, sBitBtn, sComboBox, sEdit, sLabel, sGroupBox,sToolBar,
  cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxStyles,
  dxSkinsCore, dxSkinsDefaultPainters, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxEdit, cxNavigator, dxDateRanges, cxDBData, cxCheckBox,
  cxGridLevel, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxClasses, cxGridCustomView, cxGrid, cxEditRepositoryItems;

type
  TFrmUsuario = class(TForm)
    sLabel3: TsLabel;
    sLabel4: TsLabel;
    email: TsEdit;
    emobil: TsEdit;
    btnsave: TsBitBtn;
    sBitBtn2: TsBitBtn;
    FDQry1: TFDQuery;
    FDQry2: TFDQuery;
    FDQry3: TFDQuery;
    FDQry4: TFDQuery;
    FDQry5: TFDQuery;
    sLabel6: TsLabel;
    enombres: TsEdit;
    sLabel7: TsLabel;
    eapellido: TsEdit;
    sGroupBox1: TsGroupBox;
    sLabel1: TsLabel;
    sLabel2: TsLabel;
    sLabel5: TsLabel;
    eUserName: TsEdit;
    epass: TsEdit;
    cmbrole: TsComboBox;
    chkactive: TsCheckBox;
    gridop: TcxGrid;
    tblview1: TcxGridDBTableView;
    tblview1Column1: TcxGridDBColumn;
    tblview1Column4: TcxGridDBColumn;
    tblview1Column2: TcxGridDBColumn;
    tblview1Column3: TcxGridDBColumn;
    tblview1Column5: TcxGridDBColumn;
    tblview1Column6: TcxGridDBColumn;
    tblview1Column7: TcxGridDBColumn;
    tblview1Column8: TcxGridDBColumn;
    tblview1Column9: TcxGridDBColumn;
    gridopLevel1: TcxGridLevel;
    ds: TDataSource;
    qryper: TFDQuery;
    cxEditRepository1: TcxEditRepository;
    repocheck1: TcxEditRepositoryCheckBoxItem;
    sLabel8: TsLabel;
    qryperID: TIntegerField;
    qryperNOMBRE: TWideStringField;
    qryperDESCRIPCION: TWideStringField;
    qryperGRUPO: TWideStringField;
    qryperACTIVO: TWideStringField;
    qryperNUEVO: TWideStringField;
    qryperEDITAR: TWideStringField;
    qryperELIM: TWideStringField;
    qryperIMPRI: TWideStringField;
    procedure sBitBtn2Click(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure showdata;
    function  checkdata:boolean;
    procedure btnsaveClick(Sender: TObject);
    procedure cmbroleChange(Sender: TObject);
    Procedure mostrarPermisos;
  private
    { Private declarations }
     swloading:boolean;
  public
    { Public declarations }
    op:integer;
    usern,id:string;

    swsaved:boolean;
    toolbar:TsToolbar;
  end;

var
  FrmUsuario: TFrmUsuario;

implementation

{$R *.dfm}

uses udm,ucrypt;
procedure TFrmUsuario.showdata;
var i:integer;
 begin

     // fdqry4.SQL.Clear;
    //  fdqry4.SQL.Add('select * from userPermits where PER_USER='''+usern+'''');
     // fdqry4.active:=true;
     //if fdqry4.Eof then
     // checkoptions;

    //  ShowMenuOptions;

      fdqry1.ParamByName('id').AsInteger:=id.ToInteger;
      fdqry1.Active:=true;
      if fdqry1.Eof then
      exit;
      enombres.Text:=fdqry1.FieldByName('usr_nombre').AsString;
      eapellido.Text:=fdqry1.FieldByName('usr_apellido').AsString;
      eusername.Text:=fdqry1.FieldByName('usr_login').AsString;
      eusername.ReadOnly:=true;
      epass.Text:=decrypt(fdqry1.FieldByName('usr_pass').AsString);
      epass.ReadOnly:=true;
      cmbrole.Text:=fdqry1.FieldByName('usr_rol').AsString;
      email.Text:=fdqry1.FieldByName('usr_email').AsString;
      emobil.Text:=fdqry1.FieldByName('usr_celular').AsString;
      if fdqry1.FieldByName('usr_activo').AsInteger=1 then
      chkactive.Checked:=true
      else
      chkactive.Checked:=false;


 end;

function TFrmUsuario.checkdata:boolean;
var qry: Tfdquery;
begin
qry:=Tfdquery.Create(self);
qry.Connection:=dm.cnnFB;

  if(enombres.Text='') then
        begin
          enombres.SetFocus;
          Messagedlg('Enter the First Name!!',
          mtinformation, [mbOK],0);
          result:=false;
          exit;
        end;
  if(eapellido.Text='') then
        begin
          eapellido.SetFocus;
          Messagedlg('Enter last Name!!',
          mtinformation, [mbOK],0);
          result:=false;
          exit;
        end;
if op=1 then
  begin
       if(eusername.Text='') then
        begin
          eusername.SetFocus;
          Messagedlg('Enter the name user!!',
          mtinformation, [mbOK],0);
          result:=false;
          exit;
        end;

        qry.Active:=false;
        qry.SQL.Clear;
        qry.SQL.Add('Select * from usuarios where usr_login='''+eusername.Text+'''');
        qry.Active:=true;
        if not qry.Eof then
        begin
          eusername.SetFocus;
          Messagedlg('Exists an user registered wit sam login name !!',
          mtinformation, [mbOK],0);
          fdqry1.Active:=false;
          result:=false;
          exit;
        end;
        qry.Active:=false;
   end;
   if(epass.Text='') then
  begin
    epass.SetFocus;
    Messagedlg('Enter the password!!',
    mtinformation, [mbOK],0);
    result:=false;
    exit;
  end;
   if(cmbrole.Text='') then
  begin
    cmbrole.SetFocus;
    Messagedlg('Select the Rol!!',
    mtinformation, [mbOK],0);
    result:=false;
    exit;
  end;
  (* if(email.Text='') then
  begin
    email.SetFocus;
    Messagedlg('Ingrese un Email Válido!!',
    mtinformation, [mbOK],0);
    result:=false;
    exit;
  end;*)

Result:=true;
end;
Procedure TFrmUsuario.mostrarPermisos;
var qryaux:tfdquery;

begin
     qryper.Active:=false;
    if cmbrole.Text='' then
     begin
       cmbrole.SetFocus;
       messagedlg('Select the Rol!!!', mtwarning,[mbok],0);
       exit;
     end;

   qryper.Active:=true;
   qryaux:=tfdquery.Create(self);
   qryaux.Connection:=dm.cnnFB;
   qryaux.SQL.Add('select * from permisos_rol where rol='''+cmbrole.Text+'''');
   qryaux.Active:=true;
   if(qryaux.Eof) then exit;
   while not qryper.Eof do
     begin
       qryaux.Filtered:=false;
       qryaux.Filter:='idop='+qryper.FieldByName('id').AsString;
       qryaux.Filtered:=true;
       if(not qryaux.Eof) then
       begin
          qryper.Edit;
          qryper.FieldByName('activo').AsString:=qryaux.FieldByName('activo').AsString;
          qryper.FieldByName('nuevo').AsString:=qryaux.FieldByName('nuevo').AsString;
          qryper.FieldByName('editar').AsString:=qryaux.FieldByName('editar').AsString;
          qryper.FieldByName('elim').AsString:=qryaux.FieldByName('elim').AsString;
          qryper.FieldByName('impri').AsString:=qryaux.FieldByName('impri').AsString;

       end;

       qryper.Next;
     end;
     qryper.First;

   if op=2 then
   begin
   qryaux.Filtered:=false;
   qryaux.SQL.Clear;
   qryaux.SQL.Add('select * from usrpermisos WHERE OP_USER='+id);
   qryaux.Active:=true;

    if(qryaux.Eof) then exit;
   while not qryper.Eof do
     begin
       qryaux.Filtered:=false;
       qryaux.Filter:='OP_ID='+qryper.FieldByName('id').AsString;
       qryaux.Filtered:=true;
       if(not qryaux.Eof) then
       begin
          qryper.Edit;
          qryper.FieldByName('activo').AsString:=qryaux.FieldByName('OP_ACTIVA').AsString;
          qryper.FieldByName('nuevo').AsString:=qryaux.FieldByName('OP_NUEVO').AsString;
          qryper.FieldByName('editar').AsString:=qryaux.FieldByName('OP_EDITAR').AsString;
          qryper.FieldByName('elim').AsString:=qryaux.FieldByName('OP_ELIM').AsString;
          qryper.FieldByName('impri').AsString:=qryaux.FieldByName('OP_IMPRI').AsString;

       end;

       qryper.Next;
     end;

   end;
    qryper.First;
    tblview1.ViewData.Expand(true);

end;

procedure TFrmUsuario.cmbroleChange(Sender: TObject);
begin
mostrarPermisos;
end;

procedure TFrmUsuario.btnsaveClick(Sender: TObject);
var qry:TFDQuery;
  qry01:tfdquery;
i,swop,nuevoid,idop:integer;
straux:string;
activo,editar,
nuevo,elim,impri,nom,descrip:string;

begin
 qry01:=tfdquery.Create(self);
 qry01.Connection:=dm.cnnFB;
   if not Checkdata then
      exit ;
 case op of
    1: begin
        if MessageDlg('Are you sure to save the user data?',
        mtConfirmation, [mbYes, mbNo], 0) = mrNo then
        begin
        exit ;
        end;

        try
           qry:=TFDQuery.Create(self);
           qry.Connection:=dm.cnnFB;
            with  FDqry2 do
            begin
             //USR_LOGIN,USR_PASS,
             //USR_NOMBRE,USR_APELLIDO,USR_CELULAR,USR_ACTIVO,
            // USR_EMAIL,USR_ROL
             //Params['NAME'].AsString:=txtname.Text;
             ParamByName('USR_NOMBRE').AsString:=enombres.Text;
             ParamByName('USR_APELLIDO').AsString:=eapellido.Text;
             ParamByName('USR_LOGIN').AsString:=eusername.Text;
             straux:=Encrypt(epass.Text);
             ParamByName('USR_PASS').AsString:=Encrypt(epass.Text);
             ParamByName('USR_ROL').AsString:=cmbrole.Text;
             if chkactive.Checked then
             ParamByName('USR_ACTIVO').AsInteger:=1
             else
             ParamByName('USR_ACTIVO').AsInteger:=0;
             ParamByName('USR_EMAIL').AsString:=email.Text;
             ParamByName('USR_CELULAR').AsString:=emobil.Text;
             ParamByName('USR_FREG').AsDate:=now;
             ExecSQL;
            end;
           qry.SQL.Clear;
           qry.SQL.Add('select max(usr_id) from usuarios');
           QRY.Active:=true;
           nuevoid:=qry.Fields[0].AsInteger;
     if cmbrole.Text<>'ADM' then
          begin
            usern:=eusername.Text;
             qry01.SQL.Add('delete from usrpermisos where OP_USER=-1500');
             qry01.ExecSQL;
             qry01.SQL.Clear;

             qry01.SQL.Add('insert into  usrpermisos (OP_USER,OP_ID,OP_NOMBRE,' +
                           'OP_DESC,OP_ACTIVA,OP_NUEVO,OP_EDITAR,OP_ELIM,OP_IMPRI)'+
                           ' values(:OP_USER,:OP_ID,:OP_NOMBRE,' +
                           ':OP_DESC,:OP_ACTIVA,:OP_NUEVO,:OP_EDITAR,:OP_ELIM,:OP_IMPRI)');
             qry01.ParamByName('OP_USER').DataType:=tfieldtype.ftInteger;
             qry01.ParamByName('OP_ID').DataType:=tfieldtype.ftInteger;
             qry01.ParamByName('OP_NOMBRE').DataType:=tfieldtype.ftString;
             qry01.ParamByName('OP_DESC').DataType:=tfieldtype.ftString;
             qry01.ParamByName('OP_ACTIVA').DataType:=tfieldtype.ftString;
             qry01.ParamByName('OP_NUEVO').DataType:=tfieldtype.ftString;
             qry01.ParamByName('OP_EDITAR').DataType:=tfieldtype.ftString;
             qry01.ParamByName('OP_ELIM').DataType:=tfieldtype.ftString;
             qry01.ParamByName('OP_IMPRI').DataType:=tfieldtype.ftString;

              qryper.First;
              while not qryper.Eof do
              begin
                 idop:=qryper.FieldByName('id').asinteger;
                 activo:=qryper.FieldByName('activo').AsString;
                 editar:=qryper.FieldByName('editar').asstring;
                 nuevo:=qryper.FieldByName('nuevo').AsString;
                 elim:=qryper.FieldByName('elim').AsString;
                 impri:=qryper.FieldByName('impri').asstring;
                 nom:=qryper.FieldByName('nombre').asstring;
                 descrip:= qryper.FieldByName('descripcion').asstring;

                 qry01.ParamByName('OP_USER').AsInteger:=nuevoid;
                 qry01.ParamByName('OP_ID').AsInteger:=idop;
                 qry01.ParamByName('OP_NOMBRE').AsString:=nom;
                 qry01.ParamByName('OP_DESC').AsString:=descrip;
                 qry01.ParamByName('OP_ACTIVA').AsString:=activo;
                 qry01.ParamByName('OP_EDITAR').AsString:=editar;
                 qry01.ParamByName('OP_NUEVO').AsString:=nuevo;
                 qry01.ParamByName('OP_ELIM').AsString:=elim;
                 qry01.ParamByName('OP_IMPRI').AsString:=impri;
                qry01.ExecSQL;
                qryper.Next;
              end;
          end;

         swsaved:=true;
         close;

        except
        on E : Exception do
        ShowMessage(E.ClassName+' error raised, with message : '+E.Message);

        end;

       end;
    2: begin
       if MessageDlg('Are you sure to edit the user data?',
        mtConfirmation, [mbYes, mbNo], 0) = mrNo then
        begin
        exit ;
        end;

        try
            with  FDqry3 do
            begin
             //Params['NAME'].AsString:=txtname.Text;
             ParamByName('ID').AsInteger:=ID.ToInteger;
             ParamByName('USR_ROL').AsString:=cmbrole.Text;
             if chkactive.Checked then
             ParamByName('USR_ACTIVO').AsInteger:=1
             else
             ParamByName('USR_ACTIVO').AsInteger:=0;
             ParamByName('USR_EMAIL').AsString:=email.Text;
             ParamByName('USR_CELULAR').AsString:=emobil.Text;
             ParamByName('USR_NOMBRE').AsString:=eNOMBRES.Text;
             ParamByName('USR_APELLIDO').AsString:=eAPELLIDO.Text;
            end;

         fdqry3.ExecSQL;

           if cmbrole.Text<>'ADM' then
          begin
            usern:=eusername.Text;
             qry01.SQL.Add('delete from usrpermisos where OP_USER='+id);
             qry01.ExecSQL;
             qry01.SQL.Clear;

             qry01.SQL.Add('insert into  usrpermisos (OP_USER,OP_ID,OP_NOMBRE,' +
                           'OP_DESC,OP_ACTIVA,OP_NUEVO,OP_EDITAR,OP_ELIM,OP_IMPRI)'+
                           ' values(:OP_USER,:OP_ID,:OP_NOMBRE,' +
                           ':OP_DESC,:OP_ACTIVA,:OP_NUEVO,:OP_EDITAR,:OP_ELIM,:OP_IMPRI)');
             qry01.ParamByName('OP_USER').DataType:=tfieldtype.ftInteger;
             qry01.ParamByName('OP_ID').DataType:=tfieldtype.ftInteger;
             qry01.ParamByName('OP_NOMBRE').DataType:=tfieldtype.ftString;
             qry01.ParamByName('OP_DESC').DataType:=tfieldtype.ftString;
             qry01.ParamByName('OP_ACTIVA').DataType:=tfieldtype.ftString;
             qry01.ParamByName('OP_NUEVO').DataType:=tfieldtype.ftString;
             qry01.ParamByName('OP_EDITAR').DataType:=tfieldtype.ftString;
             qry01.ParamByName('OP_ELIM').DataType:=tfieldtype.ftString;
             qry01.ParamByName('OP_IMPRI').DataType:=tfieldtype.ftString;

              qryper.First;
              while not qryper.Eof do
              begin
                 idop:=qryper.FieldByName('id').asinteger;
                 activo:=qryper.FieldByName('activo').AsString;
                 editar:=qryper.FieldByName('editar').asstring;
                 nuevo:=qryper.FieldByName('nuevo').AsString;
                 elim:=qryper.FieldByName('elim').AsString;
                 impri:=qryper.FieldByName('impri').asstring;
                 nom:=qryper.FieldByName('nombre').asstring;
                 descrip:= qryper.FieldByName('descripcion').asstring;

                 qry01.ParamByName('OP_USER').AsInteger:=strtoint(id);
                 qry01.ParamByName('OP_ID').AsInteger:=idop;
                 qry01.ParamByName('OP_NOMBRE').AsString:=nom;
                 qry01.ParamByName('OP_DESC').AsString:=descrip;
                 qry01.ParamByName('OP_ACTIVA').AsString:=activo;
                 qry01.ParamByName('OP_EDITAR').AsString:=editar;
                 qry01.ParamByName('OP_NUEVO').AsString:=nuevo;
                 qry01.ParamByName('OP_ELIM').AsString:=elim;
                 qry01.ParamByName('OP_IMPRI').AsString:=impri;
                qry01.ExecSQL;
                qryper.Next;
              end;
          end;

            //  messagedlg('Los permisos de Rol fueron grabados satisfactoriamente!!!',
             // mtinformation,[mbok],0);
           qryper.First;

         swsaved:=true;
         close;

        except
        on E : Exception do
        ShowMessage(E.ClassName+' error raised, with message : '+E.Message);

        end;

       end;
 end;

end;

procedure TFrmUsuario.FormShow(Sender: TObject);
 var i:integer;
  qry :TFDQuery;
begin
  swloading:=true;
case op of
 1: begin
     caption:='User - [New]';
     qry:=TFDQuery.Create(self);
     qry.Connection:=dm.cnnFB;

     end;

    2: begin
       caption:='User - [Edit]';
       showdata;
       mostrarPermisos;
       end;
 end;
 swsaved:=false;
 swloading:=false;
end;

procedure TFrmUsuario.sBitBtn2Click(Sender: TObject);
begin
close;
end;

end.
