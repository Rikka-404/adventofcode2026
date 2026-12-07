unit Day1;

interface

uses
  System.Generics.Collections,
  System.Generics.Defaults,
  System.SysUtils,
  DayCollector,
  DayInterface;

type
  TDay1 = class(TInterfacedObject, IDayInterface)
  public
    procedure Solve(Part: Integer; DayData: TDayData);
  private
    procedure SolvePart1(IdMapList: TArray<TPair<String, Integer>>);
    procedure SolvePart2(IdMapList: TArray<TPair<String, Integer>>);
    function GetIdMapList(IdList: TArray<String>): TArray<TPair<String, Integer>>;
  end;

implementation

procedure TDay1.Solve(Part: Integer; DayData: TDayData);
var
  IdMapList: TArray<TPair<String, Integer>>;
begin
  IdMapList := GetIdMapList(DayData.Rows);

  case Part of
    0:
      begin
        SolvePart1(IdMapList);
        SolvePart2(IdMapList);
      end;
    1: SolvePart1(IdMapList);
    2: SolvePart2(IdMapList);
  end;
end;

procedure TDay1.SolvePart1(IdMapList: TArray<TPair<String, Integer>>);
var
  IdsMostCommon: TArray<TPair<String, Integer>>;
  Product: Integer;
begin
  Product := 1;
  IdsMostCommon := Copy(IdMapList, Length(IdMapList) - 3, 3);

  for var Id in IdsMostCommon do
  begin
    Product := Product * StrToInt(Id.Key);
  end;

  Writeln(Product);
end;

procedure TDay1.SolvePart2(IdMapList: TArray<TPair<String, Integer>>);
var
  IdsLeastCommon: TArray<TPair<String, Integer>>;
  Product: Integer;
begin
  Product := 1;
  IdsLeastCommon := Copy(IdMapList, 0, 3);

  for var Id in IdsLeastCommon do
  begin
    Product := Product * StrToInt(Id.Key);
  end;

  Writeln(Product);
end;

function TDay1.GetIdMapList(IdList: TArray<String>): TArray<TPair<String, Integer>>;
var
  Count: Integer;
  IdMap: TDictionary<String, Integer>;
begin
  IdMap := TDictionary<String, Integer>.Create;

  for var Id in IdList do
  begin
    if IdMap.TryGetValue(Id, Count) then
      IdMap.AddOrSetValue(Id, Count + 1)
    else
      IdMap.Add(Id, 1);
  end;

  Result := IdMap.ToArray;
  TArray.Sort<TPair<String, Integer>>(
    Result,
    TComparer<TPair<String, Integer>>.Construct(
      function(const A, B: TPair<String, Integer>): Integer
      begin
        Result := A.Value - B.Value;
      end
    )
  );
end;

end.
