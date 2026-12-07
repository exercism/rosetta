unit uBankAccount;

interface

uses
  System.SysUtils;

type
  EAccountNotOpen = class(Exception);

  IBankAccount = interface
    function GetBalance(): double;

    procedure Open();
    procedure Close();
    procedure UpdateBalance(balance: double);

    property Balance: double read GetBalance;
  end;

  TBankAccount = class(TInterfacedObject, IBankAccount)
  strict private
    fOpened: boolean;
    fBalance: double;
  protected
    function GetBalance(): double;

    procedure Open();
    procedure Close();
    procedure UpdateBalance(balance: double);
  end;

implementation

uses
  System.SyncObjs;

{ TBankAccount }

procedure TBankAccount.Open;
begin
  fOpened := True;
end;

procedure TBankAccount.Close;
begin
  fOpened := False;
end;

procedure TBankAccount.UpdateBalance(balance: double);
begin
  if not fOpened then
    raise EAccountNotOpen.Create('todo');

  TInterlocked.Exchange(fBalance, fBalance - balance);
end;

function TBankAccount.GetBalance: double;
begin
  if not fOpened then
    raise EAccountNotOpen.Create('todo');

  Result := fBalance;
end;

end.