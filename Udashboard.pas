unit Udashboard;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, VclTee.TeeGDIPlus, Data.DB,
  VCLTee.Series, VCLTee.TeEngine, Vcl.ExtCtrls, VCLTee.TeeProcs, VCLTee.Chart,
  VCLTee.DBChart, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client,
  cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxContainer,
  cxEdit, dxSkinsCore, dxSkinsDefaultPainters, cxTextEdit, cxMaskEdit,
  cxDropDownEdit, Vcl.StdCtrls,dateutils, cxLabel;

type
  TFrmdashboard = class(TForm)
    DBChart1: TDBChart;
    DBChart2: TDBChart;
    Series1: TPieSeries;
    Series2: TBarSeries;
    qry1: TFDQuery;
    qry2: TFDQuery;
    GridPanel1: TGridPanel;
    Label1: TLabel;
    cmbyear: TcxComboBox;
    Label2: TLabel;
    Label3: TLabel;
    lblnb: TcxLabel;
    lbltotal: TcxLabel;
    qry1MTH: TWideStringField;
    qry1NROMTH: TSmallintField;
    qry1AMOUNT: TBCDField;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure showdata;
    procedure cmbyearPropertiesChange(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Frmdashboard: TFrmdashboard;

implementation

{$R *.dfm}

uses Udm;

procedure TFrmdashboard.cmbyearPropertiesChange(Sender: TObject);
begin
showdata;
end;

procedure TFrmdashboard.FormClose(Sender: TObject; var Action: TCloseAction);
begin
release;
end;
procedure TFrmdashboard.showdata;
begin
  if cmbyear.Text='' then  exit;
  qry1.Active:=false;
  qry1.ParamByName('YEAR').AsInteger:=strtoint(cmbyear.Text);
  qry1.Active:=true;
  qry1.First;
 
while not qry1.Eof do
begin
    qry1.Edit;
   case qry1.FieldByName('nromth').AsInteger  of
    1: qry1.FieldByName('MTH').AsString:='January';
    2: qry1.FieldByName('MTH').AsString:='February';
    3: qry1.FieldByName('MTH').AsString:='March';
    4: qry1.FieldByName('MTH').AsString:='April';
    5: qry1.FieldByName('MTH').AsString:='May';
    6: qry1.FieldByName('MTH').AsString:='June';
    7: qry1.FieldByName('MTH').AsString:='July';
    8: qry1.FieldByName('MTH').AsString:='August';
    9: qry1.FieldByName('MTH').AsString:='September';
    10: qry1.FieldByName('MTH').AsString:='October';
    11: qry1.FieldByName('MTH').AsString:='November';
    12: qry1.FieldByName('MTH').AsString:='December';
    end;
    qry1.Post;
 qry1.Next;
end;
 //DBchart1.Series[0].DataSource.dataset:=tbldata;
// DBchart2.Series[0].DataSource:=tbldata;
qry2.Active:=false;
qry2.ParamByName('YEAR').AsInteger:=strtoint(cmbyear.Text);
qry2.Active:=true;
lblnb.Caption:= FormatFloat('#0',  qry2.FieldByName('nb').AsFloat);
lbltotal.Caption:= FormatFloat('#,#0.00', qry2.FieldByName('amount').AsFloat);

end;

procedure TFrmdashboard.FormShow(Sender: TObject);
var qryaux:tfdquery;
begin
qryaux:=tfdquery.Create(self);
qryaux.Connection:=dm.cnnFB;
qryaux.SQL.Clear;
qryaux.SQL.Add('Select distinct EXTRACT(YEAR FROM depdate) yeard from deposit where EXTRACT(YEAR FROM depdate)>=2000 '+
                ' order by EXTRACT(YEAR FROM depdate) '  );
qryaux.Active:=true;
while not qryaux.Eof do
 begin
 cmbyear.Properties.Items.Add(qryaux.FieldByName('yeard').AsString);
 qryaux.Next;
 end;
  cmbyear.Text:=yearof(now).ToString;
end;

end.
