unit uBankAccount;

interface
uses System.Sysutils, System.SyncObjs;

type
  IBankAccount = interface(IInvokable)
    ['{B412CB96-F6DC-4380-919B-826B1D6A2471}']
    procedure Open;
    procedure Close;
    function GetBalance:double;
//    procedure SetBalance(Value: double);
    procedure UpdateBalance(Value: double);
    property Balance:double read GetBalance;
  end;

  TBankAccount = class(TInterfacedObject, IBankAccount)
    private
      FBalance:double;
      FIsOpen:boolean;
      FRaceCS: TCriticalSection;
      function GetBalance:double;
      procedure UpdateBalance(Value: double);
    public
      constructor Create;
      destructor Destroy; override;
      procedure Open;
      procedure Close;
      property Balance:double read GetBalance;
  end;

  EAccountNotOpen = class(Exception)

  end;

implementation

constructor TBankAccount.Create;
begin
  inherited Create;
  FIsOpen := false;
  FBalance := 0;
  FRaceCS := TCriticalSection.Create;
end;

function TBankAccount.GetBalance:double;
begin
  if (FIsOpen) then
    result := FBalance
  else
    raise EAccountNotOpen.Create('Account is closed');
end;

procedure TBankAccount.UpdateBalance(Value: Double);
begin
  FRaceCS.Enter;
  try
    FBalance := FBalance + Value;
  finally
    FRaceCS.Leave;
  end;
end;

procedure TBankAccount.Open;
begin
  FBalance := 0;
  FIsOpen := True;
end;

procedure TBankAccount.Close;
begin
  FIsOpen := False;
end;

destructor TBankAccount.Destroy;
begin
  FRaceCS.Free;
  inherited Destroy;
end;

end.