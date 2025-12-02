program Subscriptor;

uses
  Vcl.Forms,
  UMain in 'UMain.pas' {FrmMain},
  Udm in 'Udm.pas' {dm: TDataModule},
  Udeposits in 'Udeposits.pas' {FrmDeposits},
  Udeposit in 'Udeposit.pas' {Frmdeposit},
  Ubranches in 'Ubranches.pas' {FrmBranches},
  Ucategories in 'Ucategories.pas' {FrmCategories},
  Ureports in 'Ureports.pas' {FrmReports},
  Ubranch in 'Ubranch.pas' {FrmBranch},
  Ucategory in 'Ucategory.pas' {FrmCategory},
  Uregion in 'Uregion.pas' {FrmRegion},
  Ucouncil in 'Ucouncil.pas' {FrmCouncil},
  Uschemes in 'Uschemes.pas' {FrmSchemes},
  Uscheme in 'Uscheme.pas' {Frmscheme},
  UCompanies in 'UCompanies.pas' {FrmCompanies},
  UCompany in 'UCompany.pas' {Frmcompany},
  Uhelp in 'Uhelp.pas' {Frmhelp},
  Udashboard in 'Udashboard.pas' {Frmdashboard},
  UMasterUsuarios in 'UMasterUsuarios.pas' {FrmUsuarios},
  Usuario in 'Usuario.pas' {FrmUsuario},
  Ucrypt in 'Ucrypt.pas',
  UPermisosRol in 'UPermisosRol.pas' {FrmPermisosRol},
  USysOpciones in 'USysOpciones.pas' {FrmSysOpciones},
  UOpcionSys in 'UOpcionSys.pas' {FrmOpcionSys},
  UconfigServer in 'UconfigServer.pas' {FrmconfigServer},
  Ulogin in 'Ulogin.pas' {Frmlogin},
  Uchangepass in 'Uchangepass.pas' {FrmChangepass},
  UparamRep01 in 'UparamRep01.pas' {FrmParam01},
  Vcl.Themes,
  Vcl.Styles,
  uexport in 'uexport.pas' {frmexport},
  Ubackup in 'Ubackup.pas' {Frmbackup};

{$R *.res}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.CreateForm(Tdm, dm);
  Application.CreateForm(TFrmMain, FrmMain);
 // Application.CreateForm(TFrmbackup, Frmbackup);
  //Application.CreateForm(Tfrmexport, frmexport);
  //Application.CreateForm(TFrmParam01, FrmParam01);
  // Application.CreateForm(TFrmChangepass, FrmChangepass);
  // Application.CreateForm(TFrmlogin, Frmlogin);
  // Application.CreateForm(TFrmconfigServer, FrmconfigServer);
  //  Application.CreateForm(TFrmSysOpciones, FrmSysOpciones);
 // Application.CreateForm(TFrmOpcionSys, FrmOpcionSys);
  // Application.CreateForm(TFrmPermisosRol, FrmPermisosRol);
  // Application.CreateForm(TFrmUsuarios, FrmUsuarios);
 // Application.CreateForm(TFrmUsuario, FrmUsuario);
  //Application.CreateForm(TFrmdashboard, Frmdashboard);
  //Application.CreateForm(TFrmhelp, Frmhelp);
  // Application.CreateForm(TFrmCompany, FrmCompany);
  //Application.CreateForm(TFrmCompanies, FrmCompanies);
  // Application.CreateForm(TFrmscheme, Frmscheme);
  // Application.CreateForm(TFrmSchemes, FrmSchemes);
  //Application.CreateForm(TFrmCouncil, FrmCouncil);
  // Application.CreateForm(TFrmRegion, FrmRegion);
  // Application.CreateForm(TFrmCategory, FrmCategory);
  //Application.CreateForm(TFrmBranch, FrmBranch);
  // Application.CreateForm(TFrmReports, FrmReports);
  //Application.CreateForm(TFrmCategories, FrmCategories);
  // Application.CreateForm(TFrmBranches, FrmBranches);
  //Application.CreateForm(TFrmdeposit, Frmdeposit);
  // Application.CreateForm(TFrmDeposits, FrmDeposits);
  Application.Run;
end.
