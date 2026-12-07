unit Day2;

interface

uses
  StrUtils,
  System.Generics.Collections,
  System.Generics.Defaults,
  System.SysUtils,
  DayCollector,
  DayInterface;

type
  TDay2 = class(TInterfacedObject, IDayInterface)
  public
    procedure Solve(Part: Integer; DayData: TDayData);
  private
    procedure SolvePart1(InstructionList: TList<Integer>);
    procedure SolvePart2(InstructionList: TList<Integer>);
    function GetDecodedInstructions(InstructionList: String): TList<Integer>;
    function GetSortedInstructions(InstructionList: TList<Integer>): TList<Integer>;
    function CalculateDistance(InstructionList: TList<Integer>): Integer;
  end;

implementation

const
  // Default waypoint order
  KInstructionOrder: String = 'roygbv';
  // Sorted instruction order based on largest distance to next waypoint
  // r -> r = 6 (x -> x = 6), then r -> v = 5, then v -> b = 5, ...
  KSortedInstructionOrder: String = 'rvbgyo';

procedure TDay2.Solve(Part: Integer; DayData: TDayData);
var
  InstructionList: TList<Integer>;
begin
  InstructionList := GetDecodedInstructions(DayData.Rows[0]);

  case Part of
    0:
      begin
        SolvePart1(InstructionList);
        SolvePart2(InstructionList);
      end;
    1: SolvePart1(InstructionList);
    2: SolvePart2(InstructionList);
  end;

  InstructionList.Free;
end;

procedure TDay2.SolvePart1(InstructionList: TList<Integer>);
var
  Distance: Integer;
begin
  Distance := CalculateDistance(InstructionList);

  Writeln(Distance);
end;

procedure TDay2.SolvePart2(InstructionList: TList<Integer>);
var
  Distance: Integer;
  SortedInstructions: TList<Integer>;
begin
  SortedInstructions := GetSortedInstructions(InstructionList);
  Distance := CalculateDistance(SortedInstructions);

  Writeln(Distance);
  SortedInstructions.Free;
end;

function TDay2.GetDecodedInstructions(InstructionList: String): TList<Integer>;
begin
  Result := TList<Integer>.Create;

  for var Instruction: Char in InstructionList do
  begin
    Result.Add(KInstructionOrder.IndexOf(Instruction));
  end;
end;

function TDay2.GetSortedInstructions(InstructionList: TList<Integer>): TList<Integer>;
var
  InstructionMap: TDictionary<Integer, Integer>;
  Count: Integer;
begin
  InstructionMap := TDictionary<Integer, Integer>.Create;

  for var Instruction: Integer in InstructionList do
  begin
    if InstructionMap.TryGetValue(Instruction, Count) then
      InstructionMap.AddOrSetValue(Instruction, Count + 1)
    else
      InstructionMap.Add(Instruction, 1);
  end;

  Result := TList<Integer>.Create;
  for var Instruction: Char in KSortedInstructionOrder do
  begin
    if InstructionMap.TryGetValue(KInstructionOrder.IndexOf(Instruction), Count) then
    begin
      for var I := 1 to Count do
      begin
        Result.Add(KInstructionOrder.IndexOf(Instruction));
      end;
    end;
  end;
end;

function TDay2.CalculateDistance(InstructionList: TList<Integer>): Integer;
var
  PosCur: Integer;
  Delta: Integer;
begin
  Result := 0;
  PosCur := 0;

  for var Instruction: Integer in InstructionList do
  begin
    Delta := (Instruction - PosCur) mod KInstructionOrder.Length;
    if Delta <= 0 then
      Inc(Delta, KInstructionOrder.Length);

    Inc(Result, Delta);
    PosCur := Instruction;
  end;
end;

end.

