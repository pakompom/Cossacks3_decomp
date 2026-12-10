unit openal;

interface

type
  PALInt = ^Integer;
  PALByte = ^ShortInt;
  PALFloat = ^Single;
  PALUInt = ^Cardinal;

  TAlGetErrorProc = function: Integer; cdecl;
  TAlDistanceModelProc = procedure(Model: Integer); cdecl;
  TAlIsExtensionPresentProc = function(Name: PChar): Boolean; cdecl;
  TAlListenerfProc = procedure(Param: Integer; Value: Single); cdecl;
  TAlDopplerFactorProc = procedure(Value: Single); cdecl;
  TAlListenerfvProc = procedure(Param: Integer; Values: PALFloat); cdecl;
  TAlGenSourcesProc = procedure(Count: Integer; Sources: PALUInt); cdecl;
  TAlDeleteSourcesProc = procedure(Count: Integer; const Sources); cdecl;
  TAlSourceiProc = procedure(Source, Param, Value: Integer); cdecl;
  TAlSourcefProc = procedure(Source, Param: Integer; Value: Single); cdecl;
  TAlSourcefvProc = procedure(Source, Param: Integer; Values: Pointer); cdecl;
  TAlGetSourceiProc = procedure(Source, Param: Integer; Value: PALInt); cdecl;
  TAlSourcePlayProc = procedure(Source: Integer); cdecl;
  TAlSourceStopProc = procedure(Source: Integer); cdecl;
  TAlGenBuffersProc = procedure(Count: Integer; Buffers: PALUInt); cdecl;
  TAlDeleteBuffersProc = procedure(Count: Integer; Buffers: PALUInt); cdecl;
  TAlBufferDataProc = procedure(Buffer, Format: Integer; Data: Pointer; Size, Frequency: Integer); cdecl;
  TAlSourceQueueBuffersProc = procedure(Source, Count: Integer; Buffers: PALUInt); cdecl;
  TAlSourceUnqueueBuffersProc = procedure(Source, Count: Integer; Buffers: PALUInt); cdecl;

var
  alGetError: TAlGetErrorProc; // @addr $9034A4 @indirect $8FBF3C
  alIsExtensionPresent: TAlIsExtensionPresentProc; // @addr $9034A8 @indirect $8FC0E4
  alListenerf: TAlListenerfProc; // @addr $9034B4 @indirect $8FCBD0
  alListenerfv: TAlListenerfvProc; // @addr $9034BC @indirect $8FBDB0
  alGenSources: TAlGenSourcesProc; // @addr $9034D4 @indirect $8FBE64
  alDeleteSources: TAlDeleteSourcesProc; // @addr $9034D8 @indirect $8FC1BC
  alSourcei: TAlSourceiProc; // @addr $9034E0 @indirect $8FC4F8
  alSourcef: TAlSourcefProc; // @addr $9034EC @indirect $8FC0D0
  alSourcefv: TAlSourcefvProc; // @addr $9034F4 @indirect $8FC740
  alGetSourcei: TAlGetSourceiProc; // @addr $9034F8 @indirect $8FC848
  alSourcePlay: TAlSourcePlayProc; // @addr $903510 @indirect $8FC1A0
  alSourceStop: TAlSourceStopProc; // @addr $903518 @indirect $8FBFC8
  alSourceQueueBuffers: TAlSourceQueueBuffersProc; // @addr $903530 @indirect $8FBCDC
  alSourceUnqueueBuffers: TAlSourceUnqueueBuffersProc; // @addr $903534 @indirect $8FCB3C
  alGenBuffers: TAlGenBuffersProc; // @addr $903538 @indirect $8FCDC4
  alDeleteBuffers: TAlDeleteBuffersProc; // @addr $90353C @indirect $8FBCC4
  alBufferData: TAlBufferDataProc; // @addr $903544 @indirect $8FBE1C
  alDistanceModel: TAlDistanceModelProc; // @addr $903578 @indirect $8FBED4
  alDopplerFactor: TAlDopplerFactorProc; // @addr $90357C @indirect $8FBBE4

function InitOpenAL(FileName: AnsiString): Boolean; // @addr $56E2D4
procedure ReadOpenALExtensions; // @addr $56EE64
procedure alutInit(Argc: PALInt; Argv: array of PALByte); // @addr $56F480
procedure alutExit; // @addr $56F4BC

implementation
end.
