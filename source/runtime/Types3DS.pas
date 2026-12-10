unit types3ds;

interface

type
  TShadeType3DS = (stWire, stFlat, stGouraud, stPhong, stMetal); // @size $04
  TTileType3DS = (ttTile, ttDecal, ttBoth); // @size $04
  TTintType3DS = (ttRGB, ttAlpha, ttRGBLumaTint, ttAlphaTint, ttRGBTint); // @size $04
  TFilterType3DS = (ftPyramidal, ftSummedArea); // @size $04
  PNodeList = ^TNodeList;
  TNodeList = record // @size $14
    ID: SmallInt; // @offset $00
    Tag: Word; // @offset $02
    Name: AnsiString; // @offset $04
    Inst: AnsiString; // @offset $08
    ParentID: SmallInt; // @offset $0C
    Next: PNodeList; // @offset $10
  end;
  TWordList = array[0..0] of Word;
  PWordList = ^TWordList;
  TObjMat3DS = record // @size $C
    Name: AnsiString; // @offset $00
    NFaces: Word; // @offset $04
    FaceIndex: PWordList; // @offset $08
  end;
  PChunk3DS = ^TChunk3DS;
  TPoint3DS = record // @size $C
    X: Single; // @offset $00
    Y: Single; // @offset $04
    Z: Single; // @offset $08
  end;
  TTrackHeader3DS = record // @size $10
    Flags: Word; // @offset $00
    nu1: Integer; // @offset $04
    nu2: Integer; // @offset $08
    KeyCount: Integer; // @offset $0C
  end;
  TKeyHeader3DS = record // @size $1C
    Time: Integer; // @offset $00
    RFlags: Word; // @offset $04
    Tension: Single; // @offset $08
    Continuity: Single; // @offset $0C
    Bias: Single; // @offset $10
    EaseTo: Single; // @offset $14
    EaseFrom: Single; // @offset $18
  end;
  TChunk3DS = record // @size $18
    Tag: Word; // @offset $00
    Size: Cardinal; // @offset $04
    Position: Cardinal; // @offset $08
    Data: Pointer; // @offset $0C
    Sibling: PChunk3DS; // @offset $10
    Children: PChunk3DS; // @offset $14
  end;
  TDBType3DS = (dbUnknown, dbMeshFile, dbProjectFile, dbMaterialFile); // @size $04
  TDumpLevel = (dlTerseDump, dlMediumDump, dlMaximumDump); // @size $04
  TReleaseLevel = (rlRelease1, rlRelease2, rlRelease3, rlReleaseNotKnown); // @size $04
  TFace3DS = packed record // @size $08
    case Boolean of
      True: (V1: Word; { @offset $00 } V2: Word; { @offset $02 } V3: Word; { @offset $04 } Flag: Word { @offset $06 });
      False: (FaceRec: array[0..3] of Word { @offset $00 });
  end;
  TTexVert3DS = record // @size $08
    U: Single; // @offset $00
    V: Single; // @offset $04
  end;
  TKFKeyInfo3DS = record // @size $08
    Length: Integer; // @offset $00
    CurFrame: Integer; // @offset $04
  end;
  TKFSegment3DS = record // @size $0C
    Use: Boolean; // @offset $00
    SegBegin: Integer; // @offset $04
    SegEnd: Integer; // @offset $08
  end;
  TKFSets3DS = record // @size $14
    Anim: TKFKeyInfo3DS; // @offset $00
    Seg: TKFSegment3DS; // @offset $08
  end;
  { Component record sizes for native signatures. Full field declarations are in the vendor unit. }
  TAtmosphere3DS = record // @size $58
  end;
  TBackground3DS = record // @size $3C
  end;
  TMeshSet3DS = record // @size $30
  end;
  TViewport3DS = record // @size $38
  end;
  TCamera3DS = record // @size $30
  end;
  TChunkList3DS = record // @size $8
  end;
  TKFAmbient3DS = record // @size $14
  end;
  TKFCamera3DS = record // @size $54
  end;
  TKFMesh3DS = record // @size $84
  end;
  TKFOmni3DS = record // @size $2C
  end;
  TKFSpot3DS = record // @size $74
  end;
  TLight3DS = record // @size $38
  end;
  TMaterial3DS = record // @size $7E4
  end;
  TMesh3DS = record // @size $F0
  end;
  TBitmap3DS = record // @size $78
  end;
  TDatabase3DS = record // @size $14
  end;
  PCamera3DS = ^TCamera3DS;
  PChunkList3DS = ^TChunkList3DS;
  PKFAmbient3DS = ^TKFAmbient3DS;
  PKFCamera3DS = ^TKFCamera3DS;
  PKFMesh3DS = ^TKFMesh3DS;
  PKFOmni3DS = ^TKFOmni3DS;
  PKFSpot3DS = ^TKFSpot3DS;
  PLight3DS = ^TLight3DS;
  PMaterial3DS = ^TMaterial3DS;
  PMesh3DS = ^TMesh3DS;

implementation
end.
