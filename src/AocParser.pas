unit AocParser;

interface

uses
  System.SysUtils,
  Nullpobug.ArgumentParser;

type
  TAocArguments = record
    Verbose: Boolean;
    Year: Integer;
    Day: Integer;
    Part: Integer;
end;

type
  TAocParser = class
  public
    constructor Create;
    destructor Destroy; override;
    function GetArguments: TAocArguments;
  private
    FParser: TArgumentParser;
    FArguments: TAocArguments;
  end;

implementation

constructor TAocParser.Create;
begin
  // Construct program arguments
  FParser := TArgumentParser.Create;
  FParser.AddArgument('--verbose', saBool);
  FParser.AddArgument('--year', saStore);
  FParser.AddArgument('--day', saStore);
  FParser.AddArgument('--part', saStore);

  // Set program defaults
  FArguments.Verbose := False;
  FArguments.Year := 0;
  FArguments.Day := 0;
  FArguments.Part := 0;
end;

destructor TAocParser.Destroy;
begin
  FParser.Free;
end;

function TAocParser.GetArguments: TAocArguments;
var
  ParseResult: TParseResult;
begin
  ParseResult := FParser.ParseArgs;

  // Get arguments
  FArguments.Verbose := ParseResult.HasArgument('verbose');

  if ParseResult.HasArgument('year') then
  begin
    FArguments.Year := StrToInt(ParseResult.GetValue('year'));
  end;

  if ParseResult.HasArgument('day') then
  begin
    FArguments.Day := StrToInt(ParseResult.GetValue('day'));
  end;

  if ParseResult.HasArgument('part') then
  begin
    FArguments.Part := StrToInt(ParseResult.GetValue('part'));
  end;

  Result := FArguments;
end;

end.
