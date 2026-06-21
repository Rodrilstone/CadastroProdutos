unit TelaPrincipal;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.ExtCtrls, Data.DB,
  Vcl.Grids, Vcl.DBGrids, Datasnap.DBClient, TelaCadastro;

type
  TfrmTelaPrincipal = class(TForm)
    pnlMenu: TPanel;
    pnlProdutos: TPanel;
    btnAdicionar: TButton;
    btnEditar: TButton;
    btnRemover: TButton;
    grdProdutos: TDBGrid;
    dtsProdutos: TDataSource;
    cdsProdutos: TClientDataSet;
    procedure FormCreate(Sender: TObject);
    procedure dtsProdutosDataChange(Sender: TObject; Field: TField);
    procedure btnAdicionarClick(Sender: TObject);
    procedure btnEditarClick(Sender: TObject);
    procedure btnRemoverClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmTelaPrincipal: TfrmTelaPrincipal;

implementation

{$R *.dfm}

procedure TfrmTelaPrincipal.FormCreate(Sender: TObject);
begin
  cdsProdutos.FieldDefs.Add('Nome', ftString, 50);
  cdsProdutos.FieldDefs.Add('Preço', ftFloat);
  cdsProdutos.FieldDefs.Add('Quantidade', ftInteger);
  cdsProdutos.CreateDataSet;
end;

procedure TfrmTelaPrincipal.dtsProdutosDataChange(Sender: TObject;
  Field: TField);
begin
  btnEditar.Enabled := not cdsProdutos.IsEmpty;
  btnRemover.Enabled := not cdsProdutos.IsEmpty;
end;

procedure TfrmTelaPrincipal.btnAdicionarClick(Sender: TObject);
begin
  TfrmTelaCadastro.Adicionar(cdsProdutos, Self);
end;

procedure TfrmTelaPrincipal.btnEditarClick(Sender: TObject);
begin
  TfrmTelaCadastro.Editar(cdsProdutos, Self);
end;

procedure TfrmTelaPrincipal.btnRemoverClick(Sender: TObject);
begin
  if not cdsProdutos.IsEmpty then
    cdsProdutos.Delete;
end;

end.
