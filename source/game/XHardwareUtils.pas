unit XHardwareUtils;

interface

type
  POWER_INFORMATION_LEVEL = (SystemPowerPolicyAc, SystemPowerPolicyDc, VerifySystemPolicyAc,
    VerifySystemPolicyDc, SystemPowerCapabilities, SystemBatteryState, SystemPowerStateHandler,
    ProcessorStateHandler, SystemPowerPolicyCurrent, AdministratorPowerPolicy, SystemReserveHiberFile,
    ProcessorInformation, SystemPowerInformation, ProcessorStateHandler2, LastWakeTime, LastSleepTime,
    SystemExecutionState, SystemPowerStateNotifyHandler, ProcessorPowerPolicyAc,
    ProcessorPowerPolicyDc, VerifyProcessorPowerPolicyAc, VerifyProcessorPowerPolicyDc,
    ProcessorPowerPolicyCurrent, SystemPowerStateLogging, SystemPowerLoggingEntry); // @size $01
  PROCESSOR_POWER_INFORMATION = record // @size $18
    Number: Cardinal; // @offset $00
    MaxMhz: Cardinal; // @offset $04
    CurrentMhz: Cardinal; // @offset $08
    MhzLimit: Cardinal; // @offset $0C
    MaxIdleState: Cardinal; // @offset $10
    CurrentIdleState: Cardinal; // @offset $14
  end;

  PPROCESSOR_POWER_INFORMATION = ^PROCESSOR_POWER_INFORMATION;
  _MEMORYSTATUSEX = record // @size $40
    Length: Cardinal; // @offset $00
    MemoryLoad: Cardinal; // @offset $04
    TotalPhys: Int64; // @offset $08
    AvailPhys: Int64; // @offset $10
    TotalPageFile: Int64; // @offset $18
    AvailPageFile: Int64; // @offset $20
    TotalVirtual: Int64; // @offset $28
    AvailVirtual: Int64; // @offset $30
    AvailExtendedVirtual: Int64; // @offset $38
  end;
  PMemoryStatusEx = ^_MEMORYSTATUSEX;

{$IFNDEF LINUX}
var
  QueryExtendedMemoryStatus: function(var Status: _MEMORYSTATUSEX): LongBool; stdcall; // @addr $904458

{$ENDIF}

function GetHardwareCPUNumCores: Cardinal; // @unbound
function GetHardwareCPUNumLogProc: Cardinal; // @addr $6079C0
procedure GetHardwareCPUInfo(var Vendor: AnsiString; var MMX, SSE, SSE2, SSE3, SSE4,
  HTT, AMDMMX, AMD3DNow, AMD3DNow2: Boolean;
  var LogicalProcessors, Cores, MaxMhz, CurrentMhz: Cardinal); // @addr $607A04
procedure GetHardwareRAMInfo(var TotalPhys, AvailPhys, TotalVirtual, AvailVirtual: Int64); // @addr $607B60

{$IFNDEF LINUX}
function CallNtPowerInformation(Level: POWER_INFORMATION_LEVEL; Input: Pointer; InputSize: Cardinal;
  Output: Pointer; OutputSize: Cardinal): Integer; stdcall;
  external 'PowrProf.dll' name 'CallNtPowerInformation'; // @addr $6079B8
{$ENDIF}

implementation

uses SysUtils, {$IFDEF LINUX}Linux{$ELSE}Windows{$ENDIF};

// @unit-initialization $607C50
// @unit-finalization $607C20

{$IFDEF LINUX}
function LibcSysInfo(Info: PSysInfo): LongInt; cdecl; external 'c' name 'sysinfo';
{$ENDIF}

function GetHardwareCPUNumCores: Cardinal;
var
  HasHTT: Boolean;
  Topology, ExtendedFeatures, Features: Cardinal;
begin
  asm
    pushad
    mov eax, 1
    cpuid
    mov Features, edx
    mov ExtendedFeatures, ecx
    popad
  end;
  HasHTT := (Features and $10000000) <> 0;
  if HasHTT then
  begin
    asm
      pushad
      mov eax, 4
      cpuid
      mov Topology, ebx
      popad
    end;
    Result := ((Topology and $FC000000) shr 26) + 1;
  end
  else Result := 0;
end;

{ @routine $6079C0 GetHardwareCPUNumLogProc }
function GetHardwareCPUNumLogProc: Cardinal;
var
  HasHTT: Boolean;
  Topology, ExtendedFeatures, Features, LogicalProcessors: Cardinal;
begin
  LogicalProcessors := 0;
  asm
    pushad
    mov eax, 1
    cpuid
    mov Features, edx
    mov ExtendedFeatures, ecx
    popad
  end;
  HasHTT := (Features and $10000000) <> 0;
  if HasHTT then
  begin
    asm
      pushad
      mov eax, 1
      cpuid
      mov Topology, ebx
      popad
    end;
    LogicalProcessors := (Topology and $00FF0000) shr 16;
  end;
  Result := LogicalProcessors;
end;
{ @end $6079C0 }

{ @routine $607A04 GetHardwareCPUInfo }
procedure GetHardwareCPUInfo(var Vendor: AnsiString; var MMX, SSE, SSE2, SSE3, SSE4,
  HTT, AMDMMX, AMD3DNow, AMD3DNow2: Boolean;
  var LogicalProcessors, Cores, MaxMhz, CurrentMhz: Cardinal);
var
  VendorCharacters: array[0..11] of Char;
  UnreferencedCPURegister, Topology, ExtendedFeatures, Features: Cardinal;
  PowerInfo: PROCESSOR_POWER_INFORMATION;
begin
  asm
    pushad
    mov eax, 0
    cpuid
    mov dword ptr [VendorCharacters], ebx
    mov dword ptr [VendorCharacters+4], edx
    mov dword ptr [VendorCharacters+8], ecx
    popad
  end;
  Vendor := Trim(VendorCharacters);
  asm
    pushad
    mov eax, 1
    cpuid
    mov Features, edx
    mov ExtendedFeatures, ecx
    popad
  end;
  MMX := (Features and $00800000) <> 0;
  SSE := (Features and $02000000) <> 0;
  SSE2 := (Features and $04000000) <> 0;
  SSE3 := (ExtendedFeatures and $00000001) <> 0;
  SSE4 := (ExtendedFeatures and $00000200) <> 0;
  HTT := (Features and $10000000) <> 0;
  if HTT then
  begin
    asm
      pushad
      mov eax, 1
      cpuid
      mov Topology, ebx
      popad
    end;
    LogicalProcessors := (Topology and $00FF0000) shr 16;
    asm
      pushad
      mov eax, 4
      cpuid
      mov Topology, ebx
      popad
    end;
    Cores := ((Topology and $FC000000) shr 26) + 1;
  end;
  asm
    pushad
    mov eax, $80000001
    cpuid
    mov Features, edx
    popad
  end;
  AMDMMX := (Features and $00400000) <> 0;
  AMD3DNow := (Features and $40000000) <> 0;
  AMD3DNow2 := (Features and $80000000) <> 0;
  {$IFNDEF LINUX}
  CallNtPowerInformation(ProcessorInformation, nil, 0, @PowerInfo, SizeOf(PowerInfo));
  MaxMhz := PowerInfo.MaxMhz;
  CurrentMhz := PowerInfo.CurrentMhz;
  {$ENDIF}
end;
{ @end $607A04 }

{ @routine $607B60 GetHardwareRAMInfo }
procedure GetHardwareRAMInfo(var TotalPhys, AvailPhys, TotalVirtual, AvailVirtual: Int64);
var
  UnreferencedStatus: LongInt;
  {$IFDEF LINUX}
  Info: TSysInfo;
  {$ELSE}
  Basic: TMemoryStatus;
  ExtStatus: _MEMORYSTATUSEX;
  {$ENDIF}
begin
  try
    {$IFDEF LINUX}
    LibcSysInfo(@Info);
    TotalPhys := Cardinal(Info.totalram * Info.mem_unit);
    AvailPhys := Cardinal(Info.freeram * Info.mem_unit);
    TotalVirtual := Cardinal(Info.totalswap * Info.mem_unit);
    AvailVirtual := Cardinal(Info.freeswap * Info.mem_unit);
    {$ELSE}
    if Assigned(QueryExtendedMemoryStatus) then
    begin
      ExtStatus.Length := SizeOf(ExtStatus);
      QueryExtendedMemoryStatus(ExtStatus);
      TotalPhys := ExtStatus.TotalPhys;
      AvailPhys := ExtStatus.AvailPhys;
      TotalVirtual := ExtStatus.TotalVirtual;
      AvailVirtual := ExtStatus.AvailVirtual;
    end
    else
    begin
      Basic.dwLength := SizeOf(Basic);
      GlobalMemoryStatus(Basic);
      TotalPhys := Basic.dwTotalPhys;
      AvailPhys := Basic.dwAvailPhys;
      TotalVirtual := Basic.dwTotalVirtual;
      AvailVirtual := Basic.dwAvailVirtual;
    end;
    {$ENDIF}
  except
  end;
end;
{ @end $607B60 }

initialization
  {$IFNDEF LINUX}
  @QueryExtendedMemoryStatus := GetProcAddress(GetModuleHandle('kernel32.dll'), 'GlobalMemoryStatusEx');
  {$ENDIF}
end.
