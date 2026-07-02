unit ViewDadosUsuarios;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ExtCtrls, Vcl.StdCtrls, Vcl.Mask,
  Data.DB, Data.FMTBcd, Data.SqlExpr, Vcl.Grids, Vcl.DBGrids, dataModule;

type
  TForm2 = class(TForm)
    Panel1: TPanel;
    DBGrid1: TDBGrid;

    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Form2: TForm2;

implementation

{$R *.dfm}

{ TForm2 }

//---------------------------------------**
procedure TForm2.FormShow(Sender: TObject);
//---------------------------------------**
begin
  DataModule1.FDQuery1.Close;
  DataModule1.FDQuery1.SQL.Text := 'SELECT * FROM cliente';
  DataModule1.FDQuery1.Open;
end;

end.
