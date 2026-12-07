unit uCircularBuffer;

interface
uses System.Sysutils;

type
  ICircularBuffer<T> = interface(IInvokable)
    procedure Write(aValue: T);
    procedure OverWrite(aValue: T);
    function Read: T;
    procedure Clear;
  end;

  TCircularBuffer<T> = class(TInterfacedObject, ICircularBuffer<T>)
  private
    FBuffer: array of T;
    FSize: integer;
    FHead: integer;
    FTail: integer;
    FCount: integer;
  public
    procedure Write(aValue: T);
    procedure OverWrite(aValue: T);
    function Read: T;
    procedure Clear;
    constructor Create(aSize:integer);
  end;

  EInvalidOpException = class(Exception);

implementation

constructor TCircularBuffer<T>.create(aSize: integer);
begin
  inherited Create;
  SetLength(FBuffer, aSize);
  FSize := aSize;
  Clear;
end;

procedure TCircularBuffer<T>.Write(aValue: T);
begin
  if (FCount = FSize) then
    raise EInvalidOpException.Create('Buffer is full');
  FBuffer[FTail] := aValue;
  FTail := (FTail + 1) mod FSize;
  Inc(FCount);
end;

function TCircularBuffer<T>.Read: T;
begin
  if (FCount = 0) then
    raise EInvalidOpException.Create('Buffer is empty');
  Result := FBuffer[FHead];
  FHead := (FHead + 1) mod FSize;
  Dec(FCount);
end;

procedure TCircularBuffer<T>.Clear;
begin
  FHead := 0;
  FTail := 0;
  FCount := 0;
end;

procedure TCircularBuffer<T>.OverWrite(aValue: T);
begin
  if (FCount = FSize) then
    Read;
  Write(aValue);
end;


end.