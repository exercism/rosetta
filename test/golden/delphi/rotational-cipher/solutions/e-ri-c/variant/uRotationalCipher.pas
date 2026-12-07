Unit uRotationalCipher;

interface

Type
  RotationalCipher = class
    private
    public
      class function rotate(sCode : String; iRot : Integer) : String;
  end;

implementation

class function RotationalCipher.rotate(sCode : String; iRot : Integer) : String;
var i, iBegin, iAlphabet : Integer;
begin

  for i := Low(sCode) to High(sCode) do
  begin
    iAlphabet := 1;

    case sCode[i] of
      'a'..'z': iBegin := ord('a');
      'A'..'Z': iBegin := ord('A') ;
      else  // not a letter
      begin
        iBegin := ord(sCode[i]);  // symbol will be left unchanged
        iAlphabet :=0;            // ignore iRot value
      end;
    end;

    if (iRot < 0) then iBegin := iBegin + 26; // go backward from the end of the alphabet

    sCode[i] := char( iBegin - (((ord(sCode[i]) - iBegin) + iRot*iAlphabet) mod 26) );
  end;

  result := sCode;
end;

End.
