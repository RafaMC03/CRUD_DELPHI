unit dataModule;

interface

uses
  System.SysUtils, System.Classes, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Error, FireDAC.UI.Intf, FireDAC.Phys.Intf, FireDAC.Stan.Def,
  FireDAC.Stan.Pool, FireDAC.Stan.Async, FireDAC.Phys, FireDAC.Phys.PG,
  FireDAC.Phys.PGDef, FireDAC.VCLUI.Wait, Data.DB, FireDAC.Comp.Client,
  FireDAC.Stan.Param, FireDAC.DatS, FireDAC.DApt.Intf, FireDAC.DApt,
  FireDAC.Comp.DataSet, System.IniFiles, System.IOUtils, Dialogs;

type
  TDataModule1 = class(TDataModule)
    FDConnection1: TFDConnection;
    FDQuery1: TFDQuery;
    DataSource1: TDataSource;

    procedure DataModuleCreate(Sender: TObject);
    procedure ConfigurarConexao;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  DataModule1: TDataModule1;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

{$R *.dfm}

//-----------------------------------------------------**
procedure TDataModule1.DataModuleCreate(Sender: TObject);
//-----------------------------------------------------**
begin
  DataSource1.DataSet := FDQuery1;

  ConfigurarConexao;

  try
    FDConnection1.Connected := True;
  except
    on E: Exception do
      raise Exception.Create('Falha ao conectar no banco via INI: ' + E.Message);
  end;
end;

//-------------------------------------**
procedure TDataModule1.ConfigurarConexao;
//-------------------------------------**
var
  Ini: TIniFile;
  Caminho: string;
begin
  Caminho := TPath.Combine(ExtractFilePath(ParamStr(0)), 'config.ini');

  if not FileExists(Caminho) then
    raise Exception.Create('Arquivo config.ini não encontrado.');

  Ini := TIniFile.Create(Caminho);
  try
    FDConnection1.Close;
    FDConnection1.Params.Clear;

    FDConnection1.Params.Values['DriverID'] := 'PG';
    FDConnection1.LoginPrompt := False;

    FDConnection1.Params.Values['Server'] :=
      Ini.ReadString('Database', 'Server', '');

    FDConnection1.Params.Values['Port'] :=
      Ini.ReadString('Database', 'Port', '5432');

    FDConnection1.Params.Values['Database'] :=
      Ini.ReadString('Database', 'Database', '');

    FDConnection1.Params.Values['User_Name'] :=
      Ini.ReadString('Database', 'User_Name', '');

    FDConnection1.Params.Values['Password'] :=
      Ini.ReadString('Database', 'Password', '');
  finally
    Ini.Free;
  end;
end;
end.
