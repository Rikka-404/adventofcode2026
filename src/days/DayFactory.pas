unit DayFactory;

interface

uses
  DayInterface;

type
  TDayFactory = class
  public
    function CreateDay(Day: Integer): IDayInterface;
  end;

implementation

uses
  Day1,
  Day2,
  Day3;

function TDayFactory.CreateDay(Day: Integer): IDayInterface;
begin
  case Day of
    1: Result := TDay1.Create;
    2: Result := TDay2.Create;
    3: Result := TDay3.Create;
  end;
end;

end.
