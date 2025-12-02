unit Udeposits;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxStyles, dxSkinsCore, dxSkinsDefaultPainters,
  cxCustomData, cxFilter, cxData, cxDataStorage, cxEdit, cxNavigator,
  dxDateRanges, Data.DB, cxDBData, cxContainer, Vcl.Menus, Vcl.StdCtrls,
  cxButtons, cxTextEdit, cxMaskEdit, cxDropDownEdit, cxGridLevel, cxClasses,
  cxGridCustomView, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxGrid, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client,
  Vcl.Grids, Vcl.DBGrids,dateutils,cxCalc, cxCalendar, Vcl.Buttons, sBitBtn,
  cxButtonEdit,cxEditRepositoryItems;

type
  TFrmDeposits = class(TForm)
    cmbyear: TcxComboBox;
    cmbmonth: TcxComboBox;
    Label1: TLabel;
    Label2: TLabel;
    qry: TFDQuery;
    ds: TDataSource;
    tbldeposits: TcxGridDBTableView;
    cxGrid1Level1: TcxGridLevel;
    cxGrid1: TcxGrid;
    tbldepositsColumn1: TcxGridDBColumn;
    tbldepositsColumn2: TcxGridDBColumn;
    tbldepositsColumn3: TcxGridDBColumn;
    tbldepositsColumn4: TcxGridDBColumn;
    tbldepositsColumn5: TcxGridDBColumn;
    tbldepositsColumn6: TcxGridDBColumn;
    tbldepositsColumn7: TcxGridDBColumn;
    btnNew: TsBitBtn;
    tbldepositsColumn8: TcxGridDBColumn;
    tbldepositsColumn9: TcxGridDBColumn;
    tbldepositsColumn10: TcxGridDBColumn;
    tbldepositsColumn11: TcxGridDBColumn;
    tbldepositsColumn12: TcxGridDBColumn;
    cxEditRepository1: TcxEditRepository;
    cxEditRepository1ButtonItem1: TcxEditRepositoryButtonItem;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure showdata;
    procedure cmbyearPropertiesChange(Sender: TObject);
    procedure cmbmonthPropertiesChange(Sender: TObject);
    procedure btnNewClick(Sender: TObject);
    procedure tbldepositsCellClick(Sender: TcxCustomGridTableView;
      ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
      AShift: TShiftState; var AHandled: Boolean);
    procedure cxGrid1Exit(Sender: TObject);
    procedure tbldepositsColumn7PropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    procedure cxEditRepository1ButtonItem1PropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    procedure tbldepositsColumn6PropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);

  private
    { Private declarations }
    swloading:boolean;
    focusrow:integer;
    swchanged:boolean;
  public
    { Public declarations }
  end;

var
  FrmDeposits: TFrmDeposits;

implementation

{$R *.dfm}

uses Udm, Udeposit;

procedure TFrmDeposits.btnNewClick(Sender: TObject);
begin
if dm.usrrol<>'ADM' then
if not dm.VerifyOption('NavBarDeposits',dm.usrid,2) then exit;

 Application.CreateForm(TFrmdeposit, Frmdeposit);
 Frmdeposit.op:=1;
 Frmdeposit.ShowModal;
 if frmdeposit.swsave then showdata;
 Frmdeposit.Free;

end;

procedure TFrmDeposits.cmbmonthPropertiesChange(Sender: TObject);
begin
showdata;
end;

procedure TFrmDeposits.cmbyearPropertiesChange(Sender: TObject);
begin
showdata;
end;

procedure TFrmDeposits.cxEditRepository1ButtonItem1PropertiesButtonClick(
  Sender: TObject; AButtonIndex: Integer);
 var id:integer;
begin
   focusrow:=tbldeposits.DataController.FocusedRecordIndex;
   id:=tbldeposits.GetColumnByFieldName('ID').EditValue;
//    Column := ACellViewInfo.Item as TcxGridColumn;
//    if(column.Caption='Edit') then
//     begin
       if dm.usrrol<>'ADM' then
        if not dm.VerifyOption('NavBarDeposits',dm.usrid,3) then exit;

       Application.CreateForm(TFrmdeposit, Frmdeposit);
       Frmdeposit.id:=id;
       Frmdeposit.op:=2;
       Frmdeposit.ShowModal;
       if frmdeposit.swsave then
        begin
         showdata;
       end;
       Frmdeposit.Free;
     //  exit;
    // end;
end;

procedure TFrmDeposits.cxGrid1Exit(Sender: TObject);
begin
if swchanged then
   begin
   showdata;
   swchanged:=false;
   end;
end;

procedure TFrmDeposits.FormClose(Sender: TObject; var Action: TCloseAction);
begin
tbldeposits.StoreToIniFile(dm.pathapp + '/gridinits/grddeposits.ini', true, [gsoUseFilter, gsoUseSummary]);
release;
end;
procedure TFrmDeposits.showdata;
var i:integer;
EditRepository1: TcxEditRepository;
LButtonProperties,LButtonProperties01: TcxButtonEditProperties;
 btnEditColumn,btnDelColumn: TcxGridDBColumn;
begin
  if (cmbyear.Text='') or (cmbmonth.Text='') then
  begin
  //tbldeposits.ClearItems;
  exit;
  end;
  if swloading then exit;


  qry.Active:=false;
  qry.ParamByName('MTH').AsInteger:=cmbmonth.ItemIndex+1;
  qry.ParamByName('YEAR').AsInteger:= strtoint(cmbYEAR.Text);
  qry.Active:=true;
  //exit;
 (* tbldeposits.ClearItems;
  tbldeposits.DataController.CreateAllItems(True);
   for I := 0 to tbldeposits.ColumnCount - 1 do
  begin
    tbldeposits.Columns[I].Visible := false;
  end;
  with  tbldeposits.DataController do
  begin
  GetItemByFieldName('id').Caption:='CODE';
  GetItemByFieldName('id').Visible:=true;
  GetItemByFieldName('MONTH').Visible:=true;
  GetItemByFieldName('YEAR').Visible:=true;
  GetItemByFieldName('COMPANY').Visible:=true;

  GetItemByFieldName('AMOUNT').propertiesClass:=TcxCalcEditProperties;
  TcxCalcEditProperties(GetItemByFieldName('AMOUNT').Properties).DisplayFormat:='#,#0.00';
  GetItemByFieldName('AMOUNT').Visible:=true;
  tbldeposits.GetColumnByFieldName('AMOUNT').SUMMARY.FooterFormat:='#0,00';
  tbldeposits.GetColumnByFieldName('AMOUNT').SUMMARY.FooterKind:=skSum;

  GetItemByFieldName('CO_BURS').propertiesClass:=TcxCalcEditProperties;
  TcxCalcEditProperties(GetItemByFieldName('CO_BURS').Properties).DisplayFormat:='#,#0.00';
  GetItemByFieldName('CO_BURS').Visible:=true;
  tbldeposits.GetColumnByFieldName('CO_BURS').SUMMARY.FooterFormat:='#0,00';
  tbldeposits.GetColumnByFieldName('CO_BURS').SUMMARY.FooterKind:=skSum;


  GetItemByFieldName('AGENCY').propertiesClass:=TcxCalcEditProperties;
  TcxCalcEditProperties(GetItemByFieldName('AGENCY').Properties).DisplayFormat:='#,#0.00';
  GetItemByFieldName('AGENCY').Visible:=true;
  tbldeposits.GetColumnByFieldName('AGENCY').SUMMARY.FooterFormat:='#0,00';
  tbldeposits.GetColumnByFieldName('AGENCY').SUMMARY.FooterKind:=skSum;


  GetItemByFieldName('RANDFUND').propertiesClass:=TcxCalcEditProperties;
  TcxCalcEditProperties(GetItemByFieldName('RANDFUND').Properties).DisplayFormat:='#,#0.00';
  GetItemByFieldName('RANDFUND').Visible:=true;
  tbldeposits.GetColumnByFieldName('RANDFUND').SUMMARY.FooterFormat:='#0,00';
  tbldeposits.GetColumnByFieldName('RANDFUND').SUMMARY.FooterKind:=skSum;



  GetItemByFieldName('DEPDATE').Caption:='DATE';
  GetItemByFieldName('DEPDATE').propertiesClass:=TcxDateEditProperties;
  TcxCalcEditProperties(GetItemByFieldName('DEPDATE').Properties).DisplayFormat:='dd-MMM-yyyy';
  GetItemByFieldName('DEPDATE').Visible:=true;
  tbldeposits.GetColumnByFieldName('DEPDATE').SUMMARY.FooterFormat:='#0';
  tbldeposits.GetColumnByFieldName('DEPDATE').SUMMARY.FooterKind:=skCount;

  end;

   btnEditColumn :=tbldeposits.CreateColumn;
   btnEditColumn.Caption := 'Edit';
   btnEditColumn.Width := 40;
   btnEditColumn.HeaderAlignmentHorz:= taCenter;
   btnEditColumn.Options.Editing:=false;
   btnEditColumn.Options.FilteringPopupIncrementalFiltering:=false;
   btnEditColumn.visible:=true;


  // btnEditColumn.Options.FilteringMRUItemsList :=false;
   btnEditColumn.PropertiesClass := TcxButtonEditProperties;
   LButtonProperties := TcxButtonEditProperties(btnEditColumn.Properties);
   LButtonProperties.Buttons.Add.Caption := '';
   LButtonProperties.Buttons[0].Kind:=bkGlyph;
   LButtonProperties.Buttons[0].Glyph.LoadFromFile(dm.pathapp+'\images\edit16.fw.png');


    btnDelColumn :=tbldeposits.CreateColumn;
   btnDelColumn.Caption := 'Del';
   btnDelColumn.Width := 40;
   btnDelColumn.HeaderAlignmentHorz:= taCenter;
   btnDelColumn.Options.Editing:=false;
   btnDelColumn.visible:=true;
   btnDelColumn.PropertiesClass := TcxButtonEditProperties;
   LButtonProperties01 := TcxButtonEditProperties(btnDelColumn.Properties);
   LButtonProperties01.Buttons.Add.Caption := '';
   LButtonProperties01.Buttons[0].Kind:=bkGlyph;
   LButtonProperties01.Buttons[0].Glyph.LoadFromFile(dm.pathapp+'\images\del16.fw.png');*)


  (*   with tbldeposits.CreateColumn do
             begin
                width:=40;
                Caption:='Edit';
                HeaderAlignmentHorz:= taCenter;
               // DataBinding.FieldName:='T_DESC';
               // SUMMARY.FooterFormat:='#,#0';
               // SUMMARY.FooterKind:=skCount;
               // FooterAlignmentHorz:=taCenter;
                Options.Editing:=false;
                visible:=true;
                PropertiesClass := TcxButtonEditProperties;
                LButtonProperties := TcxButtonEditProperties(Properties);
                LButtonProperties.Buttons.Add.Caption := '';
                LButtonProperties.Buttons[0].Kind:=bkGlyph;
                LButtonProperties.Buttons[0].Glyph.LoadFromFile(dm.pathapp+'\images\edit16.fw.png');
               // LButtonProperties.Buttons := isebAlways;
              //  PropertiesClassName := 'TcxEditRepositoryButtonItem';
              //  propertiesClass:=TcxEditButton;
              //  TcxEditButton(Properties).Kind:=bkGlyph;
              //  TcxEditButton(Properties).Glyph.LoadFromFile(dm.pathapp+'\images\edit16.fw.png');
         end;
     with tbldeposits.CreateColumn do
             begin
                width:=40;
                Caption:='Del';
                HeaderAlignmentHorz:= taCenter;
               // DataBinding.FieldName:='T_DESC';
               // SUMMARY.FooterFormat:='#,#0';
               // SUMMARY.FooterKind:=skCount;
               // FooterAlignmentHorz:=taCenter;
                Options.Editing:=false;
                visible:=true;
                LButtonProperties01 := TcxButtonEditProperties(Properties);
                LButtonProperties01.Buttons.Add;
                LButtonProperties01.Buttons[0].Kind:=bkGlyph;
                LButtonProperties01.Buttons[0].Glyph.LoadFromFile(dm.pathapp+'\images\del16.fw.png');


           //     propertiesClass:=TcxEditButton as TcxEditRepositoryButtonItem;
               // TcxEditButton(Properties).Kind:=bkGlyph;
                //TcxEditButton(Properties).Glyph.LoadFromFile(dm.pathapp+'\images\del16.fw.png');
           end;    *)
   if focusrow>=0 then
     tbldeposits.DataController.FocusedRecordIndex:=focusrow;
  tbldeposits.ApplyBestFit;

end;
procedure TFrmDeposits.tbldepositsCellClick(Sender: TcxCustomGridTableView;
  ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
  AShift: TShiftState; var AHandled: Boolean);
var Column: TcxGridColumn;
id:integer;
qryaux:tfdquery;
begin
 if tbldeposits.Controller.IsFilterRowFocused then
 exit;
 if ACellViewInfo <> nil then
  begin
    // Get the column associated with the clicked cell
    try

      focusrow:=tbldeposits.DataController.FocusedRecordIndex;
   id:=tbldeposits.GetColumnByFieldName('ID').EditValue;
    Column := ACellViewInfo.Item as TcxGridColumn;
//    if(column.Caption='Edit') then
//     begin
//       if dm.usrrol<>'ADM' then
//        if not dm.VerifyOption('NavBarDeposits',dm.usrid,3) then exit;
//
//       Application.CreateForm(TFrmdeposit, Frmdeposit);
//       Frmdeposit.id:=id;
//       Frmdeposit.op:=2;
//       Frmdeposit.ShowModal;
//       if frmdeposit.swsave then
//        begin
//       swchanged:=true; //showdata;
//        btnnew.SetFocus;
//       end;
//       Frmdeposit.Free;
//       exit;
//     end;
    // Get the header caption of the column
   // HeaderValue := Column.Caption;

    // Now you have the header value, you can use it as needed
//    if(column.Caption='Del') then
//     begin
//        if dm.usrrol<>'ADM' then
//        if not dm.VerifyOption('NavBarDeposits',dm.usrid,4) then exit;
//
//        if messagedlg('Are you sure to delete the Deposit :'+id.ToString,mtconfirmation, [mbyes,mbno],0)=mrno then
//              exit;
//        qryaux:=tfdquery.Create(self);
//        qryaux.Connection:=dm.cnnFB;
//        qryaux.SQL.Add('delete from deposit where id='+id.ToString);
//        qryaux.ExecSQL;
//       // showdata;
//        swchanged:=true; //showdata;
//        btnnew.SetFocus;
//
//     end;
    except

    end;
  end;


end;

procedure TFrmDeposits.tbldepositsColumn6PropertiesButtonClick(Sender: TObject;
  AButtonIndex: Integer);
   var id:integer;
   qryaux:tfdquery;
begin
   focusrow:=tbldeposits.DataController.FocusedRecordIndex;
   id:=tbldeposits.GetColumnByFieldName('ID').EditValue;
        if dm.usrrol<>'ADM' then
        if not dm.VerifyOption('NavBarDeposits',dm.usrid,4) then exit;

        if messagedlg('Are you sure to delete the Deposit :'+id.ToString,mtconfirmation, [mbyes,mbno],0)=mrno then
              exit;
        qryaux:=tfdquery.Create(self);
        qryaux.Connection:=dm.cnnFB;
        qryaux.SQL.Add('delete from deposit where id='+id.ToString);
        qryaux.ExecSQL;
        showdata;
      //  swchanged:=true; //showdata;
      //  btnnew.SetFocus;


end;

procedure TFrmDeposits.tbldepositsColumn7PropertiesButtonClick(Sender: TObject;
  AButtonIndex: Integer);
  var id:integer;
begin
   focusrow:=tbldeposits.DataController.FocusedRecordIndex;
   id:=tbldeposits.GetColumnByFieldName('ID').EditValue;
//    Column := ACellViewInfo.Item as TcxGridColumn;
//    if(column.Caption='Edit') then
//     begin
       if dm.usrrol<>'ADM' then
        if not dm.VerifyOption('NavBarDeposits',dm.usrid,3) then exit;

       Application.CreateForm(TFrmdeposit, Frmdeposit);
       Frmdeposit.id:=id;
       Frmdeposit.op:=2;
       Frmdeposit.ShowModal;
       if frmdeposit.swsave then
        begin
         showdata;
       end;
       Frmdeposit.Free;
     //  exit;
    // end;
end;

procedure TFrmDeposits.FormShow(Sender: TObject);
var qryaux:Tfdquery;
begin
  swloading:=true;
  swchanged:=false;
  qryaux:=Tfdquery.Create(self);
  qryaux.Connection:=dm.cnnFB;
  qryaux.SQL.Clear;
  qryaux.SQL.Add('SELECT DISTINCT extract(YEAR from  d.DEPDATE) yeard  FROM deposit d '+
                 ' where d.DEPDATE is not null and extract(YEAR from d.DEPDATE)>=2000 '+
                 ' ORDER BY extract(YEAR from d.DEPDATE) asc');
  qryaux.Active:=true;
  while not qryaux.Eof do
  begin
     cmbyear.Properties.Items.Add(qryaux.FieldByName('yeard').AsString);
     qryaux.Next;
  end;
  cmbyear.Text:= yearof(now).ToString;
  cmbmonth.ItemIndex:= monthof(now)-1;
  swloading:=false;
  tbldeposits.RestorefromIniFile(dm.pathapp + '/gridinits/grddeposits.ini', true,false,[gsoUseFilter, gsoUseSummary]);
 showdata;
end;

end.
