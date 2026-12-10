unit DirectShow9;

// Interface and data addresses for the Clootie DirectShow unit in vendor/.
interface

type
  IGraphBuilder = interface;
  IMediaControl = interface;
  IMediaPosition = interface;
  IBasicVideo = interface;
  IVideoWindow = interface;

var
  CLSID_FilterGraph: TGUID; // @addr $8FB8FC @indirect $8FBEDC
  IID_IGraphBuilder: TGUID; // @addr $8FB8AC @indirect $8FC530
  IID_IMediaControl: TGUID; // @addr $8FB8BC @indirect $8FC954
  IID_IMediaPosition: TGUID; // @addr $8FB8CC @indirect $8FCC7C
  IID_IVideoWindow: TGUID; // @addr $8FB8DC @indirect $8FC3D0
  IID_IBasicVideo: TGUID; // @addr $8FB8EC @indirect $8FC1CC

implementation
end.
