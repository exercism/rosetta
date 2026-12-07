unit uCircularBuffer;

interface

uses System.Generics.Collections, System.SysUtils;

type

  ICircularBuffer<T> = interface
  ['{CC40AF14-01D8-4470-8CCD-54560F647F1A}']
    function Read : T;
    procedure Write(Ainp : T);
    procedure OverWrite(Ainp : T);
    procedure Clear;
  end;

  TCircularBuffer<T> = class(TInterfacedObject, ICircularBuffer<T>)
  private
    FCapacity : integer;
    FBuf : TQueue<T>;
  public
    constructor Create(ALength : integer);
    destructor Destroy; override;
    function Read : T;
    procedure Write(Ainp : T);
    procedure OverWrite(Ainp : T);
    procedure Clear;
  end;

implementation

{ TCircularBuffer<T> }

procedure TCircularBuffer<T>.Clear;
begin
  if FBuf.Count > 0 then Read;
end;

constructor TCircularBuffer<T>.Create(ALength : integer);
begin
  Inherited Create;
  FCapacity := ALength;
  FBuf := TQueue<T>.Create;
end;

destructor TCircularBuffer<T>.Destroy;
begin
  FBuf.Free;
  inherited;
end;

procedure TCircularBuffer<T>.OverWrite(Ainp : T);
begin
  if FBuf.Count = FCapacity then
  begin
    FBuf.Dequeue;
    FBuf.Enqueue(Ainp);
  end
  else
    Write(Ainp);
end;

function TCircularBuffer<T>.Read: T;
begin
  try
    Result := FBuf.Dequeue;
  except
    on e : EListError do raise EInvalidOpException.Create('Attempt to read from empty buffer');
  end;
end;

procedure TCircularBuffer<T>.Write(Ainp : T);
begin
  if FBuf.Count <> FCapacity then
    raise EInvalidOpException.Create('Attempt to write to full buffer');
  FBuf.Enqueue(Ainp);
end;

end.
