program AdventOfCode2026;

{$APPTYPE CONSOLE}

{$R *.res}

uses
  System.SysUtils,
  System.Net.HttpClient,
  AocParser in 'src\AocParser.pas',
  DayCollector in 'src\DayCollector.pas';

var
  Parser: TAocParser;
  Arguments: TAocArguments;
  DayCollector: TDayCollector;
  DayData: TDayData;

begin
  ReportMemoryLeaksOnShutdown := True;
  Writeln('This is a very bad "Advent Of Code" project :3');

  // Program parametrization
  Parser := TAocParser.Create;
  Arguments := Parser.GetArguments;

  // Retrieve input data
  DayCollector := TDayCollector.Create;
  DayData := DayCollector.GetDayData(Arguments.Year, Arguments.Day);

  // TODO: Call puzzle day solver instead of this crap
  for var Row in DayData.Rows do
    Writeln(Row);

  // Program end
  Writeln('Press ENTER to quit...');
  Readln;
end.
