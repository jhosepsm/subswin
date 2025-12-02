unit Ucategories;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxStyles, dxSkinsCore, dxSkinsDefaultPainters,
  cxCustomData, cxFilter, cxData, cxDataStorage, cxEdit, cxNavigator,
  dxDateRanges, Data.DB, cxDBData, cxButtonEdit, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  Vcl.StdCtrls, Vcl.Buttons, sBitBtn, FireDAC.Comp.DataSet, FireDAC.Comp.Client,
  cxGridLevel, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxClasses, cxGridCustomView, cxGrid;

type
  TFrmCategories = class(TForm)
    cxGrid1: TcxGrid;
    tblcategories: TcxGridDBTableView;
    tblcategoriesColumn1: TcxGridDBColumn;
    tblcategoriesColumn2: TcxGridDBColumn;
    tblcategoriesColumn7: TcxGridDBColumn;
    tblcategoriesColumn6: TcxGridDBColumn;
    cxGrid1Level1: TcxGridLevel;
    qry: TFDQuery;
    ds: TDataSource;
    btnNew: TsBitBtn;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure showdata;
    procedure FormShow(Sender: TObject);
    procedure btnNewClick(Sender: TObject);
    procedure tblcategoriesColumn7PropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    procedure tblcategoriesColumn6PropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);

  private
    { Private declarations }
  public
    { Public declarations }
    op:integer;//1 categories 2 regions 3 councils
    constructor Create(AOwner: TComponent; option: integer;header:Tcaption); reintroduce; // Custom constructor

  end;

var
  FrmCategories: TFrmCategories;

implementation

{$R *.dfm}

uses Ucategory, Uregion, Ucouncil, Udm;
procedure TFrmCategories.btnNewClick(Sender: TObject);
begin
case op of
 1: begin
     if dm.usrrol<>'ADM' then
     if not dm.VerifyOption('NavBarCategories',dm.usrid,2) then exit;

    Application.CreateForm(TFrmCategory, FrmCategory);
    FrmCategory.op:=1;
    FrmCategory.ShowModal;
    if FrmCategory.swsave then
    showdata;
   end;
  2: begin
     if dm.usrrol<>'ADM' then
     if not dm.VerifyOption('NavBarRegions',dm.usrid,2) then exit;

     Application.CreateForm(TFrmRegion, FrmRegion);
      FrmRegion.op:=1;
      FrmRegion.ShowModal;
      if FrmRegion.swsave then
      showdata;
    end;
   3: begin
      if dm.usrrol<>'ADM' then
     if not dm.VerifyOption('NavBarCouncils',dm.usrid,2) then exit;
     Application.CreateForm(TFrmCouncil, FrmCouncil);
      FrmCouncil.op:=1;
      FrmCouncil.ShowModal;
      if FrmCouncil.swsave then
      showdata;
   end;
end;
end;

constructor TFrmCategories.Create(AOwner: TComponent; option: integer;header:Tcaption);
begin
  inherited Create(AOwner);
  op := option; // Store the passed parameter
  caption:= header;
end;
procedure TFrmCategories.FormClose(Sender: TObject; var Action: TCloseAction);
begin
case op of
  1: tblcategories.StoreToIniFile(dm.pathapp + '/gridinits/grdcategories.ini', true, [gsoUseFilter, gsoUseSummary]);
  2: tblcategories.StoreToIniFile(dm.pathapp + '/gridinits/grdregions.ini', true, [gsoUseFilter, gsoUseSummary]);
  3: tblcategories.StoreToIniFile(dm.pathapp + '/gridinits/grdcouncils.ini', true, [gsoUseFilter, gsoUseSummary]);

end;
release;
end;
procedure TFrmCategories.FormShow(Sender: TObject);
begin
case op of
  1: tblcategories.RestorefromIniFile(dm.pathapp + '/gridinits/grdcategories.ini', true,false, [gsoUseFilter, gsoUseSummary]);
  2: tblcategories.RestorefromIniFile(dm.pathapp + '/gridinits/grdregions.ini', true,false, [gsoUseFilter, gsoUseSummary]);
  3: tblcategories.RestorefromIniFile(dm.pathapp + '/gridinits/grdcouncils.ini', true,false, [gsoUseFilter, gsoUseSummary]);

end;
showdata;
end;

procedure TFrmCategories.showdata;
var sql:string;
begin

 case op of
    1:begin
        sql:='select category code , cat_desc descrip from category';
        caption:='Categories';
    end;
    2:begin
        sql:='select RGcode code, RGDESC descrip from region';
        caption:='Regions';
    end;
    3:begin
       sql:='select code, council descrip from councils';
       caption:='Councils';
    end;
 end;
  qry.Active:=false;
  qry.SQL.Clear;
  qry.SQL.Add(sql);
  qry.Active:=true;
  tblcategories.ApplyBestFit;

end;

procedure TFrmCategories.tblcategoriesColumn6PropertiesButtonClick(
  Sender: TObject; AButtonIndex: Integer);
  var qryaux:tfdquery;
    code,desc:string;
begin
// if tblcategories.Controller.IsFilterRowFocused then
//    exit;
    code:= tblcategories.DataController.GetItemByFieldName('CODE').EditValue;
    desc:= tblcategories.DataController.GetItemByFieldName('descrip').EditValue;

 case op of
         1: begin
              if dm.usrrol<>'ADM' then
              if not dm.VerifyOption('NavBarCategories',dm.usrid,4) then exit;

            if messagedlg('Are you sure to delete the Category:'+desc,mtconfirmation, [mbyes,mbno],0)=mrno then
              exit;
               qryaux:=tfdquery.Create(self);
              qryaux.Connection:=dm.cnnFB;
              qryaux.SQL.Add('select * from company where category='''+code+'''');
              qryaux.Active:=true;
              if not qryaux.Eof then
              begin
               messagedlg('The Category: '+desc+#13+' can not be deleted, it has Companies associed!!',
               mtconfirmation, [mbok],0) ;
               exit;
              end;

              qryaux.SQL.Clear;
              qryaux.Active:=false;
              qryaux.SQL.Add('delete from category where category='''+code+'''');
              qryaux.ExecSQL;
              showdata;
            end;
         2: begin
             if dm.usrrol<>'ADM' then
             if not dm.VerifyOption('NavBarRegions',dm.usrid,4) then exit;

            if messagedlg('Are you sure to delete the Region:'+desc,mtconfirmation, [mbyes,mbno],0)=mrno then
              exit;
              qryaux:=tfdquery.Create(self);
              qryaux.Connection:=dm.cnnFB;
              qryaux.SQL.Add('select * from deposit where region='''+code+'''');
              qryaux.Active:=true;
              if not qryaux.Eof then
              begin
               messagedlg('The Region: '+desc+#13+' can not be deleted, it has deposits associed!!',
               mtconfirmation, [mbok],0) ;
               exit;
              end;

              qryaux.SQL.Clear;
              qryaux.Active:=false;
              qryaux.SQL.Add('delete from region where rgcode='''+code+'''');
              qryaux.ExecSQL;
              showdata;
            end;
         3: begin
             if dm.usrrol<>'ADM' then
             if not dm.VerifyOption('NavBarCouncils',dm.usrid,4) then exit;
            if messagedlg('Are you sure to delete the Council:'+desc,mtconfirmation, [mbyes,mbno],0)=mrno then
              exit;
                qryaux:=tfdquery.Create(self);
              qryaux.Connection:=dm.cnnFB;
              qryaux.SQL.Add('select * from deposit where council='''+code+'''');
              qryaux.Active:=true;
              if not qryaux.Eof then
              begin
               messagedlg('The Council: '+desc+#13+' can not be deleted, it has deposits associed!!',
               mtconfirmation, [mbok],0) ;
               exit;
              end;

              qryaux.SQL.Clear;
              qryaux.Active:=false;
              qryaux.SQL.Add('delete from councils where code='''+code+'''');
              qryaux.ExecSQL;
              showdata;
            end;

       end;

end;

procedure TFrmCategories.tblcategoriesColumn7PropertiesButtonClick(
  Sender: TObject; AButtonIndex: Integer);
  var code,desc:string;

begin
     code:= tblcategories.DataController.GetItemByFieldName('CODE').EditValue;
     desc:= tblcategories.DataController.GetItemByFieldName('descrip').EditValue;
          case op of
                1: begin
                     if dm.usrrol<>'ADM' then
                     if not dm.VerifyOption('NavBarCategories',dm.usrid,3) then exit;

                   Application.CreateForm(TFrmCategory, FrmCategory);
                   FrmCategory.op:=2;
                   FrmCategory.code:=code;
                   FrmCategory.txtcode.Text:=code;
                   FrmCategory.txtdescrip.Text:=tblcategories.DataController.GetItemByFieldName('descrip').EditValue;
                   FrmCategory.ShowModal;
                    if FrmCategory.swsave then
                    showdata;
                   end;
                2: begin
                     if dm.usrrol<>'ADM' then
                     if not dm.VerifyOption('NavBarRegions',dm.usrid,3) then exit;

                     Application.CreateForm(TFrmRegion, FrmRegion);
                      FrmRegion.op:=2;
                      FrmRegion.code:=code;
                      FrmRegion.txtcode.Text:=code;
                      FrmRegion.txtdescrip.Text:=tblcategories.DataController.GetItemByFieldName('descrip').EditValue;
                      FrmRegion.ShowModal;
                      if FrmRegion.swsave then
                        showdata;
                    end;
                3: begin
                     if dm.usrrol<>'ADM' then
                     if not dm.VerifyOption('NavBarCouncils',dm.usrid,3) then exit;

                      Application.CreateForm(TFrmCouncil, FrmCouncil);
                      FrmCouncil.op:=2;
                      FrmCouncil.code:=code;
                      FrmCouncil.txtcode.Text:=code;
                      FrmCouncil.txtdescrip.Text:=tblcategories.DataController.GetItemByFieldName('descrip').EditValue;
                      FrmCouncil.ShowModal;
                      if FrmCouncil.swsave then
                        showdata;

                   end;

          end;



end;

end.
