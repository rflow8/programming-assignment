program ArrayBasedList;

const
  MAX_SIZE = 100;

type
  TArrayList = record
    data: array[1..MAX_SIZE] of Integer;
    size: Integer;
  end;

{ Initialize the list }
procedure InitArrayList(var list: TArrayList);
begin
  list.size := 0;
end;

{ Check if list is empty }
function IsArrayListEmpty(list: TArrayList): Boolean;
begin
  IsArrayListEmpty := (list.size = 0);
end;

{ Check if list is full }
function IsArrayListFull(list: TArrayList): Boolean;
begin
  IsArrayListFull := (list.size = MAX_SIZE);
end;

{ Traverse and display the list }
procedure TraverseArrayList(list: TArrayList);
var
  i: Integer;
begin
  if IsArrayListEmpty(list) then
  begin
    WriteLn('List is empty');
    Exit;
  end;
  
  Write('List elements: ');
  for i := 1 to list.size do
    Write(list.data[i], ' ');
  WriteLn;
end;

{ Insert at beginning }
procedure InsertAtBeginningArrayList(var list: TArrayList; value: Integer);
var
  i: Integer;
begin
  if IsArrayListFull(list) then
  begin
    WriteLn('List is full. Cannot insert.');
    Exit;
  end;
  
  { Shift elements to the right }
  for i := list.size downto 1 do
    list.data[i + 1] := list.data[i];
  
  list.data[1] := value;
  list.size := list.size + 1;
  WriteLn('Inserted ', value, ' at beginning');
end;

{ Insert at end }
procedure InsertAtEndArrayList(var list: TArrayList; value: Integer);
begin
  if IsArrayListFull(list) then
  begin
    WriteLn('List is full. Cannot insert.');
    Exit;
  end;
  
  list.size := list.size + 1;
  list.data[list.size] := value;
  WriteLn('Inserted ', value, ' at end');
end;

{ Insert at specific position }
procedure InsertAtPositionArrayList(var list: TArrayList; value: Integer; position: Integer);
var
  i: Integer;
begin
  if IsArrayListFull(list) then
  begin
    WriteLn('List is full. Cannot insert.');
    Exit;
  end;
  
  if (position < 1) or (position > list.size + 1) then
  begin
    WriteLn('Invalid position');
    Exit;
  end;
  
  { Shift elements to the right }
  for i := list.size downto position do
    list.data[i + 1] := list.data[i];
  
  list.data[position] := value;
  list.size := list.size + 1;
  WriteLn('Inserted ', value, ' at position ', position);
end;

{ Delete from beginning }
procedure DeleteFromBeginningArrayList(var list: TArrayList);
var
  i: Integer;
begin
  if IsArrayListEmpty(list) then
  begin
    WriteLn('List is empty. Cannot delete.');
    Exit;
  end;
  
  WriteLn('Deleted ', list.data[1], ' from beginning');
  
  { Shift elements to the left }
  for i := 1 to list.size - 1 do
    list.data[i] := list.data[i + 1];
  
  list.size := list.size - 1;
end;

{ Delete from end }
procedure DeleteFromEndArrayList(var list: TArrayList);
begin
  if IsArrayListEmpty(list) then
  begin
    WriteLn('List is empty. Cannot delete.');
    Exit;
  end;
  
  WriteLn('Deleted ', list.data[list.size], ' from end');
  list.size := list.size - 1;
end;

{ Delete from specific position }
procedure DeleteFromPositionArrayList(var list: TArrayList; position: Integer);
var
  i: Integer;
begin
  if IsArrayListEmpty(list) then
  begin
    WriteLn('List is empty. Cannot delete.');
    Exit;
  end;
  
  if (position < 1) or (position > list.size) then
  begin
    WriteLn('Invalid position');
    Exit;
  end;
  
  WriteLn('Deleted ', list.data[position], ' from position ', position);
  
  { Shift elements to the left }
  for i := position to list.size - 1 do
    list.data[i] := list.data[i + 1];
  
  list.size := list.size - 1;
end;

{ Search for an element }
function SearchArrayList(list: TArrayList; value: Integer): Integer;
var
  i: Integer;
begin
  for i := 1 to list.size do
    if list.data[i] = value then
    begin
      SearchArrayList := i;
      Exit;
    end;
  
  SearchArrayList := -1; { Not found }
end;

{ Main program to test array list }
var
  arrList: TArrayList;
  choice, value, position: Integer;
begin
  InitArrayList(arrList);
  
  repeat
    WriteLn;
    WriteLn('=== Array-Based List Operations ===');
    WriteLn('1. Insert at beginning');
    WriteLn('2. Insert at end');
    WriteLn('3. Insert at position');
    WriteLn('4. Delete from beginning');
    WriteLn('5. Delete from end');
    WriteLn('6. Delete from position');
    WriteLn('7. Traverse list');
    WriteLn('8. Search element');
    WriteLn('9. Check if empty');
    WriteLn('10. Check if full');
    WriteLn('0. Exit');
    Write('Enter your choice: ');
    ReadLn(choice);
    
    case choice of
      1: begin
           Write('Enter value to insert: ');
           ReadLn(value);
           InsertAtBeginningArrayList(arrList, value);
         end;
      2: begin
           Write('Enter value to insert: ');
           ReadLn(value);
           InsertAtEndArrayList(arrList, value);
         end;
      3: begin
           Write('Enter value to insert: ');
           ReadLn(value);
           Write('Enter position: ');
           ReadLn(position);
           InsertAtPositionArrayList(arrList, value, position);
         end;
      4: DeleteFromBeginningArrayList(arrList);
      5: DeleteFromEndArrayList(arrList);
      6: begin
           Write('Enter position to delete: ');
           ReadLn(position);
           DeleteFromPositionArrayList(arrList, position);
         end;
      7: TraverseArrayList(arrList);
      8: begin
           Write('Enter value to search: ');
           ReadLn(value);
           position := SearchArrayList(arrList, value);
           if position <> -1 then
             WriteLn('Element found at position ', position)
           else
             WriteLn('Element not found');
         end;
      9: if IsArrayListEmpty(arrList) then
           WriteLn('List is empty')
         else
           WriteLn('List is not empty');
      10: if IsArrayListFull(arrList) then
            WriteLn('List is full')
          else
            WriteLn('List is not full');
    end;
  until choice = 0;
end.