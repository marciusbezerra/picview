unit uMain;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, FileCtrl, StdCtrls, ExtCtrls, Jpeg, IniFiles, ComCtrls;

type
  TForm1 = class(TForm)
    Panel1: TPanel;
    Panel2: TPanel;
    Pic: TImage;
    st: TStatusBar;
    Splitter1: TSplitter;
    GroupBox1: TGroupBox;
    DriveComboBox1: TDriveComboBox;
    GroupBox2: TGroupBox;
    Dir: TDirectoryListBox;
    GroupBox3: TGroupBox;
    Arq: TFileListBox;
    procedure FormCreate(Sender: TObject);
    procedure ArqClick(Sender: TObject);
    procedure Panel1Resize(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
  private
    procedure Dimensiona;
    procedure MostrarFigura(Arquivo: String);
  public
    { Public declarations }
  end;

var
  Form1: TForm1;

implementation

{$R *.dfm}

procedure TForm1.FormCreate(Sender: TObject);
var
  Reg: TIniFile;
begin
  Reg := TIniFile.Create('PicView.ini');
  try
    if ParamStr(1) = '' then
      Dir.Directory := Reg.ReadString('Config','Diretorio','')
    else
    begin
      MostrarFigura(ParamStr(1));
      Dir.Directory := ExtractFileDir(ParamStr(1));
    end;
    Height := Reg.ReadInteger('Config','Altura',Height);
    Width := Reg.ReadInteger('Config','Largura',Width);
    Top := Reg.ReadInteger('Config','Topo',Top);
    Left := Reg.ReadInteger('Config','Esquerda',Left);
  finally
    Reg.Free;
  end;
end;

procedure TForm1.ArqClick(Sender: TObject);
begin
  MostrarFigura(Arq.FileName);
end;

procedure TForm1.Dimensiona;
var
  a, l: Integer;
  r   : Real;
begin
  if Pic.Picture.Height = 0 then exit;
  a := Pic.Picture.Height;
  l := Pic.Picture.Width;
  if a >= l then
  begin
    r := a / l;
    Pic.Height := Panel1.Height;
    Pic.Width := trunc(Pic.Height / r);
    Pic.Top := 0;
    Pic.Left := trunc((Panel1.Width - Pic.Width) / 2);
  end
  else
  begin
    r:= l / a;
    Pic.Width := Panel1.Width;
    Pic.Height := trunc(Pic.Width / r);
    Pic.Left := 0;
    Pic.Top := trunc((Panel1.Height - Pic.Height) / 2);
  end;
  Pic.Refresh;
end;

procedure TForm1.Panel1Resize(Sender: TObject);
begin
  Dimensiona;
end;

procedure TForm1.MostrarFigura(Arquivo: String);
begin
  if FileExists(Arquivo) then
  begin
    try
    Pic.Picture.LoadFromFile(Arquivo);
    Dimensiona;
    st.Panels[0].Text := 'Arquivo: ' + Arquivo;
    except
      on e: EInvalidGraphic do
      begin
        Application.MessageBox(
                PChar('O formato da imagem não foi reconhecido.'),
                PChar(Caption),
                MB_OK or MB_ICONINFORMATION);
        Pic.Picture := nil;
        st.Panels[0].Text := 'Formato inválido';
      end;
    end;
  end
  else
  begin
    Pic.Picture := nil;
    Caption := 'MCB Visualizador de imagens - [marciusbezerra@hotmail.com]';
    st.Panels[0].Text := 'Selecione um arquivo gráfico para visualizar';
  end;
end;

procedure TForm1.FormDestroy(Sender: TObject);
var
  Reg: TIniFile;
begin
  Reg := TIniFile.Create('PicView.ini');
  try
    Reg.WriteString('Config','Diretorio',Dir.Directory);
    Reg.WriteInteger('Config','Altura',Height);
    Reg.WriteInteger('Config','Largura',Width);
    Reg.WriteInteger('Config','Topo',Top);
    Reg.WriteInteger('Config','Esquerda',Left);
  finally
    Reg.Free;
  end;
end;

end.
