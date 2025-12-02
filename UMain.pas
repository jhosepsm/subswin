unit UMain;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Data.DB, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, Vcl.Grids, Vcl.DBGrids,
  Vcl.ComCtrls, Vcl.Menus, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, dxSkinsCore, dxSkinsDefaultPainters, dxNavBar,
  dxNavBarCollns, cxClasses, dxNavBarBase, cxPC, dxBarBuiltInMenu, dxTabbedMDI,
  System.ImageList, Vcl.ImgList, cxImageList,ShellAPI, Vcl.ExtCtrls,
  cxContainer, cxEdit, acPNG, cxImage;

type
  TFrmMain = class(TForm)
    MainMenu1: TMainMenu;
    S1: TMenuItem;
    E1: TMenuItem;
    Stbar: TStatusBar;
    dxNavBar1: TdxNavBar;
    dxNavBar1Group1: TdxNavBarGroup;
    NavBarDashBoard: TdxNavBarItem;
    NavBarDeposits: TdxNavBarItem;
    NavBarReports: TdxNavBarItem;
    NavBarUsers: TdxNavBarItem;
    dxNavBar1Group2: TdxNavBarGroup;
    NavBarBranches: TdxNavBarItem;
    NavBarCompanies: TdxNavBarItem;
    NavBarCategories: TdxNavBarItem;
    NavBarRegions: TdxNavBarItem;
    NavBarCouncils: TdxNavBarItem;
    NavBarSchemes: TdxNavBarItem;
    dxTabbedMDIManager1: TdxTabbedMDIManager;
    vi: TcxImageList;
    NavBarRoles: TdxNavBarItem;
    s2: TMenuItem;
    S3: TMenuItem;
    N1: TMenuItem;
    C1: TMenuItem;
    Timer1: TTimer;
    qry6: TFDQuery;
    R1: TMenuItem;
    D1: TMenuItem;
    M1: TMenuItem;
    y1: TMenuItem;
    A1: TMenuItem;
    D2: TMenuItem;
    S4: TMenuItem;
    C2: TMenuItem;
    T1: TMenuItem;
    R2: TMenuItem;
    S5: TMenuItem;
    R3: TMenuItem;
    f1: TMenuItem;
    L1: TMenuItem;
    A2: TMenuItem;
    I1: TMenuItem;
    m2: TMenuItem;
    B1: TMenuItem;
    C3: TMenuItem;
    R4: TMenuItem;
    R5: TMenuItem;
    B2: TMenuItem;
    C4: TMenuItem;
    R6: TMenuItem;
    B3: TMenuItem;
    C5: TMenuItem;
    S6: TMenuItem;
    R7: TMenuItem;
    B4: TMenuItem;
    C6: TMenuItem;
    cxImage1: TcxImage;
    e2: TMenuItem;
    B5: TMenuItem;
    procedure E1Click(Sender: TObject);
    procedure NavBarDepositsClick(Sender: TObject);
    function DoesChildFormExist(Manager: TdxTabbedMDIManager; ChildForm: TCustomForm):boolean;
    function DoesChildCaptionExist(Manager: TdxTabbedMDIManager;Header: TCaption): Boolean;
    procedure NavBarBranchesClick(Sender: TObject);
    procedure NavBarCategoriesClick(Sender: TObject);
    procedure NavBarRegionsClick(Sender: TObject);
    procedure NavBarCouncilsClick(Sender: TObject);
    procedure NavBarReportsClick(Sender: TObject);
    procedure NavBarSchemesClick(Sender: TObject);
    procedure NavBarCompaniesClick(Sender: TObject);
    procedure NavBarDashBoardClick(Sender: TObject);
    procedure NavBarUsersClick(Sender: TObject);
    procedure NavBarRolesClick(Sender: TObject);
    procedure s2Click(Sender: TObject);
    procedure S3Click(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure Timer1Timer(Sender: TObject);
    procedure C1Click(Sender: TObject);
    procedure ShowMenuOptions;
    procedure RecOptionStatus(Menuitem:tmenuitem);
    procedure R5Click(Sender: TObject);
    procedure B2Click(Sender: TObject);
    procedure C4Click(Sender: TObject);
    procedure R6Click(Sender: TObject);
    procedure B3Click(Sender: TObject);
    procedure C5Click(Sender: TObject);
    procedure S6Click(Sender: TObject);
    procedure R7Click(Sender: TObject);
    procedure B4Click(Sender: TObject);
    procedure C6Click(Sender: TObject);
    procedure D2Click(Sender: TObject);
    procedure dxTabbedMDIManager1PageAdded(Sender: TdxTabbedMDIManager;
      APage: TdxTabbedMDIPage);
    procedure FormPaint(Sender: TObject);
    procedure e2Click(Sender: TObject);
    procedure B5Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmMain: TFrmMain;

implementation

{$R *.dfm}

uses Udeposits, Ubranches, Ucategories, Ureports, Uschemes, UCompanies,
  Udashboard, UMasterUsuarios, UPermisosRol, USysOpciones, UconfigServer,
  Ulogin, Udm, Uchangepass, UparamRep01, uexport, Ubackup;
procedure TFrmMain.B2Click(Sender: TObject);
begin
Application.CreateForm(TFrmParam01, FrmParam01);
FrmParam01.op:=1;
FrmParam01.ophelp:=2;
FrmParam01.oprint:=2;
FrmParam01.ShowModal;
FrmParam01.Free;
end;

procedure TFrmMain.B3Click(Sender: TObject);
begin
Application.CreateForm(TFrmParam01, FrmParam01);
FrmParam01.op:=2;
FrmParam01.ophelp:=2;
FrmParam01.oprint:=5;
FrmParam01.ShowModal;
FrmParam01.Free;

end;

procedure TFrmMain.B4Click(Sender: TObject);
begin
Application.CreateForm(TFrmParam01, FrmParam01);
FrmParam01.op:=3;
FrmParam01.ophelp:=2;
FrmParam01.oprint:=9;
FrmParam01.ShowModal;
FrmParam01.Free;

end;

procedure TFrmMain.B5Click(Sender: TObject);
begin
 Application.CreateForm(TFrmbackup, Frmbackup);
 Frmbackup.ShowModal;
 Frmbackup.Free;
end;

procedure TFrmMain.C1Click(Sender: TObject);
begin
 Application.CreateForm(TFrmChangepass, FrmChangepass);
 FrmChangepass.ShowModal;
 if FrmChangepass.swchanged then
 begin
  FrmChangepass.Free;
  ShellExecute(Handle, nil, PChar(Application.ExeName), nil, nil, SW_SHOWNORMAL);
  Application.Terminate;
 end;

 FrmChangepass.Free;
end;

procedure TFrmMain.C4Click(Sender: TObject);
begin
Application.CreateForm(TFrmParam01, FrmParam01);
FrmParam01.op:=1;
FrmParam01.ophelp:=4;
FrmParam01.oprint:=3;//Company Daily
FrmParam01.ShowModal;
FrmParam01.Free;

end;

procedure TFrmMain.C5Click(Sender: TObject);
begin
Application.CreateForm(TFrmParam01, FrmParam01);
FrmParam01.op:=2;
FrmParam01.ophelp:=4;
FrmParam01.oprint:=6;
FrmParam01.ShowModal;
FrmParam01.Free;
end;

procedure TFrmMain.C6Click(Sender: TObject);
begin
Application.CreateForm(TFrmParam01, FrmParam01);
FrmParam01.op:=3;
FrmParam01.ophelp:=4;
FrmParam01.oprint:=10;
FrmParam01.ShowModal;
FrmParam01.Free;
end;

procedure TFrmMain.D2Click(Sender: TObject);
begin
Application.CreateForm(TFrmParam01, FrmParam01);
FrmParam01.op:=1;
FrmParam01.ophelp:=2;
FrmParam01.oprint:=11;
FrmParam01.ShowModal;
FrmParam01.Free;
end;

function TFrmMain.DoesChildCaptionExist(Manager: TdxTabbedMDIManager;Header: TCaption): Boolean;
var i:integer;
begin
  Result := False;
  for i:=0 to  Manager.TabProperties.PageCount-1 do
  begin
    if (Manager.TabProperties.Pages[i].MDIChild.Caption=header) then
    begin
      Manager.TabProperties.PageIndex:=i;
      Result := True;
      Break;
    end;
  end;
end;

function TFrmMain.DoesChildFormExist(Manager: TdxTabbedMDIManager; ChildForm: TCustomForm): Boolean;
var i:integer;
begin

  Result := False;
  for i:=0 to  Manager.TabProperties.PageCount-1 do
  begin
    if ( Manager.TabProperties.Pages[i].MDIChild = ChildForm) and
     (Manager.TabProperties.Pages[i].MDIChild.Caption=childForm.Caption) then
    begin
      Manager.TabProperties.PageIndex:=i;
      Result := True;
      Break;
    end;
  end;
end;
procedure TFrmMain.dxTabbedMDIManager1PageAdded(Sender: TdxTabbedMDIManager;
  APage: TdxTabbedMDIPage);
begin
cxImage1.Visible:=false;
end;

procedure TFrmMain.NavBarSchemesClick(Sender: TObject);
begin
if dm.usrrol<>'ADM' then
if not dm.VerifyOption('NavBarSchemes',dm.usrid,1) then exit;

if DoesChildFormExist(dxTabbedMDIManager1,FrmSchemes) then
  exit;
 Application.CreateForm(TFrmSchemes, FrmSchemes);
 //FrmDeposits.Parent:=self;
 FrmSchemes.Show;
end;

procedure TFrmMain.NavBarRolesClick(Sender: TObject);
begin
if dm.usrrol<>'ADM' then
if not dm.VerifyOption('NavBarRoles',dm.usrid,1) then exit;
if DoesChildFormExist(dxTabbedMDIManager1,FrmPermisosRol) then
  exit;
 Application.CreateForm(TFrmPermisosRol, FrmPermisosRol);
 FrmPermisosRol.Show;
end;

procedure TFrmMain.NavBarDashBoardClick(Sender: TObject);
begin
if dm.usrrol<>'ADM' then
if not dm.VerifyOption('NavBarDashBoard',dm.usrid,1) then exit;

if DoesChildFormExist(dxTabbedMDIManager1,Frmdashboard) then
  exit;
Application.CreateForm(TFrmdashboard, Frmdashboard);
Frmdashboard.Show;
end;

procedure TFrmMain.NavBarDepositsClick(Sender: TObject);
begin
if dm.usrrol<>'ADM' then
if not dm.VerifyOption('NavBarDeposits',dm.usrid,1) then exit;
if DoesChildFormExist(dxTabbedMDIManager1,FrmDeposits) then
  exit;
Application.CreateForm(TFrmDeposits, FrmDeposits);
 //FrmDeposits.Parent:=self;
 FrmDeposits.Show;

end;

procedure TFrmMain.NavBarReportsClick(Sender: TObject);
begin
if dm.usrrol<>'ADM' then
if not dm.VerifyOption('NavBarReports',dm.usrid,1) then exit;
 if DoesChildFormExist(dxTabbedMDIManager1,FrmReports) then
  exit;
 Application.CreateForm(TFrmReports, FrmReports);
 FrmReports.show;
end;

procedure TFrmMain.NavBarUsersClick(Sender: TObject);
begin
if dm.usrrol<>'ADM' then
if not dm.VerifyOption('NavBarUsers',dm.usrid,1) then exit;
if DoesChildFormExist(dxTabbedMDIManager1,FrmUsuarios) then
  exit;
Application.CreateForm(TFrmUsuarios, FrmUsuarios);
FrmUsuarios.Show;
end;

procedure TFrmMain.NavBarBranchesClick(Sender: TObject);
begin
if dm.usrrol<>'ADM' then
if not dm.VerifyOption('NavBarBranches',dm.usrid,1) then exit;
if DoesChildFormExist(dxTabbedMDIManager1,FrmBranches) then
  exit;
 Application.CreateForm(TFrmBranches, FrmBranches);
 //FrmDeposits.Parent:=self;
 FrmBranches.Show;

end;

procedure TFrmMain.NavBarCompaniesClick(Sender: TObject);
begin
if dm.usrrol<>'ADM' then
if not dm.VerifyOption('NavBarCompanies',dm.usrid,1) then exit;
if DoesChildFormExist(dxTabbedMDIManager1,FrmCompanies) then
  exit;
Application.CreateForm(TFrmCompanies, FrmCompanies);
 FrmCompanies.show;
end;

procedure TFrmMain.NavBarCategoriesClick(Sender: TObject);
var ChildForm: TFrmCategories;
begin
if dm.usrrol<>'ADM' then
if not dm.VerifyOption('NavBarCategories',dm.usrid,1) then exit;
    if DoesChildCaptionExist(dxTabbedMDIManager1,'Categories') then
  exit;
     ChildForm := TFrmCategories.Create(Self, 1,'Categories'); // Create with parameter


//   if DoesChildFormExist(dxTabbedMDIManager1,ChildForm) then
 // exit;
 //Application.CreateForm(TFrmCategories, FrmCategories);
 //FrmDeposits.Parent:=self;
 //FrmCategories.op:=1;
 //ChildForm.Show;

end;

procedure TFrmMain.NavBarRegionsClick(Sender: TObject);
var ChildForm: TFrmCategories;
begin
if dm.usrrol<>'ADM' then
if not dm.VerifyOption('NavBarRegions',dm.usrid,1) then exit;
     if DoesChildCaptionExist(dxTabbedMDIManager1,'Regions') then
     exit;
     ChildForm := TFrmCategories.Create(Self, 2,'Regions'); // Create with parameter


 //  if DoesChildFormExist(dxTabbedMDIManager1,ChildForm) then
 // exit;
 //Application.CreateForm(TFrmCategories, FrmCategories);
 //FrmDeposits.Parent:=self;
 //FrmCategories.op:=1;
 //ChildForm.Show;
end;

procedure TFrmMain.NavBarCouncilsClick(Sender: TObject);
var ChildForm: TFrmCategories;
begin
if dm.usrrol<>'ADM' then
if not dm.VerifyOption('NavBarCouncils',dm.usrid,1) then exit;
    if DoesChildCaptionExist(dxTabbedMDIManager1,'Councils') then
     exit;
     ChildForm := TFrmCategories.Create(Self, 3,'Councils'); // Create with parameter


 //  if DoesChildFormExist(dxTabbedMDIManager1,ChildForm) then
 // exit;
 //Application.CreateForm(TFrmCategories, FrmCategories);
 //FrmDeposits.Parent:=self;
 //FrmCategories.op:=1;
 //ChildForm.Show;

end;

procedure TFrmMain.E1Click(Sender: TObject);
begin
close;
end;

procedure TFrmMain.e2Click(Sender: TObject);
begin
Application.CreateForm(Tfrmexport, frmexport);
frmexport.ShowModal;
frmexport.Free;
end;

procedure TFrmMain.FormCreate(Sender: TObject);
begin
 Application.UpdateFormatSettings := false;
    FormatSettings.DecimalSeparator:= '.';
    FormatSettings.LongDateFormat:='MM/dd/yyyy HH:mm:ss';
    FormatSettings.ShortDateFormat:='MM/dd/yyyy';
    //FormatSettings.ThousandSeparator:=',';
    Application.UpdateFormatSettings := true;
end;
procedure TFrmMain.FormPaint(Sender: TObject);
begin
if dxTabbedMDIManager1.TabProperties.PageCount=0   then
  begin
    cximage1.Visible:=true;
  end;
end;

procedure TFrmMain.R5Click(Sender: TObject);
begin
Application.CreateForm(TFrmParam01, FrmParam01);
FrmParam01.op:=1;
FrmParam01.ophelp:=5;
FrmParam01.oprint:=1;//Region Daily
FrmParam01.ShowModal;
FrmParam01.Free;
end;

procedure TFrmMain.R6Click(Sender: TObject);
begin
Application.CreateForm(TFrmParam01, FrmParam01);
FrmParam01.op:=2;
FrmParam01.ophelp:=5;
FrmParam01.oprint:=4;
FrmParam01.ShowModal;
FrmParam01.Free;
end;

procedure TFrmMain.R7Click(Sender: TObject);
begin
Application.CreateForm(TFrmParam01, FrmParam01);
FrmParam01.op:=3;
FrmParam01.ophelp:=5;
FrmParam01.oprint:=8;
FrmParam01.ShowModal;
FrmParam01.Free;

end;

procedure TFrmMain.RecOptionStatus(Menuitem:tmenuitem);
var I:integer;

begin

      if dm.usrLogueado='ADM' then
          menuitem.Visible:=true
     else
       begin
          qry6.Filtered:=false;
          qry6.Filter:='OP_USER='+dm.usrid.ToString+' and OP_NOMBRE='''+menuitem.Name+'''';
          qry6.Filtered:=true;
         if not qry6.Eof then
            begin

              if qry6.FieldByName('OP_ACTIVA').AsString='1' then
               menuitem.Visible:=true
               else
               menuitem.Visible:=false;
            end;
       end;
       for I :=0 to Menuitem.Count-1 do
             RecOptionStatus(Menuitem.Items[i]);
end;

procedure TFrmMain.ShowMenuOptions;
var I,k:integer;
   qryaux:tfdquery;
   navbargroup:tdxnavbargroup;
begin
   if dm.usrrol='ADM' then exit;
   qryaux:=tfdquery.Create(self);
   qryaux.connection:=dm.cnnFB;


   qryaux.SQL.Clear;
   qryaux.SQL.Add('Select * from usrpermisos where OP_USER='+dm.usrid.ToString);
   qryaux.Active:=true;
   for i:=0 to  dxnavbar1.Groups.Count-1 do
   begin
     navbargroup:=dxnavbar1.Groups[i];
       for k:=0 to  navbargroup.LinkCount-1 do
       begin
           qryaux.Filtered:=false;
            qryaux.Filter:='OP_NOMBRE='''+navbargroup.Links[k].Item.Name+'''';
            qryaux.Filtered:=true;
            if not qryaux.Eof  then
             begin
              if  qryaux.FieldByName('OP_ACTIVA').AsString='1' then
                   navbargroup.Links[k].Item.Visible:=true
                   else
                    navbargroup.Links[k].Item.Visible:=false;
             end;
       end;
   end;
   (*for I :=0 to stoolbar1.ButtonCount-1 do
      begin
       if dm.usrrol='ADM' then
        stoolbar1.Buttons[i].Visible:=true
        else
          begin
            qryaux.Filtered:=false;
            qryaux.Filter:='OP_NOMBRE='''+stoolbar1.Buttons[i].Name+'''';
            qryaux.Filtered:=true;
            if not qryaux.Eof  then
             begin
              if  qryaux.FieldByName('OP_ACTIVA').AsString='1' then
                   stoolbar1.Buttons[i].Visible:=true
                   else
                    stoolbar1.Buttons[i].Visible:=false;
             end;
          end;
    end; *)

    qryaux.Filtered:=false;
    qryaux.First;
    qry6.Active:=false;
    qry6.SQL.Clear;
    qry6.SQL.Add('Select * from usrpermisos where OP_USER='+dm.usrid.ToString);
    qry6.Active:=true;

  for I := 0 to MainMenu1.Items.Count-1 do
   if(MainMenu1.Items[i].Caption<>'-') or (MainMenu1.Items[i].Caption<>'') then
        RecOptionStatus(MainMenu1.Items[i]);
 // btnsortdata.Visible:=false;
 (* btnclosecomp.Visible:=true;
  btnsortdata.Visible:=true;
  btncompdet.Visible:=true;
  btnstylemaster.Visible:=true;
  btncutsheetdoc.Visible:=true;
  btnfabricmaster.Visible:=true;
  btnsalestrack.Visible:=true;*)
end;

procedure TFrmMain.FormShow(Sender: TObject);
begin
// cxImage1.SendToBack;
 Application.CreateForm(TFrmlogin, Frmlogin);
  Frmlogin.ShowModal;
 if not  Frmlogin.swlogged then
   application.Terminate;

    ShowMenuOptions;


   if dm.usrLogueado<>'ADM' then
     begin
      s2.Visible:=false;
      e2.Visible:=false;
     // S3.Visible:=false;
    end;
    stbar.Panels[0].Text:='User :'+dm.usrlogueado;
end;

procedure TFrmMain.s2Click(Sender: TObject);
begin
  Application.CreateForm(TFrmSysOpciones, FrmSysOpciones);
  FrmSysOpciones.ShowModal;
  FrmSysOpciones.Free;
end;

procedure TFrmMain.S3Click(Sender: TObject);
begin
Application.CreateForm(TFrmconfigServer, FrmconfigServer);
 FrmconfigServer.ShowModal;
 FrmconfigServer.Free;
  ShellExecute(Handle, nil, PChar(Application.ExeName), nil, nil, SW_SHOWNORMAL);
  Application.Terminate;
end;

procedure TFrmMain.S6Click(Sender: TObject);
begin
Application.CreateForm(TFrmParam01, FrmParam01);
FrmParam01.op:=2;
FrmParam01.ophelp:=1;
FrmParam01.oprint:=7;
FrmParam01.ShowModal;
FrmParam01.Free;
end;

procedure TFrmMain.Timer1Timer(Sender: TObject);
begin
stbar.Panels[1].Text:= formatdatetime('dd-MMM-yyyy HH:mm:ss',now);

end;

end.
