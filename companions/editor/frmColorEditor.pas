unit frmColorEditor;

interface

uses Classes, Forms, Controls, StdCtrls, Buttons, FRColorEditor, OSWGeometry;

type
  TColorEditorForm = class(TForm) // @size $308
  published
    SpeedButtonStayOnTop: TSpeedButton; // @offset $2F8
    RColorEditor: TRColorEditor; // @offset $2FC
    ButtonApply: TButton; // @offset $300
    ButtonCancel: TButton; // @offset $304
    procedure SpeedButtonStayOnTopClick(Sender: TObject); // @addr $62DCE8
  public
    function Execute(var Value: TVector): Boolean; // @addr $62DCA0
  end;

var
  Editor: TColorEditorForm; // @addr $A39488

procedure ReleaseColorEditorForm; // @addr $62DC60
function ColorEditorForm: TColorEditorForm; // @addr $62DC7C

implementation

{$R *.dfm}

procedure ReleaseColorEditorForm;
begin
  if Editor <> nil then
  begin
    Editor.Free;
    Editor := nil;
  end;
end;

function ColorEditorForm: TColorEditorForm;
begin
  if Editor = nil then Editor := TColorEditorForm.Create(nil);
  Result := Editor;
end;

function TColorEditorForm.Execute(var Value: TVector): Boolean;
begin
  RColorEditor.SetColor(Value);
  Result := ShowModal = mrOk;
  if Result then Value := RColorEditor.GetColor;
end;

procedure TColorEditorForm.SpeedButtonStayOnTopClick(Sender: TObject);
begin
  if SpeedButtonStayOnTop.Down then FormStyle := fsStayOnTop
  else FormStyle := fsNormal;
end;

initialization
finalization
  ReleaseColorEditorForm;
end.
