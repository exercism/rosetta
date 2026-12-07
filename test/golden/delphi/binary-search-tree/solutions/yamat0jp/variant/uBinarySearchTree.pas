unit uBinarySearchTree;

interface

type
  TBinarySearchTree = class
  private
    FRight: TBinarySearchTree;
    FLeft: TBinarySearchTree;
    FData: Char;
  protected
    procedure Add(ATop: TBinarySearchTree; data: Char);
    function Gather(ATop: TBinarySearchTree): TArray<string>;
  public
    constructor Create(const digits: array of Char); overload;
    destructor Destroy; override;
    function SortedData: TArray<string>;
    property data: Char read FData write FData;
    property Left: TBinarySearchTree read FLeft write FLeft;
    property Right: TBinarySearchTree read FRight write FRight;
  end;

implementation

{ TBinarySearchTree }

procedure TBinarySearchTree.Add(ATop: TBinarySearchTree; data: Char);
begin
  if Ord(data) <= Ord(ATop.data) then
  begin
    if ATop.Left = nil then
    begin
      ATop.Left := TBinarySearchTree.Create;
      ATop.Left.data := data;
    end
    else
      ATop.Add(ATop.Left, data);
  end
  else
  begin
    if ATop.Right = nil then
    begin
      ATop.Right := TBinarySearchTree.Create;
      ATop.Right.data := data;
    end
    else
      ATop.Add(ATop.Right, data);
  end;
end;

constructor TBinarySearchTree.Create(const digits: array of Char);
begin
  inherited Create;
  FData := digits[0];
  for var i := 1 to High(digits) do
    Add(Self, digits[i]);
end;

destructor TBinarySearchTree.Destroy;
begin
  FLeft.Free;
  FRight.Free;
  inherited;
end;

function TBinarySearchTree.Gather(ATop: TBinarySearchTree): TArray<string>;
begin
  result := [ATop.data];
  if Assigned(ATop.Left) then
    result := Gather(ATop.Left) + result;
  if Assigned(ATop.Right) then
    result := result - Gather(ATop.Right)
end;

function TBinarySearchTree.SortedData: TArray<string>;
begin
  result := Gather(Self);
end;

end.
