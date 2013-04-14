program PicView;

uses
  Forms,
  uMain in 'uMain.pas' {Form1};

{$R *.res}

begin
  Application.Initialize;
  Application.Title := 'Caption := ''MCB Visualizador de imagens - [marciusbezerra@hotmail.com]';
  Application.CreateForm(TForm1, Form1);
  Application.Run;
end.
