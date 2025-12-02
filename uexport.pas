unit uexport;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Data.DB, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, Vcl.Grids, Vcl.DBGrids,
  Vcl.StdCtrls, Data.Win.ADODB, FireDAC.Comp.BatchMove,
  FireDAC.Comp.BatchMove.Text, FireDAC.Comp.BatchMove.DataSet;

type
  Tfrmexport = class(TForm)
    DBGrid1: TDBGrid;
    DBGrid2: TDBGrid;
    tblsql: TFDTable;
    tblfb: TFDTable;
    ds1: TDataSource;
    ds2: TDataSource;
    btnimport: TButton;
    ADOConnection1: TADOConnection;
    ADOTable1: TADOTable;
    qryado: TADOQuery;
    cmbyear: TComboBox;
    Label1: TLabel;
    tblmem: TFDMemTable;
    FDBatchMove1: TFDBatchMove;
    FDBatchMoveDataSetReader1: TFDBatchMoveDataSetReader;
    FDBatchMoveDataSetWriter1: TFDBatchMoveDataSetWriter;
    qryfb: TFDQuery;
    procedure FormShow(Sender: TObject);
    procedure btnimportClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmexport: Tfrmexport;

implementation

{$R *.dfm}
  uses udm;
procedure Tfrmexport.btnimportClick(Sender: TObject);
var
  i: Integer;
  FieldFrom, FieldTo: TField;
begin
  if cmbyear.Text='' then
    begin
    cmbyear.SetFocus;
    messagedlg('Select the year!!!',mtwarning,[mbok],0);
    exit;
    end;
  if messagedlg('Are you sure to import?',mtconfirmation,[mbyes,mbno],0)=mrno then
   exit;

   DBGrid1.DataSource:=nil;
   qryado.Active:=false;
   qryado.SQL.Clear;
//   qryado.SQL.Add('select d.*, d.MONTH MONTHD,d.YEAR YEARD, d.page PAGED '+
//                  ' from deposit d  where YEAR(depdate)=:year');
   qryado.SQL.Add('select	ID,COMPANY,BRANCH,REGION,COUNCIL,MONTH MONTHD,'+
	                ' YEAR YEARD,page PAGED,AMOUNT,COLLECT,DEPSUBS,RANDFUND,'+
	                ' DEPSELF35,DEPSELF65,DEPMHT30,DEPMHT45,DEPFUND62,DEPWELFARE,'+
	                'DEPCHEST,DEPCRECHE,DEPLOANS,DEPSUNDRY,FLAG,CO_BURS,EMP_BURS,'+
	                'AGENCY,KEILEVYS,COSCHEME,TEXTILE,AIDS,KEILEVY,MEMBERS,DEPDATE'+
                  ' from deposit d  where YEAR(depdate)=:year ') ;
   qryado.Parameters.ParamByName('year').DataType:=tfieldtype.ftString;
   qryado.Parameters.ParamByName('year').Value:=cmbyear.Text;
   qryado.Active:=true;
   qryado.First;
   DBGrid1.DataSource:=ds1;

   qryfb.SQL.Add('insert into deposit (ID,COMPANY,BRANCH,REGION,COUNCIL,MONTHD,'+
	                ' YEARD,PAGED,AMOUNT,COLLECT,DEPSUBS,RANDFUND,'+
	                ' DEPSELF35,DEPSELF65,DEPMHT30,DEPMHT45,DEPFUND62,DEPWELFARE,'+
	                'DEPCHEST,DEPCRECHE,DEPLOANS,DEPSUNDRY,FLAG,CO_BURS,EMP_BURS,'+
	                'AGENCY,KEILEVYS,COSCHEME,TEXTILE,AIDS,KEILEVY,MEMBERS,DEPDATE)'+
                  ' values(:ID,:COMPANY,:BRANCH,:REGION,:COUNCIL,:MONTHD,'+
	                ' :YEARD,:PAGED,:AMOUNT,:COLLECT,:DEPSUBS,:RANDFUND,'+
	                ' :DEPSELF35,:DEPSELF65,:DEPMHT30,:DEPMHT45,:DEPFUND62,:DEPWELFARE,'+
	                ':DEPCHEST,:DEPCRECHE,:DEPLOANS,:DEPSUNDRY,:FLAG,:CO_BURS,:EMP_BURS,'+
	                ':AGENCY,:KEILEVYS,:COSCHEME,:TEXTILE,:AIDS,:KEILEVY,:MEMBERS,:DEPDATE )');
   qryfb.ParamByName('ID').DataType:=tfieldtype.ftInteger;
   qryfb.ParamByName('COMPANY').DataType:=tfieldtype.ftString;
   qryfb.ParamByName('BRANCH').DataType:=tfieldtype.ftString;
   qryfb.ParamByName('REGION').DataType:=tfieldtype.ftString;
   qryfb.ParamByName('COUNCIL').DataType:=tfieldtype.ftString;
   qryfb.ParamByName('MONTHD').DataType:=tfieldtype.ftInteger;
   qryfb.ParamByName('YEARD').DataType:=tfieldtype.ftinteger;
   qryfb.ParamByName('PAGED').DataType:=tfieldtype.ftInteger;
   qryfb.ParamByName('AMOUNT').DataType:=tfieldtype.ftFloat;
   qryfb.ParamByName('COLLECT').DataType:=tfieldtype.ftFloat;
   qryfb.ParamByName('DEPSUBS').DataType:=tfieldtype.ftFloat;
   qryfb.ParamByName('RANDFUND').DataType:=tfieldtype.ftFloat;
   qryfb.ParamByName('DEPSELF35').DataType:=tfieldtype.ftFloat;
   qryfb.ParamByName('DEPSELF65').DataType:=tfieldtype.ftFloat;
   qryfb.ParamByName('DEPMHT30').DataType:=tfieldtype.ftFloat;
   qryfb.ParamByName('DEPMHT45').DataType:=tfieldtype.ftFloat;
   qryfb.ParamByName('DEPFUND62').DataType:=tfieldtype.ftFloat;
   qryfb.ParamByName('DEPWELFARE').DataType:=tfieldtype.ftFloat;
   qryfb.ParamByName('DEPCHEST').DataType:=tfieldtype.ftFloat;
   qryfb.ParamByName('DEPCRECHE').DataType:=tfieldtype.ftFloat;
   qryfb.ParamByName('DEPLOANS').DataType:=tfieldtype.ftFloat;
   qryfb.ParamByName('DEPSUNDRY').DataType:=tfieldtype.ftFloat;
   qryfb.ParamByName('FLAG').DataType:=tfieldtype.ftSmallint;
   qryfb.ParamByName('CO_BURS').DataType:=tfieldtype.ftFloat;
   qryfb.ParamByName('EMP_BURS').DataType:=tfieldtype.ftFloat;
   qryfb.ParamByName('AGENCY').DataType:=tfieldtype.ftFloat;
   qryfb.ParamByName('KEILEVYS').DataType:=tfieldtype.ftFloat;
   qryfb.ParamByName('COSCHEME').DataType:=tfieldtype.ftString;
   qryfb.ParamByName('TEXTILE').DataType:=tfieldtype.ftFloat;
   qryfb.ParamByName('AIDS').DataType:=tfieldtype.ftFloat;
   qryfb.ParamByName('KEILEVY').DataType:=tfieldtype.ftString;
   qryfb.ParamByName('MEMBERS').DataType:=tfieldtype.ftInteger;
   qryfb.ParamByName('DEPDATE').DataType:=tfieldtype.ftDateTime;
    while not qryado.Eof do
    begin
     qryfb.ParamByName('ID').asinteger:=qryado.FieldByName('ID').AsInteger;
     qryfb.ParamByName('COMPANY').AsString:=qryado.FieldByName('COMPANY').AsString;
     qryfb.ParamByName('BRANCH').AsString:=qryado.FieldByName('BRANCH').AsString;
     qryfb.ParamByName('REGION').AsString:=qryado.FieldByName('REGION').AsString;
     qryfb.ParamByName('COUNCIL').AsString:=qryado.FieldByName('COUNCIL').AsString;
     qryfb.ParamByName('MONTHD').AsInteger:=qryado.FieldByName('MONTHD').AsInteger;
     qryfb.ParamByName('YEARD').AsInteger:=qryado.FieldByName('YEARD').AsInteger;
     qryfb.ParamByName('PAGED').asinteger:=qryado.FieldByName('PAGED').AsInteger;
     qryfb.ParamByName('AMOUNT').AsFloat:=qryado.FieldByName('AMOUNT').AsFloat;
     qryfb.ParamByName('COLLECT').AsFloat:=qryado.FieldByName('COLLECT').AsFloat;
     qryfb.ParamByName('DEPSUBS').AsFloat:=qryado.FieldByName('DEPSUBS').AsFloat;
     qryfb.ParamByName('RANDFUND').AsFloat:=qryado.FieldByName('RANDFUND').AsFloat;
     qryfb.ParamByName('DEPSELF35').AsFloat:=qryado.FieldByName('DEPSELF35').AsFloat;
     qryfb.ParamByName('DEPSELF65').AsFloat:=qryado.FieldByName('DEPSELF65').AsFloat;
     qryfb.ParamByName('DEPMHT30').AsFloat:=qryado.FieldByName('DEPMHT30').AsFloat;
     qryfb.ParamByName('DEPMHT45').AsFloat:=qryado.FieldByName('DEPMHT45').AsFloat;
     qryfb.ParamByName('DEPFUND62').AsFloat:=qryado.FieldByName('DEPFUND62').AsFloat;
     qryfb.ParamByName('DEPWELFARE').AsFloat:=qryado.FieldByName('DEPWELFARE').AsFloat;
     qryfb.ParamByName('DEPCHEST').AsFloat:=qryado.FieldByName('DEPCHEST').AsFloat;
     qryfb.ParamByName('DEPCRECHE').AsFloat:=qryado.FieldByName('DEPCRECHE').AsFloat;
     qryfb.ParamByName('DEPLOANS').AsFloat:=qryado.FieldByName('DEPLOANS').AsFloat;
     qryfb.ParamByName('DEPSUNDRY').AsFloat:=qryado.FieldByName('DEPSUNDRY').AsFloat;
     qryfb.ParamByName('FLAG').AsInteger:=qryado.FieldByName('FLAG').AsInteger;
     qryfb.ParamByName('CO_BURS').AsFloat:=qryado.FieldByName('CO_BURS').AsFloat;
     qryfb.ParamByName('EMP_BURS').AsFloat:=qryado.FieldByName('EMP_BURS').AsFloat;
     qryfb.ParamByName('AGENCY').AsFloat:=qryado.FieldByName('AGENCY').AsFloat;
     qryfb.ParamByName('KEILEVYS').AsFloat:=qryado.FieldByName('KEILEVYS').AsFloat;
     qryfb.ParamByName('COSCHEME').AsString:=qryado.FieldByName('COSCHEME').AsString;
     qryfb.ParamByName('TEXTILE').AsFloat:=qryado.FieldByName('TEXTILE').AsFloat;
     qryfb.ParamByName('AIDS').AsFloat:=qryado.FieldByName('AIDS').AsFloat;
     qryfb.ParamByName('KEILEVY').AsString:=qryado.FieldByName('KEILEVY').AsString;
     qryfb.ParamByName('MEMBERS').AsInteger:=qryado.FieldByName('MEMBERS').AsInteger;
     qryfb.ParamByName('DEPDATE').AsDateTime:=qryado.FieldByName('DEPDATE').AsDateTime;
     qryfb.ExecSQL;
     qryado.Next;
    end;









//     tblmem.Active:=false;
//     tblmem.UpdateOptions.LockMode := lmNone;
//     tblmem.CopyDataSet(qryado, [coStructure, coRestart, coAppend]);
//     tblmem.Active:=true;
//     tblmem.First;

//   FDBatchMove1.reader:= tblmem;
//  FDBatchMove1.writer := tblfb;
//  FDBatchMove1.Mode := dmAppend; // Add records to the destination table
//  // If field names are identical, no manual mapping is needed
//  FDBatchMove1.Execute;

//  tblmem.Close;
//  tblfb.Close;


//
// try
//
//
//  with TFDBatchMoveDataSetReader.Create(FDBatchMove1) do begin
//      DataSet := qryado;
//      Optimise := False;
//    end;
//    with TFDBatchMoveDataSetWriter.Create(FDBatchMove1) do begin
//      DataSet := tblFb;
//      Optimise := False;
//    end;
//    FDBatchMove1.Mode:=dmappend;
//    FDBatchMove1.GuessFormat; // Automatically map fields with the same name
//    FDBatchMove1.Execute;
//
//
// finally
//   qryado.Close;
//  //  queryFrom.Destroy;
//    tblfb.Close;
//    //queryTo.Destroy;
//    FDBatchMove1.Destroy;
// end;



   // tblFb.CopyDataSet(qryado, [coStructure, coRestart, coAppend]);

  //ADOTable1.First;
//  qryado.First;
//  while not qryado.Eof do
//   begin
//    tblFb.Append;
//  for i := 0 to qryado.FieldCount - 1 do
//  begin
//    FieldFrom := qryado.Fields[i];
//    FieldTo := tblFb.FindField(FieldFrom.FieldName);
//    if Assigned(FieldTo) then
//    begin
//      FieldTo.Value := FieldFrom.Value;
//
//    end;
//  end;
//   tblFb.POST;
//  qryado.Next;
//   end;
end;

procedure Tfrmexport.FormShow(Sender: TObject);
begin
//select d.*, d.MONTH MONTHD,d.YEAR YEARD, d.page PAGED
// from deposit d  where YEAR(depdate)=2003
//tblsql.Active:=false;
//tblsql.TableName:='region';
//ADOTable1.Active:=true;
DBGrid1.DataSource:=nil;
qryado.Active:=false;
qryado.SQL.Clear;
qryado.SQL.Add('Select distinct year(DEPDATE) year from deposit order by year(DEPDATE)');
qryado.Active:=true;
qryado.First;
while not qryado.Eof do
  begin
    cmbyear.Items.Add(qryado.FieldByName('year').AsString);
    qryado.Next;
  end;



//qryado.Active:=true;

//tblFB.Active:=false;
//tblFB.TableName:='REGION';
tblFB.Active:=true;

end;

end.
