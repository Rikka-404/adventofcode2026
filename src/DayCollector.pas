unit DayCollector;

interface

uses
  System.Classes,
  System.StrUtils,
  System.SysUtils,
  System.Net.HttpClient;

type
  TDayData = record
    Rows: TArray<String>;
  end;

type
  TDayCollector = class
  public
    constructor Create;
    destructor Destroy; override;
    function GetDayData(Year: Integer; Day: Integer): TDayData;
  private
    FHttpClient: THttpClient;
  end;

implementation

const
  KAocAddress = 'https://adventofcode.com';
  KSecretsFilePath = './secrets.cfg';

constructor TDayCollector.Create;
var
  SecretsFile: TextFile;
  ConfigLine: String;
  ConfigLineParse: TArray<String>;
  Session: String;
begin
  // Open config
  AssignFile(SecretsFile, KSecretsFilePath);
  Reset(SecretsFile);

  // Parse file contents
  while not Eof(SecretsFile) do
  begin
    Readln(SecretsFile, ConfigLine);
    ConfigLineParse := ConfigLine.Split(['=']);

    // Handle invalid lines
    if Length(ConfigLineParse) <> 2 then
      raise Exception.Create(Format('Invalid Config Entry: %s', [ConfigLine]));

    // Handle valid options
    if ConfigLineParse[0].ToLower.Contains('session') then
      Session := ConfigLineParse[1]
    else
      // Unknown option
      raise Exception.Create(Format('Invalid Config Option: %s', [ConfigLineParse[0]]));
  end;

  // Set client information
  FHttpClient := THttpClient.Create;
  FHttpClient.CustomHeaders['Cookie'] := 'session=' + Session;
end;

destructor TDayCollector.Destroy;
begin
  FHttpClient.Free;
end;

function TDayCollector.GetDayData(Year: Integer; Day: Integer): TDayData;
var
  DayData: TDayData;
  Url: String;
  HttpResponse: IHttpResponse;
  HttpResponseString: String;
begin
  Url := String.Join('/', [KAocAddress, Year, 'day', Day, 'input']);
  HttpResponse := FHttpClient.Get(Url);
  HttpResponseString := HttpResponse.ContentAsString();

  // Build input data struct
  DayData.Rows := HttpResponseString.Trim.Split([#13, #10]);
  Result := DayData;
end;

end.
