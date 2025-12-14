program LinkedList;

type
  PNode = ^TNode;
  TNode = record
    data: Integer;
    next: PNode;
  end;
  
{head holds address of the first TNode in the sequence }
  TLinkedList = record
    head: PNode;
    size: Integer;
  end;

{ Initialize the list }
procedure InitLinkedList(var list: TLinkedList);
begin
  list.head := nil;
  list.size := 0;
end;

{ Check if list is empty }
function IsLinkedListEmpty(list: TLinkedList): Boolean;
begin
  IsLinkedListEmpty := (list.head = nil);
end;

{ Create a new node }
function CreateNode(value: Integer): PNode;
var
  newNode: PNode;
begin
  New(newNode);
  newNode^.data := value;
  newNode^.next := nil;
  CreateNode := newNode;
end;

{ Traverse and display the list }
procedure TraverseLinkedList(list: TLinkedList);
var
  current: PNode;
begin
  if IsLinkedListEmpty(list) then
  begin
    WriteLn('List is empty');
    Exit;
  end;
  
  Write('List elements: ');
  current := list.head;
  while current <> nil do
  begin
    Write(current^.data, ' ');
    current := current^.next;
  end;
  WriteLn;
end;

{ Insert at beginning }
procedure InsertAtBeginningLinkedList(var list: TLinkedList; value: Integer);
var
  newNode: PNode;
begin
  newNode := CreateNode(value);
  newNode^.next := list.head;
  list.head := newNode;
  list.size := list.size + 1;
  WriteLn('Inserted ', value, ' at beginning');
end;

{ Insert at end }
procedure InsertAtEndLinkedList(var list: TLinkedList; value: Integer);
var
  newNode, current: PNode;
begin
  newNode := CreateNode(value);
  
  if IsLinkedListEmpty(list) then
    list.head := newNode
  else
  begin
    current := list.head;
    while current^.next <> nil do
      current := current^.next;
    current^.next := newNode;
  end;
  
  list.size := list.size + 1;
  WriteLn('Inserted ', value, ' at end');
end;

{ Insert at specific position }
procedure InsertAtPositionLinkedList(var list: TLinkedList; value: Integer; position: Integer);
var
  newNode, current, prev: PNode;
  i: Integer;
begin
  if (position < 1) or (position > list.size + 1) then
  begin
    WriteLn('Invalid position');
    Exit;
  end;
  
  if position = 1 then
    InsertAtBeginningLinkedList(list, value)
  else
  begin
    newNode := CreateNode(value);
    current := list.head;
    prev := nil;
    
    { Traverse to the position }
    for i := 1 to position - 1 do
    begin
      prev := current;
      current := current^.next;
    end;
    
    { Insert the node }
    prev^.next := newNode;
    newNode^.next := current;
    
    list.size := list.size + 1;
    WriteLn('Inserted ', value, ' at position ', position);
  end;
end;

{ Delete from beginning }
procedure DeleteFromBeginningLinkedList(var list: TLinkedList);
var
  temp: PNode;
begin
  if IsLinkedListEmpty(list) then
  begin
    WriteLn('List is empty. Cannot delete.');
    Exit;
  end;
  
  temp := list.head;
  WriteLn('Deleted ', temp^.data, ' from beginning');
  list.head := list.head^.next;
  Dispose(temp);
  list.size := list.size - 1;
end;

{ Delete from end }
procedure DeleteFromEndLinkedList(var list: TLinkedList);
var
  current, prev: PNode;
begin
  if IsLinkedListEmpty(list) then
  begin
    WriteLn('List is empty. Cannot delete.');
    Exit;
  end;
  
  if list.head^.next = nil then { Only one element }
  begin
    WriteLn('Deleted ', list.head^.data, ' from end');
    Dispose(list.head);
    list.head := nil;
  end
  else
  begin
    current := list.head;
    prev := nil;
    
    { Traverse to the last node }
    while current^.next <> nil do
    begin
      prev := current;
      current := current^.next;
    end;
    
    WriteLn('Deleted ', current^.data, ' from end');
    prev^.next := nil;
    Dispose(current);
  end;
  
  list.size := list.size - 1;
end;

{ Delete from specific position }
procedure DeleteFromPositionLinkedList(var list: TLinkedList; position: Integer);
var
  current, prev: PNode;
  i: Integer;
begin
  if IsLinkedListEmpty(list) then
  begin
    WriteLn('List is empty. Cannot delete.');
    Exit;
  end;
  
  if (position < 1) or (position > list.size) then
  begin
    WriteLn('Invalid position');
    Exit;
  end;
  
  if position = 1 then
    DeleteFromBeginningLinkedList(list)
  else
  begin
    current := list.head;
    prev := nil;
    
    { Traverse to the position }
    for i := 1 to position - 1 do
    begin
      prev := current;
      current := current^.next;
    end;
    
    WriteLn('Deleted ', current^.data, ' from position ', position);
    prev^.next := current^.next;
    Dispose(current);
    list.size := list.size - 1;
  end;
end;

{ Search for an element }
function SearchLinkedList(list: TLinkedList; value: Integer): Integer;
var
  current: PNode;
  position: Integer;
begin
  current := list.head;
  position := 1;
  
  while current <> nil do
  begin
    if current^.data = value then
    begin
      SearchLinkedList := position;
      Exit;
    end;
    current := current^.next;
    position := position + 1;
  end;
  
  SearchLinkedList := -1; { Not found }
end;

{ Free all nodes (cleanup) }
procedure FreeLinkedList(var list: TLinkedList);
var
  current, temp: PNode;
begin
  current := list.head;
  while current <> nil do
  begin
    temp := current;
    current := current^.next;
    Dispose(temp);
  end;
  list.head := nil;
  list.size := 0;
end;

{ Main program to test linked list }
var
  linkedList: TLinkedList;
  choice, value, position: Integer;
begin
  InitLinkedList(linkedList);
  
  repeat
    WriteLn;
    WriteLn('=== Linked List Operations ===');
    WriteLn('1. Insert at beginning');
    WriteLn('2. Insert at end');
    WriteLn('3. Insert at position');
    WriteLn('4. Delete from beginning');
    WriteLn('5. Delete from end');
    WriteLn('6. Delete from position');
    WriteLn('7. Traverse list');
    WriteLn('8. Search element');
    WriteLn('9. Check if empty');
    WriteLn('0. Exit');
    Write('Enter your choice: ');
    ReadLn(choice);
    
    case choice of
      1: begin
           Write('Enter value to insert: ');
           ReadLn(value);
           InsertAtBeginningLinkedList(linkedList, value);
         end;
      2: begin
           Write('Enter value to insert: ');
           ReadLn(value);
           InsertAtEndLinkedList(linkedList, value);
         end;
      3: begin
           Write('Enter value to insert: ');
           ReadLn(value);
           Write('Enter position: ');
           ReadLn(position);
           InsertAtPositionLinkedList(linkedList, value, position);
         end;
      4: DeleteFromBeginningLinkedList(linkedList);
      5: DeleteFromEndLinkedList(linkedList);
      6: begin
           Write('Enter position to delete: ');
           ReadLn(position);
           DeleteFromPositionLinkedList(linkedList, position);
         end;
      7: TraverseLinkedList(linkedList);
      8: begin
           Write('Enter value to search: ');
           ReadLn(value);
           position := SearchLinkedList(linkedList, value);
           if position <> -1 then
             WriteLn('Element found at position ', position)
           else
             WriteLn('Element not found');
         end;
      9: if IsLinkedListEmpty(linkedList) then
           WriteLn('List is empty')
         else
           WriteLn('List is not empty');
    end;
  until choice = 0;
  
  { Cleanup memory }
  FreeLinkedList(linkedList);
end.