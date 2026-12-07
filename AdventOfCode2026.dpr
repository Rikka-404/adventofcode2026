program AdventOfCode2026;

{$APPTYPE CONSOLE}

{$R *.res}

uses
  System.SysUtils,
  System.Net.HttpClient,
  AocParser in 'src\AocParser.pas',
  DayCollector in 'src\DayCollector.pas',
  DayFactory in 'src\days\DayFactory.pas',
  DayInterface,
  Day2 in 'src\days\Day2.pas',
  Day1 in 'src\days\Day1.pas',
  Day3 in 'src\days\Day3.pas';

var
  Parser: TAocParser;
  Arguments: TAocArguments;
  DayCollector: TDayCollector;
  DayData: TDayData;
  DayFactory: TDayFactory;
  DaySolver: IDayInterface;

begin
  ReportMemoryLeaksOnShutdown := True;
  Writeln('This is a very bad "Advent Of Code" project :3');

  // Program parametrization
  Parser := TAocParser.Create;
  Arguments := Parser.GetArguments;

  // Retrieve input data
  DayCollector := TDayCollector.Create;
  DayData := DayCollector.GetDayData(Arguments.Year, Arguments.Day);

  // Solve the damn puzzle
  DayFactory := TDayFactory.Create;
  DaySolver := DayFactory.CreateDay(Arguments.Day);
  DaySolver.Solve(Arguments.Part, DayData);

  // Program end
  Writeln('Press ENTER to quit...');
  Readln;
end.
