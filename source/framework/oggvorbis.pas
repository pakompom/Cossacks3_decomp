unit oggvorbis;

// See the MPL 1.1 binding by Matthijs Laan in vendor/glscene-audio/oggvorbis.pas.
interface

type
  p_int = ^Integer;

  // Each 32-bit array can hold MaxInt div 4 entries.
  p_int_array = ^t_int_array;
  t_int_array = array[0..$1FFFFFFE] of Integer;
  p_pchar_array = ^t_pchar_array;
  t_pchar_array = array[0..$1FFFFFFE] of PChar;
  p_float_array = ^t_float_array;
  t_float_array = array[0..$1FFFFFFE] of Single;
  p_float_p_float_array = ^t_float_p_float_array;
  t_float_p_float_array = array[0..$1FFFFFFE] of p_float_array;

  oggpack_buffer = record // @size $14
    endbyte: Integer; // @offset $00
    endbit: Integer; // @offset $04
    buffer: PChar; // @offset $08
    ptr: PChar; // @offset $0C
    storage: Integer; // @offset $10
  end;

  ogg_sync_state = record // @size $1C
    data: PChar; // @offset $00
    storage: Integer; // @offset $04
    fill: Integer; // @offset $08
    returned: Integer; // @offset $0C
    unsynced: Integer; // @offset $10
    headerbytes: Integer; // @offset $14
    bodybytes: Integer; // @offset $18
  end;

  ogg_stream_state = record // @size $168
    body_data: PChar; // @offset $00
    body_storage: Integer; // @offset $04
    body_fill: Integer; // @offset $08
    body_returned: Integer; // @offset $0C
    lacing_vals: p_int_array; // @offset $10
    granule_vals: Pointer; // @offset $14
    lacing_storage: Integer; // @offset $18
    lacing_fill: Integer; // @offset $1C
    lacing_packet: Integer; // @offset $20
    lacing_returned: Integer; // @offset $24
    header: array[0..282] of Char; // @offset $28
    header_fill: Integer; // @offset $144
    e_o_s: Integer; // @offset $148
    b_o_s: Integer; // @offset $14C
    serialno: Integer; // @offset $150
    pageno: Integer; // @offset $154
    packetno: Int64; // @offset $158
    granulepos: Int64; // @offset $160
  end;

  p_vorbis_info = ^vorbis_info;
  vorbis_info = record // @size $20
    version: Integer; // @offset $00
    channels: Integer; // @offset $04
    rate: Integer; // @offset $08
    bitrate_upper: Integer; // @offset $0C
    bitrate_nominal: Integer; // @offset $10
    bitrate_lower: Integer; // @offset $14
    bitrate_window: Integer; // @offset $18
    codec_setup: Pointer; // @offset $1C
  end;

  p_vorbis_comment = ^vorbis_comment;
  vorbis_comment = record // @size $10
    user_comments: p_pchar_array; // @offset $00
    comment_lengths: p_int_array; // @offset $04
    comments: Integer; // @offset $08
    vendor: PChar; // @offset $0C
  end;

  p_vorbis_dsp_state = ^vorbis_dsp_state;
  vorbis_dsp_state = record // @size $70
    analysisp: Integer; // @offset $00
    vi: p_vorbis_info; // @offset $04
    pcm: p_float_p_float_array; // @offset $08
    pcmret: p_float_p_float_array; // @offset $0C
    pcm_storage: Integer; // @offset $10
    pcm_current: Integer; // @offset $14
    pcm_returned: Integer; // @offset $18
    preextrapolate: Integer; // @offset $1C
    eofflag: Integer; // @offset $20
    lW: Integer; // @offset $24
    W: Integer; // @offset $28
    nW: Integer; // @offset $2C
    centerW: Integer; // @offset $30
    granulepos: Int64; // @offset $38
    sequence: Int64; // @offset $40
    glue_bits: Int64; // @offset $48
    time_bits: Int64; // @offset $50
    floor_bits: Int64; // @offset $58
    res_bits: Int64; // @offset $60
    backend_state: Pointer; // @offset $68
  end;

  p_alloc_chain = ^alloc_chain;
  alloc_chain = record // @size $08
    ptr: Pointer; // @offset $00
    next: p_alloc_chain; // @offset $04
  end;

  vorbis_block = record // @size $70
    pcm: p_float_p_float_array; // @offset $00
    opb: oggpack_buffer; // @offset $04
    lW: Integer; // @offset $18
    W: Integer; // @offset $1C
    nW: Integer; // @offset $20
    pcmend: Integer; // @offset $24
    mode: Integer; // @offset $28
    eofflag: Integer; // @offset $2C
    granulepos: Int64; // @offset $30
    sequence: Int64; // @offset $38
    vd: p_vorbis_dsp_state; // @offset $40
    localstore: Pointer; // @offset $44
    localtop: Integer; // @offset $48
    localalloc: Integer; // @offset $4C
    totaluse: Integer; // @offset $50
    reap: p_alloc_chain; // @offset $54
    glue_bits: Integer; // @offset $58
    time_bits: Integer; // @offset $5C
    floor_bits: Integer; // @offset $60
    res_bits: Integer; // @offset $64
    internal: Pointer; // @offset $68
  end;

  read_func_t = function(var ptr; size, nmemb: Cardinal; const datasource): Cardinal; cdecl;
  seek_func_t = function(const datasource; offset: Int64; whence: Integer): Integer; cdecl;
  close_func_t = function(const datasource): Integer; cdecl;
  tell_func_t = function(const datasource): Integer; cdecl;

  ov_callbacks = record // @size $10
    read_func: read_func_t; // @offset $00
    seek_func: seek_func_t; // @offset $04
    close_func: close_func_t; // @offset $08
    tell_func: tell_func_t; // @offset $0C
  end;

  OggVorbis_File = record // @size $2D0
    datasource: Pointer; // @offset $00
    seekable: Integer; // @offset $04
    offset: Int64; // @offset $08
    end_v: Int64; // @offset $10
    oy: ogg_sync_state; // @offset $18
    links: Integer; // @offset $34
    offsets: Pointer; // @offset $38
    dataoffsets: Pointer; // @offset $3C
    serialnos: Pointer; // @offset $40
    pcmlengths: Pointer; // @offset $44
    vi: p_vorbis_info; // @offset $48
    vc: p_vorbis_comment; // @offset $4C
    pcm_offset: Int64; // @offset $50
    ready_state: Integer; // @offset $58
    current_serialno: Integer; // @offset $5C
    current_link: Integer; // @offset $60
    bittrack: Double; // @offset $68
    samptrack: Double; // @offset $70
    os: ogg_stream_state; // @offset $78
    vd: vorbis_dsp_state; // @offset $1E0
    vb: vorbis_block; // @offset $250
    callbacks: ov_callbacks; // @offset $2C0
  end;

  TOvOpenCallbacksProc = function(const DataSource; var OggFile: OggVorbis_File; Initial: PChar;
    InitialSize: Integer; Callbacks: ov_callbacks): Integer; cdecl;
  TOvClearProc = function(var OggFile: OggVorbis_File): Integer; cdecl;
  TOvInfoProc = function(var OggFile: OggVorbis_File; Link: Integer): p_vorbis_info; cdecl;
  TOvCommentProc = function(var OggFile: OggVorbis_File; Link: Integer): p_vorbis_comment; cdecl;
  TOvPCMTotalProc = function(var OggFile: OggVorbis_File; Link: Integer): Int64; cdecl;
  TOvRawSeekProc = function(var OggFile: OggVorbis_File; Position: Integer): Integer; cdecl;
  TOvReadProc = function(var OggFile: OggVorbis_File; const Dest; Length, BigEndian,
    WordSize, Signed: Integer; Bitstream: p_int): Integer; cdecl;


var
  ov_clear: TOvClearProc; // @addr $9037BC @indirect $8FC574
  ov_open_callbacks: TOvOpenCallbacksProc; // @addr $9037C0 @indirect $8FBC58
  ov_pcm_total: TOvPCMTotalProc; // @addr $9037E4 @indirect $8FC2BC
  ov_raw_seek: TOvRawSeekProc; // @addr $9037EC @indirect $8FBA64
  ov_info: TOvInfoProc; // @addr $90380C @indirect $8FC41C
  ov_comment: TOvCommentProc; // @addr $903810 @indirect $8FBA00
  ov_read: TOvReadProc; // @addr $903814 @indirect $8FC678
  ops_callbacks: ov_callbacks; // @addr $903818 @indirect $8FC218


function InitOggVorbis: Boolean; // @addr $5706AC
procedure FreeOggVorbis; // @addr $570790
function IsOggVorbisLoaded: Boolean; // @addr $5707AC

implementation
end.
