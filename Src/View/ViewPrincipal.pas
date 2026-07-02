unit ViewPrincipal;

interface

uses
  Winapi.Windows, Winapi.Messages,System.SysUtils,System.Classes,System.DateUtils,System.StrUtils,
  System.JSON,Vcl.Controls,Vcl.Forms,Vcl.Dialogs,Vcl.StdCtrls,Vcl.ExtCtrls, Vcl.ComCtrls,
  Vcl.Mask,Vcl.Menus,REST.Client,FireDAC.Phys.PG,ViewDadosUsuarios,DataModule,
  REST.Types, FireDAC.Phys.PGDef, FireDAC.Stan.Intf, FireDAC.Phys,
  Data.Bind.Components, Data.Bind.ObjectScope;

type
  TForm1 = class(TForm)
    RESTClient1: TRESTClient;
    RESTRequest1: TRESTRequest;
    RESTResponse1: TRESTResponse;
    MainMenu1: TMainMenu;
    Usurios1: TMenuItem;
    pnFundo: TPanel;
    pnForm: TPanel;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    btnCadastrar: TButton;
    campoNome: TEdit;
    campoRua: TEdit;
    campoBairro: TEdit;
    campoEstado: TEdit;
    dataNascimento: TDateTimePicker;
    btnExcluir: TButton;
    btnAtualizar: TButton;
    btnBuscar: TButton;
    btnBuscarCEP: TButton;
    campoCPF: TMaskEdit;
    campoTelefone: TMaskEdit;
    campoCEP: TMaskEdit;
    FDPhysPgDriverLink1: TFDPhysPgDriverLink;
    procedure FormCreate(Sender: TObject);
    procedure btnCadastrarClick(Sender: TObject);
    procedure btnExcluirClick(Sender: TObject);
    procedure btnAtualizarClick(Sender: TObject);
    procedure btnBuscarClick(Sender: TObject);
    procedure btnBuscarCEPClick(Sender: TObject);
    procedure Usurios1Click(Sender: TObject);
  private
    FIDCliente: Integer;
  public
    procedure limparCampos;
    function checarCampos: Boolean;
  end;

var
  Form1: TForm1;
  FormDadosUsuarios: TForm2;

implementation

{$R *.dfm}

//----------------------------------**
function TForm1.checarCampos: Boolean;
//----------------------------------**
begin
  Result := False;
  if(campoNome.Text = '') or
  (campoCPF.Text = '') or
  (campoRua.Text = '') or
  (campoBairro.Text = '') or
  (campoEstado.Text = '') or
  (campoCEP.Text = '') or
  (campoTelefone.Text = '') then
  begin
    ShowMessage('Preencha todos os campos!');
    Exit;
  end;

  if (dataNascimento.Date > Date) or
   (dataNascimento.Date < IncYear(Date, -120)) then
  begin
    ShowMessage('Data de nascimento inválida.');
    Exit;
  end;
  Result := True;
end;

//------------------------------------------------**
procedure TForm1.btnCadastrarClick(Sender: TObject);
//------------------------------------------------**
begin
if not checarCampos then
  Exit;

  DataModule1.FDQuery1.Close;
  DataModule1.FDQuery1.SQL.Text :=
    'INSERT INTO cliente (nome, cpf, logradouro, bairro, uf, data_nascimento, cep, telefone) ' +
    'VALUES (:nome, :cpf, :logradouro, :bairro, :uf, :data_nascimento, :cep, :telefone)';

    DataModule1.FDQuery1.ParamByName('nome').AsString := campoNome.Text;
    DataModule1.FDQuery1.ParamByName('cpf').AsString := campoCPF.Text;
    DataModule1.FDQuery1.ParamByName('logradouro').AsString := campoRua.Text;
    DataModule1.FDQuery1.ParamByName('bairro').AsString := campoBairro.Text;
    DataModule1.FDQuery1.ParamByName('uf').AsString := campoEstado.Text;
    DataModule1.FDQuery1.ParamByName('data_nascimento').AsDate := dataNascimento.Date;
    DataModule1.FDQuery1.ParamByName('cep').AsString := campoCEP.Text;
    DataModule1.FDQuery1.ParamByName('telefone').AsString := campoTelefone.Text;

    DataModule1.FDQuery1.ExecSQL;

  ShowMessage('Cliente cadastrado com sucesso!');
  limparCampos;

  DataModule1.FDQuery1.SQL.Text := 'SELECT * FROM cliente';
  DataModule1.FDQuery1.Open;
end;

//------------------------------------------------**
procedure TForm1.btnBuscarCEPClick(Sender: TObject);
//------------------------------------------------**
var
  LJSONObject: TJSONObject;
  CEP_Numeros: string;
begin
  // Remove traços e espaços
  CEP_Numeros := StringReplace(campoCEP.Text, '-', '', [rfReplaceAll]);
  CEP_Numeros := Trim(CEP_Numeros);

  if Length(CEP_Numeros) <> 8 then
  begin
    ShowMessage('Por favor, informe um CEP válido com 8 dígitos.');
    Exit;
  end;

  RESTClient1.BaseURL := 'https://viacep.com.br/ws/' + CEP_Numeros + '/json/';

  try
    RESTRequest1.Execute;

    if RESTResponse1.Status.Success then
    begin
      // Aqui usamos o System.JSON
      LJSONObject := RESTResponse1.JSONValue as TJSONObject;

      if LJSONObject.GetValue('erro') <> nil then
      begin
        ShowMessage('CEP não encontrado!');
        Exit;
      end;

      // Preenche os campos da tela
      campoRua.Text    := LJSONObject.GetValue('logradouro').Value;
      campoBairro.Text := LJSONObject.GetValue('bairro').Value;
      campoEstado.Text := LJSONObject.GetValue('uf').Value;

      ShowMessage('Endereço localizado com sucesso!');
    end;
  except
    on E: Exception do
      ShowMessage('Erro ao consultar o serviço: ' + E.Message);
  end;
end;

//---------------------------------------------**
procedure TForm1.btnBuscarClick(Sender: TObject);
//---------------------------------------------**
begin
  if(campoNome.Text = '') then
  begin
    ShowMessage('É necessário preencher o nome do usuário para fazer uma busca.');
    Exit;
  end;

  DataModule1.FDQuery1.Close;
  DataModule1.FDQuery1.SQL.Clear;
  DataModule1.FDQuery1.SQL.Text := 'SELECT * FROM cliente ' + 'WHERE nome ILIKE :nome AND cpf = :cpf';

  DataModule1.FDQuery1.ParamByName('nome').AsString := campoNome.Text;
  DataModule1.FDQuery1.ParamByName('cpf').AsString := campoCPF.Text;

  DataModule1.FDQuery1.Open;

  if DataModule1.FDQuery1.IsEmpty then
  begin
    ShowMessage('Cliente não encontrado.');
    Exit;
  end;

  FIDCliente := DataModule1.FDQuery1.FieldByName('id').AsInteger;

  campoRua.Text := DataModule1.FDQuery1.FieldByName('logradouro').AsString;
  campoBairro.Text := DataModule1.FDQuery1.FieldByName('bairro').AsString;
  campoEstado.Text := DataModule1.FDQuery1.FieldByName('uf').AsString;
  campoCEP.Text := DataModule1.FDQuery1.FieldByName('cep').AsString;
  campoTelefone.Text := DataModule1.FDQuery1.FieldByName('telefone').AsString;

end;

//------------------------------------------------**
procedure TForm1.btnAtualizarClick(Sender: TObject);
//------------------------------------------------**
begin
  if not checarCampos then
  Exit;

  DataModule1.FDQuery1.Close;
  DataModule1.FDQuery1.SQL.Text :=
    'UPDATE cliente SET ' +
    'nome = :nome, ' +
    'cpf = :cpf, ' +
    'logradouro = :logradouro, ' +
    'bairro = :bairro, ' +
    'uf = :uf, ' +
    'data_nascimento = :data_nascimento, ' +
    'cep = :cep, ' +
    'telefone = :telefone ' +
    'WHERE id = :id';

  DataModule1.FDQuery1.ParamByName('nome').AsString := campoNome.Text;
  DataModule1.FDQuery1.ParamByName('cpf').AsString := campoCPF.Text;
  DataModule1.FDQuery1.ParamByName('logradouro').AsString := campoRua.Text;
  DataModule1.FDQuery1.ParamByName('bairro').AsString := campoBairro.Text;
  DataModule1.FDQuery1.ParamByName('uf').AsString := campoEstado.Text;
  DataModule1.FDQuery1.ParamByName('data_nascimento').AsDate := dataNascimento.Date;
  DataModule1.FDQuery1.ParamByName('cep').AsString := campoCEP.Text;
  DataModule1.FDQuery1.ParamByName('telefone').AsString := campoTelefone.Text;
  DataModule1.FDQuery1.ParamByName('id').AsInteger := FIDCliente;

  DataModule1.FDQuery1.ExecSQL;

  ShowMessage('Cliente atualizado com sucesso!');
  limparCampos;
end;

//----------------------------------------------**
procedure TForm1.btnExcluirClick(Sender: TObject);
//----------------------------------------------**
begin
  if (campoNome.Text = '') or (campoCPF.Text = '') then
  begin
    ShowMessage('Informe o Nome e o CPF para excluir um usuario.');
    Exit;
  end;

  if FIDCliente <= 0 then
  begin
    ShowMessage('Busque um usuário primeiro.');
    Exit;
  end;


  DataModule1.FDQuery1.Close;
  DataModule1.FDQuery1.SQL.Text :=
    'DELETE FROM cliente WHERE id = :id AND cpf = :cpf';

  DataModule1.FDQuery1.ParamByName('id').AsInteger := FIDCliente;
  DataModule1.FDQuery1.ParamByName('cpf').AsString := campoCPF.Text;

  DataModule1.FDQuery1.ExecSQL;

  ShowMessage('Cliente excluído com sucesso!');
  limparCampos;

  DataModule1.FDQuery1.SQL.Text := 'SELECT * FROM cliente';
  DataModule1.FDQuery1.Open;
end;

//--------------------------**
procedure TForm1.limparCampos;
//--------------------------**
begin
  campoNome.Clear;
  campoCPF.Clear;
  campoRua.Clear;
  campoBairro.Clear;
  campoEstado.Clear;
  campoCEP.Clear;
  campoTelefone.Clear;

  dataNascimento.Date := Date;
  FIDCliente := 0;
end;

//--------------------------------------------**
procedure TForm1.Usurios1Click(Sender: TObject);
//--------------------------------------------**
begin
  FormDadosUsuarios := TForm2.Create(nil);
  FormDadosUsuarios.Show;
end;

//-----------------------------------------**
procedure TForm1.FormCreate(Sender: TObject);
//-----------------------------------------**
begin
  DataModule1.FDQuery1.Open;
end;

end.
