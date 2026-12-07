unit uBinarySearchTree;

interface

type
  TBinarySearchTree = class
    private
      FItem: String;
      FLeft: TBinarySearchTree;
      FRight: TBinarySearchTree;

      procedure AddNode(Item: string);

    public
      property Data: String read FItem;

      constructor Create(Items: array of String);

      destructor Destroy; override;

      function Left: TBinarySearchTree;
      function Right: TBinarySearchTree;
      function SortedData: TArray<String>;

  end;

implementation

{ TBinarySearchTree }

procedure TBinarySearchTree.AddNode(Item: string);
begin
  // Before we can add a node to the tree, we need to see if i goes to the
  // left or right of the current node. Items greater than the current value
  // go on the right, and the others go on the left.
  if Item <= FItem then
    // The new item is less than or equal to the current item. Do we already
    // have a subtree on the left?
    if FLeft = nil then
      // No, we need to create the subtree
      FLeft := TBinarySearchTree.Create(Item)
    else
      // Yes, we tell the left subtree to add the item to it's tree
      FLeft.AddNode(Item)
  else
    // The new item is greater than the current item. Do we already have
    // a subtree on the right?
    if FRight = nil then
      // No, we need to create the subtree
      FRight := TBinarySearchTree.Create(Item)
    else
      // Yes, we tell the right subtree to add the item to it's tree
      FRight.AddNode(Item);
end;

constructor TBinarySearchTree.Create(Items: array of String);
var
  Index: Integer;
  Item: String;
begin
  // Save the value of the first item in the root of the tree
  FItem := Items[0];

  // Initialize the left subtreeto nil, so we know it doesn't exit
  FLeft := nil;

  // Initialize the right subtree to nil, so we know it doesn't exit
  FRight := nil;

  // For all of the other items, we need to add the to the tree
  for Index := 1 to Length(Items) + 1 do
      AddNode(Items[Index]);
end;

destructor TBinarySearchTree.Destroy;
begin
  // If there is a left subtree, destroy it and set left to nil
  if FLeft <> nil then
    begin
      FLeft.Destroy;
      FLeft := nil
    end;

  // If there is a right subtree, destroy it and set left to nil
  if FRight <> nil then
    begin
      FRight.Destroy;
      FRight := nil
    end;

  inherited;
end;

function TBinarySearchTree.Left: TBinarySearchTree;
begin
  // Return the left subtree
  Result := FLeft;
end;

function TBinarySearchTree.Right: TBinarySearchTree;
begin
  // Return the right subtree
  Result := FRight;
end;

function TBinarySearchTree.SortedData: TArray<String>;
begin
  // If there is a left subtree, add recursively it's data to the result array
  if FLeft <> nil then
    Result := Result + FLeft.SortedData;

  // The item in the root goes between the left subtree and the right subtree
  Result := Result + [FItem];

  // If there is a right subtree, add recursively it's data to the result array
  if FRight <> nil then
    Result := Result + FRight.SortedData;
end;

end.
