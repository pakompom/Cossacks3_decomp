unit OSWWidgetContext;

// GTK2 widget binding adapted from GLScene GLWidgetContext, January 2011 (Mozilla Public License).

interface

uses LCLType, OSWGLXContext;

type
  TOSWWidgetContext = class(TOSWGLXContext)
  protected
    procedure DoGetHandles(OutputDevice: HWND; out XWin: HWND); override;
  end;

implementation

uses Gtk2, Gdk2, Gdk2X, Gtk2Def, Gtk2Proc, OSWContext;

procedure TOSWWidgetContext.DoGetHandles(OutputDevice: HWND; out XWin: HWND);
var
  Widget: PGtkWidget;
begin
  Widget := TGtkDeviceContext(OutputDevice).Widget;
  if Widget = nil then
    Widget := Pointer(OutputDevice);
  Widget := GetFixedWidget(Widget);
  gtk_widget_realize(Widget);
  gtk_widget_set_double_buffered(Widget, False);
  XWin := GDK_WINDOW_XWINDOW(PGdkDrawable(Widget^.window));
end;

initialization
  RegisterOSWContextClass(TOSWWidgetContext);
end.
