unit fmoddyn;

// Native FMOD API bindings used by the game sound backend.
interface

uses fmodtypes;

function FMOD_Load(LibName: PChar): Boolean; // @addr $56AF28
procedure FMOD_Unload; // @addr $56D680
function FMOD_IsLoaded: Boolean; // @addr $56D69C

var
  FSOUND_SetOutput: function(OutputType: Integer): ByteBool; stdcall; // @addr $9030D8 @indirect $8FC3B0
  FSOUND_SetDriver: function(Driver: Integer): ByteBool; stdcall; // @addr $9030DC @indirect $8FBB68
  FSOUND_GetDriverCaps: function(Driver: Integer; var Caps: Cardinal): ByteBool; stdcall; // @addr $903134 @indirect $8FBA90
  FSOUND_Init: function(Frequency, MaxChannels: Integer; Flags: Cardinal): ByteBool; stdcall; // @addr $9030F8 @indirect $8FC5CC
  FSOUND_StopSound: function(Channel: Integer): ByteBool; stdcall; // @addr $9031B4 @indirect $8FBBA4
  FSOUND_Close: procedure; stdcall; // @addr $9030FC @indirect $8FBE04
  FSOUND_SetSFXMasterVolume: procedure(Volume: Integer); stdcall; // @addr $903108 @indirect $8FBD6C
  FSOUND_3D_SetDistanceFactor: procedure(Value: Single); stdcall; // @addr $903244 @indirect $8FC9B4
  FSOUND_3D_SetRolloffFactor: procedure(Value: Single); stdcall; // @addr $903248 @indirect $8FC6B0
  FSOUND_3D_SetDopplerFactor: procedure(Value: Single); stdcall; // @addr $903240 @indirect $8FC788
  FSOUND_GetCPUUsage: function: Single; stdcall; // @addr $903154 @indirect $8FCA90
  FSOUND_SetCurrentPosition: function(Channel: Integer; Offset: Cardinal): ByteBool; stdcall; // @addr $9031E0 @indirect $8FCBB8
  FSOUND_GetCurrentPosition: function(Channel: Integer): Cardinal; stdcall; // @addr $903218 @indirect $8FC0C4
  FSOUND_PlaySound: function(Channel: Integer; Sample: Pointer): Integer; stdcall; // @addr $9031AC @indirect $8FBD64
  FSOUND_SetVolume: function(Channel, Volume: Integer): ByteBool; stdcall; // @addr $9031BC @indirect $8FBA04
  FSOUND_SetPaused: function(Channel: Integer; Paused: ByteBool): ByteBool; stdcall; // @addr $9031D8 @indirect $8FBD68
  FSOUND_SetLoopMode: function(Channel: Integer; Mode: Cardinal): ByteBool; stdcall; // @addr $9031DC @indirect $8FCA10
  FSOUND_SetFrequency: function(Channel, Frequency: Integer): ByteBool; stdcall; // @addr $9031B8 @indirect $8FC12C
  FSOUND_Sample_GetLength: function(Sample: Pointer): Cardinal; stdcall; // @addr $903194 @indirect $8FBF5C

  FSOUND_Sample_Free: procedure(Sample: Pointer); stdcall; // @addr $903164 @indirect $8FCBD4
  FSOUND_Sample_Load: function(Index: Integer; const Data: PChar; Mode: Cardinal; Offset, Length: Integer): Pointer; stdcall; // @addr $90315C @indirect $8FC8EC
  FSOUND_Update: procedure; stdcall; // @addr $903100 @indirect $8FBB54
  FSOUND_3D_Listener_SetAttributes: procedure(Position, Velocity: PFSoundVector; ForwardX, ForwardY, ForwardZ, TopX, TopY, TopZ: Single); stdcall; // @addr $903238 @indirect $8FC420
  FSOUND_3D_SetAttributes: function(Channel: Integer; Position, Velocity: PFSoundVector): ByteBool; stdcall; // @addr $9031E4 @indirect $8FBE20
  FSOUND_IsPlaying: function(Channel: Integer): ByteBool; stdcall; // @addr $9031EC @indirect $8FBD34

  FSOUND_Reverb_SetProperties: function(const Prop: TFSoundReverbProperties): ByteBool; stdcall; // @addr $903388 @indirect $8FCBDC

implementation
end.
