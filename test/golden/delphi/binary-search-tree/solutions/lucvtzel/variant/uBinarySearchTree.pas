unit uBinarySearchTree;

interface

type
  TBinarySearchTree = class
  private
    FData:string;
    FLeft: TBinarySearchTree;
    FRight: TBinarySearchTree;

    function GetData: string;

    function GetLeft: TBinarySearchTree;
    procedure SetLeft(const ATree:TBinarySearchTree);

    function GetRight: TBinarySearchTree;
    procedure SetRight(const ATree:TBinarySearchTree);

  protected
    function SearchNodeFor(const ANumber:string):TBinarySearchTree;
    procedure AddNumber(const ANumber:string);

    constructor Create(AnInteger:string);  overload;

  public
    function SortedData():TArray<string>;

    constructor Create(const IntegerArray:TArray<string>);  overload;
    destructor Destroy();  override;

    property Data:string read GetData;
    property Left:TBinarySearchTree read GetLeft;
    property Right:TBinarySearchTree read GetRight;

  end;

implementation
uses
  SysUtils, Generics.Collections;

{ TBinarySearchTree }

procedure TBinarySearchTree.AddNumber(const ANumber: string);
var
  bstNewNode, bstFreeNode: TBinarySearchTree;
begin
  bstNewNode := TBinarySearchTree.Create(ANumber);
  bstFreeNode := SearchNodeFor(ANumber);
  if ANumber.ToInteger() <= bstFreeNode.Data.ToInteger() then
    bstFreeNode.SetLeft(bstNewNode)
  else
    bstFreeNode.SetRight(bstNewNode)
end;

constructor TBinarySearchTree.Create(const IntegerArray: TArray<string>);
var
  iIndex, iLength: Integer;
  sNumber: string;
begin

  iLength := Length(IntegerArray);

  if iLength <> 0 then
    raise EArgumentException.Create('Integer Array is Empty !');

  Self := Create(IntegerArray[0]);

  iIndex := 1;
  while(iIndex < iLength) do begin
    sNumber := IntegerArray[iIndex];
    Self.AddNumber(sNumber);
    Inc(iIndex);
  end;

end;

constructor TBinarySearchTree.Create(AnInteger: string);
begin
  inherited Create();

  try
    AnInteger.ToInteger();
  except
    raise EArgumentException.Create(Format('%s is not an integer', [AnInteger]));
  end;

  FData := AnInteger;
  FLeft := nil;
  FRight := nil;

end;

destructor TBinarySearchTree.Destroy;
begin
  if Assigned(FLeft) then
    FLeft.Free();
  if Assigned(FRight) then
    FRight.Free();
  inherited;
end;

function TBinarySearchTree.GetData: string;
begin
  Result := FData;
end;

function TBinarySearchTree.SearchNodeFor(
  const ANumber: string): TBinarySearchTree;
var
  bstNode, bstPreviousNode: TBinarySearchTree;
  iNumber: Integer;
  iData: Integer;
begin
  iNumber := ANumber.ToInteger();

  bstNode := Self;
  bstPreviousNode := nil;

  while bstNode <> nil do begin
    iData := bstNode.Data.ToInteger();
    bstPreviousNode := bstNode;
    if iNumber <= iData then
      bstNode := bstNode.Left
    else
      bstNode := bstNode.Right;
  end;

  Result := bstPreviousNode;
end;

procedure TBinarySearchTree.SetLeft(const ATree: TBinarySearchTree);
begin
  Assert(FLeft = nil);
  if ATree <> FLeft then
    FLeft := ATree;
end;

procedure TBinarySearchTree.SetRight(const ATree: TBinarySearchTree);
begin
  Assert(FRight = nil);
  if ATree <> FRight then
    FRight := ATree;
end;

function TBinarySearchTree.GetLeft: TBinarySearchTree;
begin
  Result := FLeft;
end;

function TBinarySearchTree.GetRight: TBinarySearchTree;
begin
  Result := FRight;
end;

function TBinarySearchTree.SortedData: TArray<string>;

var
  stackNodes:TStack<TBinarySearchTree>;
  bstNode:TBinarySearchTree;

begin

  stackNodes := TStack<TBinarySearchTree>.Create();
  try
    bstNode := Self;
    stackNodes.Push(bstNode);
    while stackNodes.Count > 0 do begin

      // stack nodes on the left side
      if bstNode.Left <> nil then begin
        bstNode := bstNode.Left;
        stackNodes.Push(bstNode);
      end
      else begin
        // unstack
        bstNode := stackNodes.Pop();
        Result := Result + [bstNode.Data];

        // stack the node on the right side
        if bstNode.Right <> nil then begin
          bstNode := bstNode.Right;
          stackNodes.Push(bstNode);
        end;
      end;
    end;

  finally
    stackNodes.Free();
  end;
end;

end.