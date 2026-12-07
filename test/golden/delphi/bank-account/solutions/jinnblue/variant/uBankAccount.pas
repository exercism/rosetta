unit uBankAccount;

interface

uses
  System.SysUtils, System.SyncObjs;

type
  IBankAccount = interface
    ['{E2FF7DA9-FB79-4DD5-AAEF-83EB39249EEF}']
    procedure Open();
    procedure Close();
    procedure UpdateBalance(const avValue: Currency);
    function Balance(): Currency;
  end;

  TBankAccount = class(TInterfacedObject, IBankAccount)
  private
    FBalance: Currency;
    FIsOpen: Boolean;
    FLock: TCriticalSection;
  public
    constructor Create();
    destructor Destroy; override;
    
    procedure UpdateBalance(const avValue: Currency);
    procedure Open(); 
    procedure Close();
    function Balance(): Currency; 
  end;

  EAccountNotOpen = class(Exception);

implementation


{ TBankAccount }
constructor TBankAccount.Create;
begin
  FIsOpen := False;
  FLock := TCriticalSection.Create;
end;

destructor TBankAccount.Destroy;
begin
  FLock.Free;
  inherited;
end;

procedure TBankAccount.Open;
begin
  FLock.Enter;
  try
    FIsOpen := True;
    FBalance := 0;
  finally
    FLock.Leave;
  end;
end;

procedure TBankAccount.Close;
begin
  FLock.Enter;
  try
    FIsOpen := False;
  finally
    FLock.Leave;
  end;
end;
 
function TBankAccount.Balance: Currency;
begin
  if not FIsOpen then
  begin
    raise EAccountNotOpen.Create('Error');
  end;

  FLock.Enter;
  try
    Result := FBalance;
  finally
    FLock.Leave;
  end;
end;

procedure TBankAccount.UpdateBalance(const avValue: Currency);
begin
  if not FIsOpen then
  begin
    raise EAccountNotOpen.Create('Error');
  end;

  FLock.Enter;
  try
    FBalance := FBalance - avValue;
  finally
    FLock.Leave;
  end;
end;

end.