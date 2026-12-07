unit Day3;

interface

uses
  StrUtils,
  System.Generics.Collections,
  System.Generics.Defaults,
  System.SysUtils,
  DayCollector,
  DayInterface;

type
  TGrid = array of array of Boolean;

  TPoint = record
    X: Integer;
    Y: Integer;
  end;

  TDay3 = class(TInterfacedObject, IDayInterface)
  public
    procedure Solve(Part: Integer; DayData: TDayData);
  private
    procedure SolvePart1(Grid: TGrid);
    procedure SolvePart2(Grid: TGrid);
    function GetGrid(Rows: TArray<String>): TGrid;
    function CountSquares(Grid: TGrid; OnlyStraight: Boolean): Integer;
  end;

implementation

procedure TDay3.Solve(Part: Integer; DayData: TDayData);
var
  Grid: TGrid;
begin
  Grid := GetGrid(DayData.Rows);

  case Part of
    0:
      begin
        SolvePart1(Grid);
        SolvePart2(Grid);
      end;
    1: SolvePart1(Grid);
    2: SolvePart2(Grid);
  end;
end;

procedure TDay3.SolvePart1(Grid: TGrid);
var
  SquareCount: Integer;
begin
  SquareCount := CountSquares(Grid, True);
  Writeln(IntToStr(SquareCount));
end;

procedure TDay3.SolvePart2(Grid: TGrid);
var
  SquareCount: Integer;
begin
  SquareCount := CountSquares(Grid, False);
  Writeln(IntToStr(SquareCount));
end;

function TDay3.GetGrid(Rows: TArray<String>): TGrid;
begin
  SetLength(Result, Length(Rows));

  for var I := 0 to Length(Rows) - 1 do
  begin
    SetLength(Result[I], Length(Rows[I]));

    for var J := 1 to Length(Rows[I]) do
      Result[I][J - 1] := Rows[I][J] = '#';
  end;
end;

{
  EXAMPLE

  . . # . . .   p = (0, 2)
  . . . . . #   q = (1, 5)
  . . . . . .
  . # . . . .   r = (3, 1)
  . . . . # .   s = (4, 4)

  1. Starting point:
     p -> q, (0, 2) -> (1, 5) | delta = (1, 3)
  2. Rotate delta by 90 degrees:
     e.g. rotated delta = (3, -1)
  3. Calculate the remaining corners:
     r = p + rotated delta = (0 + 3, 2 - 1) = (3, 1)
     s = q + rotated delta = (1 + 3, 5 - 1) = (4, 4)

  Each square is counted four times -> Divide by 4
}
function TDay3.CountSquares(Grid: TGrid; OnlyStraight: Boolean): Integer;
var
  // TODO: Performance bottleneck... maybe do some dictionary stuff later?
  PointSet: TList<TPoint>;
  Point: TPoint;
  DeltaX: Integer;
  DeltaY: Integer;
  FirstEdge: TPoint;
  SecondEdge: TPoint;
begin
  PointSet := TList<TPoint>.Create;

  // Build point set containing unique potential square corners
  for var I := Low(Grid) to High(Grid) do
  begin
    for var J := Low(Grid[I]) to High(Grid[I]) do
    begin
      if not Grid[I][J] then
        continue;

      Point.X := J;
      Point.Y := I;
      PointSet.Add(Point);
    end;
  end;

  Result := 0;
  for var FirstPoint: TPoint in PointSet do
  begin
    for var SecondPoint: TPoint in PointSet do
    begin
      if (FirstPoint.X = SecondPoint.X) and (FirstPoint.Y = SecondPoint.Y) then
        continue;

      DeltaX := SecondPoint.X - FirstPoint.X;
      DeltaY := SecondPoint.Y - FirstPoint.Y;

      // Skip angled quares
      if OnlyStraight and (DeltaX <> 0) and (DeltaY <> 0) then
        continue;

      // Construct edge ends
      FirstEdge.X := FirstPoint.X - DeltaY;
      FirstEdge.Y := FirstPoint.Y + DeltaX;
      SecondEdge.X := SecondPoint.X - DeltaY;
      SecondEdge.Y := SecondPoint.Y + DeltaX;

      if PointSet.Contains(FirstEdge) and PointSet.Contains(SecondEdge) then
        Inc(Result, 1);
    end;
  end;

  Result := Result div 4;

  PointSet.Free;
end;

end.

