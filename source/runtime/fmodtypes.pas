unit fmodtypes;

interface

type
  TFSoundOutputTypes = (FSOUND_OUTPUT_NOSOUND, FSOUND_OUTPUT_WINMM, FSOUND_OUTPUT_DSOUND,
    FSOUND_OUTPUT_A3D, FSOUND_OUTPUT_OSS, FSOUND_OUTPUT_ESD, FSOUND_OUTPUT_ALSA,
    FSOUND_OUTPUT_ASIO, FSOUND_OUTPUT_XBOX, FSOUND_OUTPUT_PS2, FSOUND_OUTPUT_MAC, FSOUND_OUTPUT_GC,
    FSOUND_OUTPUT_PSP, FSOUND_OUTPUT_NOSOUND_NONREALTIME); // @size $04
  TFSoundVector = record // @size $0C
    X: Single; // @offset $00
    Y: Single; // @offset $04
    Z: Single; // @offset $08
  end;
  PFSoundVector = ^TFSoundVector;
  TFSoundReverbProperties = record // @size $78
    Environment: Cardinal; // @offset $00
    EnvSize: Single; // @offset $04
    EnvDiffusion: Single; // @offset $08
    Room: Integer; // @offset $0C
    RoomHF: Integer; // @offset $10
    RoomLF: Integer; // @offset $14
    DecayTime: Single; // @offset $18
    DecayHFRatio: Single; // @offset $1C
    DecayLFRatio: Single; // @offset $20
    Reflections: Integer; // @offset $24
    ReflectionsDelay: Single; // @offset $28
    ReflectionsPan: array [0..2] of Single; // @offset $2C
    Reverb: Integer; // @offset $38
    ReverbDelay: Single; // @offset $3C
    ReverbPan: array [0..2] of Single; // @offset $40
    EchoTime: Single; // @offset $4C
    EchoDepth: Single; // @offset $50
    ModulationTime: Single; // @offset $54
    ModulationDepth: Single; // @offset $58
    AirAbsorptionHF: Single; // @offset $5C
    HFReference: Single; // @offset $60
    LFReference: Single; // @offset $64
    RoomRolloffFactor: Single; // @offset $68
    Diffusion: Single; // @offset $6C
    Density: Single; // @offset $70
    Flags: Cardinal; // @offset $74
  end;

implementation
end.
