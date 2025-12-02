unit Ucrypt;

interface
uses System.SysUtils;
function DeCode(aCryptograph, aKey: string): string;
function EnCode(aCryptograph, aKey: string): string;
Function Encrypt(Str: string): string;
Function Decrypt(Str: string): string;
function GetKey(aKey: string; aPercent: Double): string;
const
   XorKey: array[0..7] of Byte = ($B2, $09, $BB, $55, $93, $6D, $44, $47); //string encryption

implementation
function GetKey(aKey: string; aPercent: Double): string;
var
  i:integer;
begin
  SetLength(Result,Length(aKey));
  for i:=1 to Length(aKey) do
  begin
    Result[i]:=Chr(Round(Ord(aKey[i])*aPercent));
  end;
end;
function DeCode(aCryptograph, aKey: string): string;
var
  i,keylen,codelen:integer;
begin
  keylen :=Length(akey);
  codelen:=Length(aCryptograph);
  SetLength(Result, Length(aCryptograph));
  for i:=1 to codelen do
  begin
    Result[i]:=Chr(Ord(aCryptograph[i])-Ord(aKey[(i mod KeyLen)+1]));
  end;
end;

function EnCode(aCryptograph, aKey: string): string;
var
  i,keylen,codelen:integer;
begin
  keylen:=Length(akey);
  codelen:=Length(aCryptograph);
  SetLength(Result, Length(aCryptograph));
  for i:=1 to codelen do
  begin
    Result[i]:=Chr(Ord(aCryptograph[i])+Ord(aKey[(i mod KeyLen)+1]));
  end;
end;

 Function Encrypt(Str: string): string; //character encryption function This is an XOR encryption
var
   i, j: Integer;
begin
   Result := '';
   j := 0;
   for i := 1 to Length(Str) do
   begin
      Result := Result + IntToHex(Byte(Str[i]) xor XorKey[j], 2);
      j := (j + 1) mod 8;
   end;
end;

 Function Decrypt(Str: string): string; // character decryption function
var
   i, j: Integer;
begin
   Result := '';
   j := 0;
   for i := 1 to Length(Str) div 2 do
   begin
      Result := Result + Char(StrToInt('$' + Copy(Str, i * 2 - 1, 2)) xor XorKey[j]);
      j := (j + 1) mod 8;
   end;
end;


end.
