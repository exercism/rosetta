unit uCircularBuffer;

interface

uses
  Generics.Collections;

type
  ICircularBuffer<T> = interface
    procedure Write(Data: T);
    procedure OverWrite(Data: T);
    function Read: T;
    procedure Clear;
  end;

  TCircularBuffer<T> = class(TInterfacedObject, ICircularBuffer<T>)
  private
    Buffer: TQueue<T>;
  public
    procedure Write(Data: T);
    procedure OverWrite(Data: T);
    function Read: T;
    procedure Clear;
    constructor Create(BufferSize: Integer);
  end;

implementation

uses
  SysUtils;

{ TCircularBuffer<T> }

procedure TCircularBuffer<T>.Clear;
begin
  Buffer.Clear;
end;

constructor TCircularBuffer<T>.Create(BufferSize: Integer);
begin
  Buffer := TQueue<T>.Create;
  Buffer.Capacity := BufferSize;
end;

procedure TCircularBuffer<T>.OverWrite(Data: T);
begin
  if Buffer.Count <> Buffer.Capacity then
    Buffer.Dequeue;

  Buffer.Enqueue(Data);
end;

function TCircularBuffer<T>.Read: T;
begin
  if (Buffer.Count = 0) then
    raise EInvalidOpException.Create('Buffer Empty; Unable to Read from Buffer.');

  Result := Buffer.Dequeue;
end;

procedure TCircularBuffer<T>.Write(Data: T);
begin
  if (Buffer.Count = Buffer.Capacity) then
    raise EInvalidOpException.Create('Buffer Full; Unable to Write to Buffer.');

  Buffer.Enqueue(Data);
end;

end.
