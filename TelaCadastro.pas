unit TelaCadastro;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.ExtCtrls, Datasnap.DBClient;

type
  TfrmTelaCadastro = class(TForm)
    pnlProdutos: TPanel;
    pnlBotoes: TPanel;
    lblNome: TLabel;
    lblPreco: TLabel;
    lblQuantidade: TLabel;
    edtNome: TEdit;
    edtPreco: TEdit;
    edtQuantidade: TEdit;
    btnSalvar: TButton;
    btnCancelar: TButton;
    procedure btnSalvarClick(Sender: TObject);
  private
    { Private declarations }
    function ValidarCampos: Boolean;
  public
    { Public declarations }
    class procedure Adicionar(pDataSet: TClientDataSet; pOwner: TComponent);
    class procedure Editar(pDataSet: TClientDataSet; pOwner: TComponent);
  end;

var
  frmTelaCadastro: TfrmTelaCadastro;

implementation

{$R *.dfm}

function TfrmTelaCadastro.ValidarCampos: Boolean;
var
  lPreco: Double;
  lQuantidade: Integer;
begin
  Result := False;

  if (Trim(edtNome.Text) = '') or (Trim(edtPreco.Text) = '') or (Trim(edtQuantidade.Text) = '') then
  begin
    Application.MessageBox('Todos os campos devem ser preenchidos!', 'Cadastro de Produtos', MB_OK);
    Exit;
  end;

  if not TryStrToFloat(edtPreco.Text, lPreco) then
  begin
    Application.MessageBox('O campo Preço deve conter um valor numérico válido!', 'Cadastro de Produtos', MB_OK);
    Exit;
  end;

  if lPreco <= 0 then
  begin
    Application.MessageBox('O Preço deve ser um valor maior que zero!', 'Cadastro de Produtos', MB_OK);
    Exit;
  end;

  if not TryStrToInt(edtQuantidade.Text, lQuantidade) then
  begin
    Application.MessageBox('O campo Quantidade deve ser um número inteiro válido!', 'Cadastro de Produtos', MB_OK);
    Exit;
  end;

  if lQuantidade <= 0 then
  begin
    Application.MessageBox('A Quantidade deve ser um número inteiro maior que zero!', 'Cadastro de Produtos', MB_OK);
    Exit;
  end;

  Result := True;
end;

procedure TfrmTelaCadastro.btnSalvarClick(Sender: TObject);
begin
  if ValidarCampos then
    ModalResult := mrOk;
end;

class procedure TfrmTelaCadastro.Adicionar(pDataSet: TClientDataSet; pOwner: TComponent);
begin
  var lFrmTelaCadastro := TfrmTelaCadastro.Create(pOwner);
  try
    if lFrmTelaCadastro.ShowModal = mrOK then
    begin
      pDataSet.Append;
      pDataSet.FieldByName('Nome').AsString := lFrmTelaCadastro.edtNome.Text;
      pDataSet.FieldByName('Preço').AsFloat := StrToFloat(lFrmTelaCadastro.edtPreco.Text);
      pDataSet.FieldByName('Quantidade').AsInteger := StrToInt(lFrmTelaCadastro.edtQuantidade.Text);
      pDataSet.Post;
    end;
  finally
    lFrmTelaCadastro.Free;
  end;
end;

class procedure TfrmTelaCadastro.Editar(pDataSet: TClientDataSet; pOwner: TComponent);
begin
  var lFrmTelaCadastro := TfrmTelaCadastro.Create(pOwner);
  try
    lFrmTelaCadastro.edtNome.Text := pDataSet.FieldByName('Nome').AsString;
    lFrmTelaCadastro.edtPreco.Text := FloatToStr(pDataSet.FieldByName('Preço').AsFloat);
    lFrmTelaCadastro.edtQuantidade.Text := IntToStr(pDataSet.FieldByName('Quantidade').AsInteger);

    if lFrmTelaCadastro.ShowModal = mrOK then
    begin
      pDataSet.Edit;
      pDataSet.FieldByName('Nome').AsString := lFrmTelaCadastro.edtNome.Text;
      pDataSet.FieldByName('Preço').AsFloat := StrToFloat(lFrmTelaCadastro.edtPreco.Text);
      pDataSet.FieldByName('Quantidade').AsInteger := StrToInt(lFrmTelaCadastro.edtQuantidade.Text);
      pDataSet.Post;
    end;
  finally
    lFrmTelaCadastro.Free;
  end;
end;

end.
