unit DayInterface;

interface

uses
  DayCollector;

type
  IDayInterface = Interface
    procedure Solve(Part: Integer; DayData: TDayData);
  End;

implementation

end.
