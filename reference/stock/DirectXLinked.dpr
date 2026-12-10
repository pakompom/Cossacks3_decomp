program DirectXLinked;

{$APPTYPE CONSOLE}

uses DirectShow9, Direct3D9;

begin
  WriteLn(Cardinal(@Direct3D9.Direct3DCreate9),
    Cardinal(TypeInfo(IFilterGraph)), Cardinal(TypeInfo(IGraphBuilder)),
    Cardinal(TypeInfo(IMediaControl)), Cardinal(TypeInfo(IMediaPosition)),
    Cardinal(TypeInfo(IVideoWindow)), Cardinal(TypeInfo(IBasicVideo)));
end.
