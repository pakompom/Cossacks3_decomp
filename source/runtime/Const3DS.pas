unit const3ds;

interface

uses Types3DS;

const
  DefPoint3DS: TPoint3DS = (X: 0; Y: 0; Z: 0); // @addr $8F6190 @indirect $8FCCB8
  DefTrackHeader3DS: TTrackHeader3DS = (Flags: 0; nu1: 0; nu2: 0; KeyCount: 1); // @addr $8F61AC @indirect $8FCCB4
  DefKeyHeader3DS: TKeyHeader3DS = (Time: 0; RFlags: 0; Tension: 0; Continuity: 0; Bias: 0; EaseTo: 0; EaseFrom: 0); // @addr $8F61BC @indirect $8FC1B4

  DefObjMat3DS: TObjMat3DS = (Name: ''; NFaces: 0; FaceIndex: nil); // @addr $8F61D8

implementation
// @unit-initialization $547A34
// @unit-finalization $5479F4
initialization
end.
